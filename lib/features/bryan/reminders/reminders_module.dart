import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/notification_service.dart';
import '../../../theme/app_theme.dart';
import '../demo/demo_repository.dart';
import '../shared/bryan_widgets.dart';
import 'reminder_models.dart';

export 'reminder_models.dart';

/// Service Firestore untuk Pengingat Donasi milik Bryan (`donation_reminders/{id}`).
///
/// Catatan arsitektur:
/// - Project berjalan di **Spark Plan** (tanpa Cloud Functions / Cloud Scheduler).
/// - Seluruh field (`nextRunAt`, `selectedWeekdays`, `dayOfMonth`, `timeHour`, dll.)
///   sudah disiapkan agar langsung kompatibel ketika di-upgrade ke Blaze Cloud Scheduler.
/// - Tidak pernah melakukan auto-payment atau memotong saldo donatur.
class ReminderService {
  ReminderService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get currentUid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('donation_reminders');

  Stream<List<DonationReminder>> watchMyReminders() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _col.where('userId', isEqualTo: uid).snapshots().map((snap) {
      final list = snap.docs.map(DonationReminder.fromDoc).toList();
      final now = DateTime.now();
      list.sort((a, b) {
        final na = a.nextRunDate(now: now);
        final nb = b.nextRunDate(now: now);
        if (na == null && nb == null) return a.title.compareTo(b.title);
        if (na == null) return 1;
        if (nb == null) return -1;
        return na.compareTo(nb);
      });
      return list;
    });
  }

  Stream<DonationReminder?> watchReminder(String id) {
    if (currentUid == null || id.isEmpty) return Stream.value(null);
    return _col
        .doc(id)
        .snapshots()
        .map((d) => d.exists ? DonationReminder.fromDoc(d) : null);
  }

  Future<DonationReminder> saveReminder(DonationReminder reminder) async {
    final uid = currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');
    final nextRun = reminder.nextRunDate();
    final withUser = reminder.copyWith(userId: uid, nextRunAt: nextRun);
    final payload = withUser.toFirestoreMap(computedNextRun: nextRun);
    if (reminder.id.isEmpty) {
      final ref = await _col.add({
        ...payload,
        'createdAt': FieldValue.serverTimestamp(),
        'history': <Timestamp>[],
      });
      return withUser.copyWith(id: ref.id);
    }
    await _col.doc(reminder.id).update(payload);
    return withUser;
  }

  Future<void> toggleEnabled(DonationReminder r, bool enabled) {
    final nextRun = enabled ? r.copyWith(enabled: true).nextRunDate() : null;
    return _col.doc(r.id).update({
      'enabled': enabled,
      'nextRunAt': nextRun == null ? null : Timestamp.fromDate(nextRun),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteReminder(String id) => _col.doc(id).delete();

  /// Kirim preview notifikasi ke `notifications/{id}` + catat riwayat & cegah duplikat.
  Future<void> recordPreviewNotification(DonationReminder r) async {
    final uid = currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');
    if (!r.enabled) {
      throw StateError('Aktifkan pengingat terlebih dahulu untuk mengirim preview.');
    }
    if (r.completed) {
      throw StateError('Pengingat sekali ini sudah selesai.');
    }
    final now = DateTime.now();
    if (!ReminderScheduler.canTriggerFor(r, now)) {
      throw StateError(
        'Pengingat baru saja dijalankan. Tunggu 1 menit untuk mencegah duplikasi.',
      );
    }
    final body = r.campaignTitle.isNotEmpty
        ? 'Waktunya berdonasi untuk "${r.campaignTitle}" (${r.formattedTime}).'
        : (r.description.isNotEmpty
              ? r.description
              : 'Waktunya berbagi kebaikan sesuai jadwal ${r.formattedTime}.');
    await NotificationService.createNotification(
      userId: uid,
      type: 'donation_reminder',
      title: '⏰ ${r.title}',
      body: body,
      db: _db,
    );
    final isOnce = r.frequency == ReminderFrequency.once;
    final nextHistory = [now, ...r.history].take(15).toList();
    await _col.doc(r.id).update({
      'lastRunAt': Timestamp.fromDate(now),
      'completed': isOnce,
      'enabled': isOnce ? false : r.enabled,
      'history': nextHistory.map(Timestamp.fromDate).toList(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}

/// Layar daftar Pengingat Donasi (mendukung Live Firestore & Interactive Demo Mode).
class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  ReminderService? _serviceInstance;
  ReminderService get _service => _serviceInstance ??= ReminderService();
  final _demo = DemoRepository.instance;

  @override
  void initState() {
    super.initState();
    _demo.addListener(_onDemoChanged);
  }

  void _onDemoChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _demo.removeListener(_onDemoChanged);
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _openForm({DonationReminder? existing}) async {
    await Navigator.push<DonationReminder>(
      context,
      MaterialPageRoute(
        builder: (_) => ReminderFormScreen(
          existing: existing,
          isDemo: _demo.demoMode,
        ),
      ),
    );
  }

  Future<void> _openDetail(DonationReminder r) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => ReminderDetailScreen(
          reminderId: r.id,
          initial: r,
          isDemo: _demo.demoMode,
        ),
      ),
    );
  }

  Future<void> _confirmDelete(DonationReminder r) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.tr('Hapus Pengingat?', 'Delete Reminder?')),
        content: Text(
          context.tr(
            'Hapus pengingat "${r.title}" dari daftar?',
            'Delete reminder "${r.title}"?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.tr('Batal', 'Cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(0, 40),
              backgroundColor: Colors.red,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.tr('Hapus', 'Delete')),
          ),
        ],
      ),
    );
    if (yes != true) return;
    try {
      if (_demo.demoMode) {
        await _demo.deleteReminder(r.id);
      } else {
        await _service.deleteReminder(r.id);
      }
      _snack(context.tr('Pengingat dihapus.', 'Reminder deleted.'));
    } catch (e) {
      _snack('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDemo = _demo.demoMode;
    final uid = isDemo ? 'demo' : context.watch<AuthProvider>().uid;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isDemo
              ? '[DEMO] ${context.tr('Pengingat Donasi', 'Donation Reminders')}'
              : context.tr('Pengingat Donasi', 'Donation Reminders'),
        ),
      ),
      floatingActionButton: (isDemo || uid != null)
          ? FloatingActionButton.extended(
              backgroundColor: AppTheme.deepBlue,
              foregroundColor: Colors.white,
              onPressed: () => _openForm(),
              icon: const Icon(Icons.alarm_add_rounded),
              label: Text(context.tr('Tambah Pengingat', 'Add Reminder')),
            )
          : null,
      body: isDemo
          ? _buildList(context, _demo.reminders, rulesBlocked: false)
          : (uid == null
                ? Center(
                    child: Text(
                      context.tr(
                        'Silakan login terlebih dahulu.',
                        'Please sign in first.',
                      ),
                    ),
                  )
                : StreamBuilder<List<DonationReminder>>(
                    stream: _service.watchMyReminders(),
                    builder: (context, snap) {
                      final rulesBlocked =
                          snap.hasError && isPermissionDenied(snap.error!);
                      if (snap.connectionState == ConnectionState.waiting &&
                          !snap.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return _buildList(
                        context,
                        snap.data ?? const <DonationReminder>[],
                        rulesBlocked: rulesBlocked,
                      );
                    },
                  )),
    );
  }

  Widget _buildList(
    BuildContext context,
    List<DonationReminder> list, {
    required bool rulesBlocked,
  }) {
    final now = DateTime.now();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
      children: [
        if (rulesBlocked)
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: RulesPendingBanner(collectionLabel: 'donation_reminders'),
          ),
        Card(
          color: context.colors.softBlue.withValues(alpha: 0.45),
          child: ListTile(
            leading: const Icon(
              Icons.info_outline_rounded,
              color: AppTheme.deepBlue,
            ),
            title: Text(
              context.tr('Info Jadwal Pengingat', 'Schedule Info'),
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              _demo.demoMode
                  ? context.tr(
                      'Mode DEMO aktif (${list.length} pengingat tersimpan lokal). Tidak menulis ke Firebase production dan tidak memotong saldo otomatis.',
                      'DEMO mode active (${list.length} locally saved reminders). Never writes to production Firebase or auto-pays.',
                    )
                  : context.tr(
                      'Pengingat ini hanya notifikasi jadwal & tidak melakukan pemotongan saldo otomatis. Push latar belakang otomatis memerlukan Cloud Scheduler (Blaze).',
                      'Reminders are schedule notices only and never auto-pay. Background push requires Cloud Scheduler (Blaze).',
                    ),
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (list.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  Icon(
                    Icons.alarm_off_rounded,
                    size: 48,
                    color: context.colors.textSecondary,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.tr(
                      'Belum ada pengingat donasi.',
                      'No donation reminders yet.',
                    ),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.tr(
                      'Tekan "Tambah Pengingat" untuk membuat jadwal kebaikan pertamamu.',
                      'Tap "Add Reminder" to schedule your first kindness reminder.',
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ...list.map((r) {
            final next = r.nextRunDate(now: now);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _openDetail(r),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: r.completed
                                  ? Colors.grey.withValues(alpha: 0.2)
                                  : (r.enabled
                                        ? context.colors.softBlue
                                        : context.colors.border),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              r.completed
                                  ? context.tr('Selesai', 'Completed')
                                  : r.frequencyLabel,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: r.enabled && !r.completed
                                    ? AppTheme.deepBlue
                                    : context.colors.textSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              r.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: r.enabled
                                    ? context.colors.textPrimary
                                    : context.colors.textSecondary,
                              ),
                            ),
                          ),
                          Switch(
                            value: r.enabled && !r.completed,
                            onChanged: r.completed
                                ? null
                                : (v) async {
                                    try {
                                      if (_demo.demoMode) {
                                        await _demo.toggleReminder(r.id, v);
                                      } else {
                                        await _service.toggleEnabled(r, v);
                                      }
                                    } catch (e) {
                                      _snack('$e');
                                    }
                                  },
                          ),
                        ],
                      ),
                      if (r.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          r.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.schedule_rounded,
                            size: 14,
                            color: AppTheme.deepBlue,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              r.scheduleSummary,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.notifications_active_outlined,
                            size: 14,
                            color: context.colors.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              next != null
                                  ? '${context.tr('Berikutnya', 'Next')}: ${DonationReminder.formatScheduleDateTime(next, timezone: r.timezone)}'
                                  : (r.completed
                                        ? context.tr('Sudah selesai dijalankan.', 'Already completed.')
                                        : context.tr('Pengingat nonaktif.', 'Reminder paused.')),
                              style: TextStyle(
                                fontSize: 11,
                                color: context.colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: () => _openForm(existing: r),
                            icon: const Icon(Icons.edit_outlined, size: 16),
                            label: Text(context.tr('Edit', 'Edit')),
                          ),
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                            onPressed: () => _confirmDelete(r),
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              size: 16,
                            ),
                            label: Text(context.tr('Hapus', 'Delete')),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}

/// Form dinamis Tambah / Edit Pengingat Donasi (6 frekuensi + 24h TimePicker default 00:00).
class ReminderFormScreen extends StatefulWidget {
  final DonationReminder? existing;
  final bool isDemo;

  const ReminderFormScreen({
    super.key,
    this.existing,
    this.isDemo = false,
  });

  @override
  State<ReminderFormScreen> createState() => _ReminderFormScreenState();
}

class _ReminderFormScreenState extends State<ReminderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  ReminderService? _serviceInstance;
  ReminderService get _service => _serviceInstance ??= ReminderService();
  final _demo = DemoRepository.instance;

  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _campCtrl;
  late TextEditingController _intervalCtrl;

  late ReminderFrequency _frequency;
  late Set<int> _weekdays;
  late int _dayOfMonth;
  late int _monthOfYear;
  late MonthlyOverflowPolicy _overflow;
  DateTime? _onceDate;
  late CustomIntervalUnit _customUnit;
  DateTime? _startDate;
  DateTime? _endDate;
  late TimeOfDay _time;
  late bool _enabled;
  bool _saving = false;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _descCtrl = TextEditingController(text: e?.description ?? '');
    _campCtrl = TextEditingController(text: e?.campaignTitle ?? '');
    _intervalCtrl = TextEditingController(text: '${e?.customInterval ?? 2}');
    _frequency = e?.frequency ?? ReminderFrequency.weekly;
    _weekdays = (e?.selectedWeekdays ?? const <int>[DateTime.friday]).toSet();
    _dayOfMonth = e?.dayOfMonth ?? 1;
    _monthOfYear = e?.monthOfYear ?? 1;
    _overflow = e?.monthlyOverflow ?? MonthlyOverflowPolicy.lastDay;
    _onceDate =
        e?.onceDate ?? DateTime.now().add(const Duration(days: 1));
    _customUnit = e?.customUnit ?? CustomIntervalUnit.weeks;
    _startDate = e?.startDate ?? DateTime.now();
    _endDate = e?.endDate;
    // Default jam sesuai spesifikasi: 00:00 (24 jam)
    _time = TimeOfDay(
      hour: e?.timeHour ?? 0,
      minute: e?.timeMinute ?? 0,
    );
    _enabled = e?.enabled ?? true;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _campCtrl.dispose();
    _intervalCtrl.dispose();
    super.dispose();
  }

  DonationReminder _buildDraft() {
    final parsedInterval = int.tryParse(_intervalCtrl.text.trim()) ?? 1;
    return DonationReminder(
      id: widget.existing?.id ?? '',
      userId: widget.existing?.userId ?? '',
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      campaignTitle: _campCtrl.text.trim(),
      frequency: _frequency,
      selectedWeekdays: _weekdays.toList()..sort(),
      dayOfMonth: _dayOfMonth,
      monthOfYear: _monthOfYear,
      monthlyOverflow: _overflow,
      onceDate: _onceDate,
      customInterval: parsedInterval < 1 ? 1 : parsedInterval,
      customUnit: _customUnit,
      startDate: _startDate,
      endDate: _endDate,
      timeHour: _time.hour,
      timeMinute: _time.minute,
      timezone: widget.existing?.timezone ?? 'WIB',
      enabled: _enabled,
      completed: widget.existing?.completed ?? false,
      lastRunAt: widget.existing?.lastRunAt,
      createdAt: widget.existing?.createdAt,
      history: widget.existing?.history ?? const [],
    );
  }

  Future<void> _pickTime24h() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (picked != null) setState(() => _time = picked);
  }

  Future<DateTime?> _pickDate(DateTime initial, {DateTime? first}) {
    final now = DateTime.now();
    return showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first ?? DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
  }

  Future<void> _save() async {
    setState(() => _validationError = null);
    if (!_formKey.currentState!.validate()) return;
    if (_frequency == ReminderFrequency.weekly && _weekdays.isEmpty) {
      setState(
        () => _validationError = context.tr(
          'Pilih minimal 1 hari untuk pengingat mingguan.',
          'Select at least 1 weekday for weekly reminders.',
        ),
      );
      return;
    }
    if (_frequency == ReminderFrequency.once && _onceDate == null) {
      setState(
        () => _validationError = context.tr(
          'Pilih tanggal untuk pengingat sekali.',
          'Select a date for a one-time reminder.',
        ),
      );
      return;
    }
    final draft = _buildDraft();
    if (_frequency == ReminderFrequency.once &&
        draft.nextRunDate() == null &&
        _enabled) {
      setState(
        () => _validationError = context.tr(
          'Waktu pengingat sekali harus di masa depan.',
          'One-time reminder must be in the future.',
        ),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final saved = widget.isDemo
          ? await _demo.upsertReminder(draft)
          : await _service.saveReminder(draft);
      if (!mounted) return;
      Navigator.pop(context, saved);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isPermissionDenied(e)
                ? context.tr(
                    'Menunggu deploy rules donation_reminders.',
                    'Awaiting donation_reminders rules deploy.',
                  )
                : '$e',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final preview = _buildDraft().nextOccurrences(count: 3);
    final hh = _time.hour.toString().padLeft(2, '0');
    final mm = _time.minute.toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existing == null
              ? context.tr('Tambah Pengingat Donasi', 'New Donation Reminder')
              : context.tr('Edit Pengingat Donasi', 'Edit Donation Reminder'),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
            TextFormField(
              controller: _titleCtrl,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? context.tr('Nama pengingat wajib diisi', 'Title is required')
                  : null,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: context.tr('Nama Pengingat', 'Reminder Name'),
                hintText: context.tr('Contoh: Jumat Berbagi', 'e.g. Friday Charity'),
                prefixIcon: const Icon(Icons.alarm_rounded),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: context.tr(
                  'Deskripsi / Catatan (opsional)',
                  'Description / Notes (optional)',
                ),
                prefixIcon: const Icon(Icons.notes_rounded),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _campCtrl,
              decoration: InputDecoration(
                labelText: context.tr(
                  'Nama Kampanye (opsional)',
                  'Campaign Name (optional)',
                ),
                prefixIcon: const Icon(Icons.volunteer_activism_outlined),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              context.tr('Frekuensi Pengingat', 'Frequency'),
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ReminderFrequency.values.map((f) {
                final label = switch (f) {
                  ReminderFrequency.once => 'Sekali',
                  ReminderFrequency.daily => 'Harian',
                  ReminderFrequency.weekly => 'Mingguan',
                  ReminderFrequency.monthly => 'Bulanan',
                  ReminderFrequency.yearly => 'Tahunan',
                  ReminderFrequency.custom => 'Custom',
                };
                return ChoiceChip(
                  label: Text(label),
                  selected: _frequency == f,
                  selectedColor: context.colors.softBlue,
                  onSelected: (_) => setState(() {
                    _frequency = f;
                    _validationError = null;
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Dynamic fields per frequency
            if (_frequency == ReminderFrequency.once)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.event_rounded, color: AppTheme.deepBlue),
                  title: Text(context.tr('Tanggal Pengingat', 'Reminder Date')),
                  subtitle: Text(
                    _onceDate == null
                        ? '-'
                        : '${_onceDate!.day} ${DonationReminder.monthNames[_onceDate!.month - 1]} ${_onceDate!.year}',
                  ),
                  trailing: const Text('Ubah'),
                  onTap: () async {
                    final picked = await _pickDate(
                      _onceDate ?? DateTime.now(),
                      first: DateTime.now(),
                    );
                    if (picked != null) setState(() => _onceDate = picked);
                  },
                ),
              ),

            if (_frequency == ReminderFrequency.weekly) ...[
              Text(
                context.tr('Pilih Hari (bisa lebih dari satu)', 'Select Days (multi-select)'),
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: List.generate(7, (idx) {
                  final weekday = idx + 1;
                  final selected = _weekdays.contains(weekday);
                  return FilterChip(
                    label: Text(DonationReminder.weekdayShort[idx]),
                    selected: selected,
                    selectedColor: context.colors.softBlue,
                    onSelected: (v) => setState(() {
                      if (v) {
                        _weekdays.add(weekday);
                      } else {
                        _weekdays.remove(weekday);
                      }
                      _validationError = null;
                    }),
                  );
                }),
              ),
              const SizedBox(height: 12),
            ],

            if (_frequency == ReminderFrequency.monthly) ...[
              DropdownButtonFormField<int>(
                initialValue: _dayOfMonth,
                decoration: InputDecoration(
                  labelText: context.tr('Tanggal (1–31)', 'Day of Month (1–31)'),
                ),
                items: List.generate(
                  31,
                  (i) => DropdownMenuItem(
                    value: i + 1,
                    child: Text('Tanggal ${i + 1}'),
                  ),
                ),
                onChanged: (v) => setState(() => _dayOfMonth = v ?? 1),
              ),
              if (_dayOfMonth >= 29) ...[
                const SizedBox(height: 10),
                DropdownButtonFormField<MonthlyOverflowPolicy>(
                  initialValue: _overflow,
                  decoration: InputDecoration(
                    labelText: context.tr(
                      'Jika tanggal tidak tersedia di bulan tersebut',
                      'If date does not exist in month',
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: MonthlyOverflowPolicy.lastDay,
                      child: Text('Gunakan hari terakhir bulan (28/29/30)'),
                    ),
                    DropdownMenuItem(
                      value: MonthlyOverflowPolicy.skip,
                      child: Text('Lewati bulan tersebut'),
                    ),
                  ],
                  onChanged: (v) => setState(
                    () => _overflow = v ?? MonthlyOverflowPolicy.lastDay,
                  ),
                ),
              ],
              const SizedBox(height: 12),
            ],

            if (_frequency == ReminderFrequency.yearly) ...[
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _monthOfYear,
                      decoration: InputDecoration(
                        labelText: context.tr('Bulan', 'Month'),
                      ),
                      items: List.generate(
                        12,
                        (i) => DropdownMenuItem(
                          value: i + 1,
                          child: Text(DonationReminder.monthNames[i]),
                        ),
                      ),
                      onChanged: (v) => setState(() {
                        _monthOfYear = v ?? 1;
                        final maxD = _monthOfYear == 2
                            ? 29
                            : ReminderScheduler.daysInMonth(2027, _monthOfYear);
                        if (_dayOfMonth > maxD) _dayOfMonth = maxD;
                      }),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _dayOfMonth.clamp(
                        1,
                        _monthOfYear == 2
                            ? 29
                            : ReminderScheduler.daysInMonth(2027, _monthOfYear),
                      ),
                      decoration: InputDecoration(
                        labelText: context.tr('Tanggal', 'Day'),
                      ),
                      items: List.generate(
                        _monthOfYear == 2
                            ? 29
                            : ReminderScheduler.daysInMonth(2027, _monthOfYear),
                        (i) => DropdownMenuItem(
                          value: i + 1,
                          child: Text('${i + 1}'),
                        ),
                      ),
                      onChanged: (v) => setState(() => _dayOfMonth = v ?? 1),
                    ),
                  ),
                ],
              ),
              if (_monthOfYear == 2 && _dayOfMonth == 29) ...[
                const SizedBox(height: 10),
                DropdownButtonFormField<MonthlyOverflowPolicy>(
                  initialValue: _overflow,
                  decoration: const InputDecoration(
                    labelText: 'Saat tahun non-kabisat',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: MonthlyOverflowPolicy.lastDay,
                      child: Text('Jalankan pada 28 Februari'),
                    ),
                    DropdownMenuItem(
                      value: MonthlyOverflowPolicy.skip,
                      child: Text('Lewati hingga tahun kabisat'),
                    ),
                  ],
                  onChanged: (v) => setState(
                    () => _overflow = v ?? MonthlyOverflowPolicy.lastDay,
                  ),
                ),
              ],
              const SizedBox(height: 12),
            ],

            if (_frequency == ReminderFrequency.custom) ...[
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _intervalCtrl,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                      validator: (v) {
                        final n = int.tryParse((v ?? '').trim());
                        if (_frequency == ReminderFrequency.custom &&
                            (n == null || n < 1)) {
                          return 'Minimal 1';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        labelText: 'Setiap (interval)',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<CustomIntervalUnit>(
                      initialValue: _customUnit,
                      decoration: const InputDecoration(labelText: 'Satuan'),
                      items: const [
                        DropdownMenuItem(
                          value: CustomIntervalUnit.days,
                          child: Text('Hari'),
                        ),
                        DropdownMenuItem(
                          value: CustomIntervalUnit.weeks,
                          child: Text('Minggu'),
                        ),
                        DropdownMenuItem(
                          value: CustomIntervalUnit.months,
                          child: Text('Bulan'),
                        ),
                      ],
                      onChanged: (v) => setState(
                        () => _customUnit = v ?? CustomIntervalUnit.weeks,
                      ),
                    ),
                  ),
                ],
              ),
              if (_customUnit == CustomIntervalUnit.weeks) ...[
                const SizedBox(height: 10),
                Text(
                  context.tr('Hari tertentu (opsional)', 'Specific days (optional)'),
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: List.generate(7, (idx) {
                    final wd = idx + 1;
                    return FilterChip(
                      label: Text(DonationReminder.weekdayShort[idx]),
                      selected: _weekdays.contains(wd),
                      selectedColor: context.colors.softBlue,
                      onSelected: (v) => setState(() {
                        if (v) {
                          _weekdays.add(wd);
                        } else {
                          _weekdays.remove(wd);
                        }
                      }),
                    );
                  }),
                ),
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final d = await _pickDate(_startDate ?? DateTime.now());
                        if (d != null) setState(() => _startDate = d);
                      },
                      icon: const Icon(Icons.play_arrow_rounded, size: 16),
                      label: Text(
                        _startDate == null
                            ? 'Mulai'
                            : '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final d = await _pickDate(
                          _endDate ?? DateTime.now().add(const Duration(days: 30)),
                          first: _startDate,
                        );
                        if (d != null) setState(() => _endDate = d);
                      },
                      icon: const Icon(Icons.stop_rounded, size: 16),
                      label: Text(
                        _endDate == null
                            ? 'Berakhir (Ops.)'
                            : '${_endDate!.day}/${_endDate!.month}/${_endDate!.year}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
              if (_endDate != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => setState(() => _endDate = null),
                    child: const Text('Hapus tanggal berakhir'),
                  ),
                ),
              const SizedBox(height: 12),
            ],

            // 24h TimePicker (default 00:00)
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.access_time_rounded,
                  color: AppTheme.deepBlue,
                ),
                title: Text(
                  context.tr('Jam Pengingat (Format 24 Jam)', 'Reminder Time (24h)'),
                  style: const TextStyle(fontSize: 13),
                ),
                subtitle: Text(
                  '$hh:$mm WIB',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.deepBlue,
                  ),
                ),
                trailing: Text(context.tr('Ubah', 'Change')),
                onTap: _pickTime24h,
              ),
            ),
            const SizedBox(height: 6),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              title: Text(context.tr('Aktifkan Pengingat', 'Enable Reminder')),
              value: _enabled,
              onChanged: (v) => setState(() => _enabled = v),
            ),
            if (_validationError != null) ...[
              const SizedBox(height: 6),
              Text(
                _validationError!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 10),
            Card(
              color: context.colors.softBlue.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr(
                        'Preview 3 Jadwal Berikutnya',
                        'Next 3 Scheduled Runs',
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (preview.isEmpty)
                      Text(
                        context.tr(
                          'Tidak ada jadwal berikutnya (nonaktif atau di luar rentang).',
                          'No upcoming runs (paused or outside range).',
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: context.colors.textSecondary,
                        ),
                      )
                    else
                      ...preview.map(
                        (dt) => Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.event_available_rounded,
                                size: 15,
                                color: AppTheme.deepBlue,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  DonationReminder.formatScheduleDateTime(dt),
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.check_rounded),
              label: Text(context.tr('Simpan Pengingat', 'Save Reminder')),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    ),
    );
  }
}

/// Layar Detail Pengingat: konfigurasi lengkap, 3 jadwal berikutnya, history, preview notifikasi.
class ReminderDetailScreen extends StatefulWidget {
  final String reminderId;
  final DonationReminder? initial;
  final bool isDemo;

  const ReminderDetailScreen({
    super.key,
    required this.reminderId,
    this.initial,
    this.isDemo = false,
  });

  @override
  State<ReminderDetailScreen> createState() => _ReminderDetailScreenState();
}

class _ReminderDetailScreenState extends State<ReminderDetailScreen> {
  ReminderService? _serviceInstance;
  ReminderService get _service => _serviceInstance ??= ReminderService();
  final _demo = DemoRepository.instance;
  bool _sendingPreview = false;

  @override
  void initState() {
    super.initState();
    _demo.addListener(_onDemoChanged);
  }

  void _onDemoChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _demo.removeListener(_onDemoChanged);
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _previewNotification(DonationReminder r) async {
    if (_sendingPreview) return;
    setState(() => _sendingPreview = true);
    try {
      if (widget.isDemo) {
        await _demo.triggerReminderPreview(r.id);
      } else {
        await _service.recordPreviewNotification(r);
      }
      _snack(
        context.tr(
          'Preview notifikasi dikirim ke Pusat Notifikasi!',
          'Preview notification sent to Notification Center!',
        ),
      );
    } catch (e) {
      _snack('$e');
    } finally {
      if (mounted) setState(() => _sendingPreview = false);
    }
  }

  Widget _buildBody(DonationReminder r) {
    final nextRuns = r.nextOccurrences(count: 3);
    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: context.colors.softBlue,
                      child: const Icon(
                        Icons.alarm_rounded,
                        color: AppTheme.deepBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '${r.frequencyLabel} • ${r.completed ? 'Selesai' : (r.enabled ? 'Aktif' : 'Nonaktif')}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: r.completed
                                  ? Colors.grey
                                  : (r.enabled
                                        ? AppTheme.success
                                        : context.colors.textSecondary),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: r.enabled && !r.completed,
                      onChanged: r.completed
                          ? null
                          : (v) async {
                              try {
                                if (widget.isDemo) {
                                  await _demo.toggleReminder(r.id, v);
                                } else {
                                  await _service.toggleEnabled(r, v);
                                }
                              } catch (e) {
                                _snack('$e');
                              }
                            },
                    ),
                  ],
                ),
                if (r.description.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(r.description, style: const TextStyle(fontSize: 13)),
                ],
                const Divider(height: 24),
                _detailRow('Frekuensi', r.frequencyLabel),
                _detailRow('Jadwal', r.scheduleSummary),
                _detailRow('Jam', r.formattedTime),
                if (r.campaignTitle.isNotEmpty)
                  _detailRow('Kampanye', r.campaignTitle),
                _detailRow(
                  'Terakhir dijalankan',
                  r.lastRunAt == null
                      ? 'Belum pernah'
                      : DonationReminder.formatScheduleDateTime(
                          r.lastRunAt!,
                          timezone: r.timezone,
                        ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(
                    '3 Jadwal Berikutnya',
                    'Next 3 Scheduled Runs',
                  ),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                if (nextRuns.isEmpty)
                  Text(
                    r.completed
                        ? context.tr(
                            'Pengingat sekali ini sudah selesai dijalankan.',
                            'This one-time reminder has completed.',
                          )
                        : context.tr(
                            'Pengingat sedang nonaktif. Aktifkan untuk melihat jadwal.',
                            'Reminder is paused. Enable it to compute upcoming runs.',
                          ),
                    style: TextStyle(
                      fontSize: 13,
                      color: context.colors.textSecondary,
                    ),
                  )
                else
                  ...List.generate(nextRuns.length, (i) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      leading: CircleAvatar(
                        radius: 13,
                        backgroundColor: context.colors.softBlue,
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.deepBlue,
                          ),
                        ),
                      ),
                      title: Text(
                        DonationReminder.formatScheduleDateTime(
                          nextRuns[i],
                          timezone: r.timezone,
                        ),
                        style: const TextStyle(fontSize: 13),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ),
        if (r.history.isNotEmpty) ...[
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('Riwayat Pengingat', 'Reminder History'),
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ...r.history.take(5).map(
                    (dt) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        '• ${DonationReminder.formatScheduleDateTime(dt, timezone: r.timezone)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: (_sendingPreview || !r.enabled || r.completed)
              ? null
              : () => _previewNotification(r),
          icon: const Icon(Icons.notifications_active_rounded),
          label: Text(
            context.tr('Preview Notifikasi', 'Preview Notification'),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReminderFormScreen(
                      existing: r,
                      isDemo: widget.isDemo,
                    ),
                  ),
                ),
                icon: const Icon(Icons.edit_outlined),
                label: Text(context.tr('Edit', 'Edit')),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                ),
                onPressed: () async {
                  final yes = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Hapus Pengingat?'),
                      content: Text('Hapus "${r.title}"?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, false),
                          child: const Text('Batal'),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(0, 40),
                            backgroundColor: Colors.red,
                          ),
                          onPressed: () => Navigator.pop(ctx, true),
                          child: const Text('Hapus'),
                        ),
                      ],
                    ),
                  );
                  if (yes != true) return;
                  if (widget.isDemo) {
                    await _demo.deleteReminder(r.id);
                  } else {
                    await _service.deleteReminder(r.id);
                  }
                  if (mounted) Navigator.pop(context);
                },
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(context.tr('Hapus', 'Delete')),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    ),
    );
  }

  Widget _detailRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 132,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: context.colors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (widget.isDemo) {
      final r = _demo.reminderById(widget.reminderId) ?? widget.initial;
      return Scaffold(
        appBar: AppBar(title: Text(context.tr('Detail Pengingat', 'Reminder Detail'))),
        body: r == null
            ? const Center(child: Text('Pengingat tidak ditemukan.'))
            : _buildBody(r),
      );
    }
    return StreamBuilder<DonationReminder?>(
      stream: _service.watchReminder(widget.reminderId),
      initialData: widget.initial,
      builder: (context, snap) {
        final r = snap.data;
        return Scaffold(
          appBar: AppBar(
            title: Text(context.tr('Detail Pengingat', 'Reminder Detail')),
          ),
          body: r == null
              ? const Center(child: Text('Pengingat tidak ditemukan.'))
              : _buildBody(r),
        );
      },
    );
  }
}
