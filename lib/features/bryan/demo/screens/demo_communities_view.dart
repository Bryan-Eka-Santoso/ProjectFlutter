import 'package:flutter/material.dart';
import '../../../../l10n/app_language.dart';
import '../../../../theme/app_theme.dart';
import '../../messaging/bantu_kita_avatar.dart';
import '../../messaging/donation_share_card.dart';
import '../demo_models.dart';
import '../demo_repository.dart';
import 'demo_chat_screen.dart';

/// Explore & My Communities interaktif untuk 5 demo komunitas (persisten lokal).
class DemoCommunitiesView extends StatefulWidget {
  const DemoCommunitiesView({super.key});

  @override
  State<DemoCommunitiesView> createState() => _DemoCommunitiesViewState();
}

class _DemoCommunitiesViewState extends State<DemoCommunitiesView> {
  final _repo = DemoRepository.instance;
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _repo.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _repo.removeListener(_onChanged);
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openCreateDialog() async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final rulesCtrl = TextEditingController();
    var category = 'Volunteer';
    var isPrivate = false;
    final formKey = GlobalKey<FormState>();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dCtx, setDState) => AlertDialog(
          title: const Text('[DEMO] Buat Komunitas'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                    decoration: const InputDecoration(
                      labelText: 'Nama Komunitas',
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Kategori'),
                    items: const [
                      'Volunteer',
                      'Education',
                      'Social Donation',
                      'Orphanage Support',
                      'Environment',
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setDState(() => category = v ?? 'Volunteer'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Deskripsi'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: rulesCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Aturan'),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Privat (perlu approval)'),
                    value: isPrivate,
                    onChanged: (v) => setDState(() => isPrivate = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dCtx, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dCtx, true);
                }
              },
              child: const Text('Buat'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && mounted) {
      final created = await _repo.createCommunity(
        name: nameCtrl.text,
        description: descCtrl.text,
        category: category,
        isPrivate: isPrivate,
        rules: rulesCtrl.text,
      );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DemoCommunityDetailScreen(communityId: created.id),
        ),
      );
    }
    nameCtrl.dispose();
    descCtrl.dispose();
    rulesCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final all = _repo.communities
        .where(
          (c) =>
              q.isEmpty ||
              c.name.toLowerCase().contains(q) ||
              c.category.toLowerCase().contains(q),
        )
        .toList();
    final mine = all.where((c) => c.isJoined).toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.deepBlue,
        foregroundColor: Colors.white,
        onPressed: _openCreateDialog,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Buat Komunitas'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            color: AppTheme.warning.withValues(alpha: 0.14),
            child: Text(
              '[DEMO] ${all.length} Komunitas • ${mine.length} Diikuti',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'Cari komunitas demo...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [_buildList(all), _buildList(mine)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<DemoCommGroup> list) {
    if (list.isEmpty) {
      return Center(
        child: Text(
          'Belum ada komunitas.',
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: list.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final c = list[i];
        return Card(
          child: ListTile(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DemoCommunityDetailScreen(communityId: c.id),
              ),
            ),
            leading: BantuKitaAvatar(
              name: c.name,
              assetPath: c.avatarAsset,
              size: 48,
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    c.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                if (c.isPrivate)
                  const Icon(Icons.lock_outline_rounded, size: 15),
              ],
            ),
            subtitle: Text(
              '${c.category} • ${c.memberCount} Anggota'
              '${c.isJoined ? ' • ${c.myRole!.label}' : (c.myJoinRequestPending ? ' • Menunggu Persetujuan' : '')}',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
        );
      },
    );
  }
}

/// Detail Komunitas lengkap dengan 5 tab + role management + leave/join/requests!
class DemoCommunityDetailScreen extends StatefulWidget {
  final String communityId;

  const DemoCommunityDetailScreen({super.key, required this.communityId});

  @override
  State<DemoCommunityDetailScreen> createState() =>
      _DemoCommunityDetailScreenState();
}

class _DemoCommunityDetailScreenState extends State<DemoCommunityDetailScreen> {
  final _repo = DemoRepository.instance;
  String _memberFilter = 'all';

  @override
  void initState() {
    super.initState();
    _repo.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _repo.removeListener(_onChanged);
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  String _memberName(String uid) => uid == 'me'
      ? 'Saya'
      : (_repo.userById(uid)?.displayName ?? 'Pengguna tidak tersedia');

  void _openMemberProfile(DemoCommMember m, DemoCommGroup c) {
    final u = m.userId == 'me' ? null : _repo.userById(m.userId);
    final name = _memberName(m.userId);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BantuKitaAvatar(
                name: name,
                assetPath: u?.avatarAsset,
                size: 68,
                isOnline: u?.isOnline ?? false,
              ),
              const SizedBox(height: 10),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Chip(label: Text('${m.role.label} • ${c.name}')),
              if (u != null && u.bio.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  u.bio,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: context.colors.textSecondary),
                ),
              ],
              if (m.userId != 'me' && u != null) ...[
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  children: [
                    if (_repo.relationOf(u.id) == DemoFriendRelation.none)
                      OutlinedButton.icon(
                        onPressed: () {
                          _repo.sendFriendRequest(u.id);
                          Navigator.pop(ctx);
                          _snack('Permintaan pertemanan dikirim ke $name.');
                        },
                        icon: const Icon(Icons.person_add_rounded, size: 18),
                        label: const Text('Tambah Teman'),
                      ),
                    ElevatedButton.icon(
                      onPressed: () {
                        final conv = _repo.openOrCreateDirectChat(u.id);
                        Navigator.pop(ctx);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DemoChatScreen(conversationId: conv.id),
                          ),
                        );
                      },
                      icon: const Icon(Icons.chat_rounded, size: 18),
                      label: const Text('Pesan'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLeave(DemoCommGroup c) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari Komunitas'),
        content: const Text(
          'Apakah kamu yakin ingin keluar dari komunitas ini? Kamu tidak akan lagi menerima pesan dan pembaruan komunitas.',
        ),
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
            child: const Text('Keluar Komunitas'),
          ),
        ],
      ),
    );
    if (yes != true) return;
    try {
      await _repo.leaveCommunity(c.id);
      _snack('Kamu telah keluar dari ${c.name}.');
    } catch (e) {
      _snack('$e');
    }
  }

  Future<void> _openEditDialog(DemoCommGroup c) async {
    final nameCtrl = TextEditingController(text: c.name);
    final descCtrl = TextEditingController(text: c.description);
    final rulesCtrl = TextEditingController(text: c.rules);
    var isPrivate = c.isPrivate;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dCtx, setDState) => AlertDialog(
          title: const Text('Edit Komunitas'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Nama'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Deskripsi'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: rulesCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Aturan'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Privat'),
                  value: isPrivate,
                  onChanged: (v) => setDState(() => isPrivate = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dCtx, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
              onPressed: () => Navigator.pop(dCtx, true),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    if (ok == true) {
      await _repo.editCommunity(
        c.id,
        name: nameCtrl.text,
        description: descCtrl.text,
        rules: rulesCtrl.text,
        isPrivate: isPrivate,
      );
      _snack('Komunitas diperbarui.');
    }
    nameCtrl.dispose();
    descCtrl.dispose();
    rulesCtrl.dispose();
  }

  Future<void> _openAnnouncementDialog(DemoCommGroup c) async {
    final tCtrl = TextEditingController();
    final bCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Buat Pengumuman'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tCtrl,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: bCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Isi'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Kirim'),
          ),
        ],
      ),
    );
    if (ok == true && tCtrl.text.trim().isNotEmpty) {
      await _repo.postAnnouncement(
        c.id,
        title: tCtrl.text,
        body: bCtrl.text,
      );
      _snack('Pengumuman ditambahkan.');
    }
    tCtrl.dispose();
    bCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _repo.communityById(widget.communityId);
    if (c == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Komunitas')),
        body: const Center(child: Text('Komunitas telah dihapus.')),
      );
    }

    final role = c.myRole;
    DemoCommMember? ownerMember;
    for (final m in c.members) {
      if (m.role == DemoCommRole.owner) ownerMember = m;
    }
    final ownerName = ownerMember == null ? '-' : _memberName(ownerMember.userId);
    final adminCount = c.members
        .where(
          (m) => m.role == DemoCommRole.owner || m.role == DemoCommRole.admin,
        )
        .length;
    final sortedMembers = [...c.members]
      ..sort((a, b) => a.role.index.compareTo(b.role.index));
    final filteredMembers = sortedMembers.where((m) {
      return switch (_memberFilter) {
        'admins' =>
          m.role == DemoCommRole.owner || m.role == DemoCommRole.admin,
        'moderators' => m.role == DemoCommRole.moderator,
        'members' => m.role == DemoCommRole.member,
        _ => true,
      };
    }).toList();

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: Text(c.name, style: const TextStyle(fontSize: 16)),
          actions: [
            IconButton(
              tooltip: 'Bagikan Komunitas',
              onPressed: () => _snack(
                '[DEMO] Tautan komunitas "${c.name}" disalin untuk dibagikan.',
              ),
              icon: const Icon(Icons.share_rounded),
            ),
            if (role?.canManageMembers == true)
              IconButton(
                tooltip: 'Edit Komunitas',
                onPressed: () => _openEditDialog(c),
                icon: const Icon(Icons.edit_outlined),
              ),
            if (c.isJoined)
              PopupMenuButton<String>(
                onSelected: (v) async {
                  if (v == 'leave') {
                    await _confirmLeave(c);
                  } else if (v == 'delete') {
                    await _repo.deleteCommunity(c.id);
                    if (context.mounted) Navigator.pop(context);
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'leave',
                    child: Text('Keluar dari Komunitas'),
                  ),
                  if (role == DemoCommRole.owner)
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Hapus Komunitas',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            labelColor: AppTheme.deepBlue,
            indicatorColor: AppTheme.deepBlue,
            tabs: [
              Tab(text: 'Diskusi'),
              Tab(text: 'Anggota'),
              Tab(text: 'Donasi'),
              Tab(text: 'Pengumuman'),
              Tab(text: 'Tentang'),
            ],
          ),
        ),
        body: Column(
          children: [
            // Compact header with cover & avatar & dynamic count
            SizedBox(
              height: 112,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    c.coverAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Container(color: context.colors.softBlue),
                  ),
                  Container(color: Colors.black.withValues(alpha: 0.45)),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        BantuKitaAvatar(
                          name: c.name,
                          assetPath: c.avatarAsset,
                          size: 56,
                          showBorder: true,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${c.category} • ${c.memberCount} Anggota • ${c.isPrivate ? 'Privat' : 'Publik'}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Owner: $ownerName • $adminCount Admin',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!c.isJoined)
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(0, 34),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              backgroundColor: c.myJoinRequestPending
                                  ? Colors.grey
                                  : AppTheme.deepBlue,
                            ),
                            onPressed: () async {
                              if (c.myJoinRequestPending) {
                                await _repo.cancelJoinRequest(c.id);
                                _snack('Permintaan dibatalkan.');
                              } else {
                                final joined = await _repo
                                    .joinOrRequestCommunity(c.id);
                                _snack(
                                  joined
                                      ? 'Berhasil bergabung!'
                                      : 'Menunggu persetujuan admin.',
                                );
                              }
                            },
                            child: Text(
                              c.myJoinRequestPending
                                  ? 'Batalkan'
                                  : (c.isPrivate ? 'Ajukan' : 'Gabung'),
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // 1. Discussion
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: c.isJoined
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.forum_rounded,
                                  size: 52,
                                  color: AppTheme.deepBlue,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  '${c.memberCount} anggota aktif di ruang diskusi grup.',
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 14),
                                ElevatedButton.icon(
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DemoChatScreen(
                                        conversationId: c.conversationId,
                                      ),
                                    ),
                                  ),
                                  icon: const Icon(Icons.chat_rounded),
                                  label: const Text('Buka Chat Grup'),
                                ),
                              ],
                            )
                          : Text(
                              c.myJoinRequestPending
                                  ? 'Permintaan bergabung sedang menunggu persetujuan admin.'
                                  : 'Gabung komunitas terlebih dahulu untuk membaca & mengirim pesan.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: context.colors.textSecondary,
                              ),
                            ),
                    ),
                  ),
                  // 2. Members & Roles
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Text(
                        '${c.name} — ${c.memberCount} Anggota',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _memberChip('all', 'All (${c.members.length})'),
                            _memberChip('admins', 'Admins'),
                            _memberChip('moderators', 'Moderators'),
                            _memberChip('members', 'Members'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (role?.canManageMembers == true &&
                          c.joinRequestUserIds.isNotEmpty) ...[
                        const Text(
                          'Permintaan Bergabung Masuk',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        ...c.joinRequestUserIds.map((uid) {
                          final u = _repo.userById(uid);
                          return Card(
                            child: ListTile(
                              leading: BantuKitaAvatar(
                                name: u?.displayName ?? uid,
                                assetPath: u?.avatarAsset,
                                size: 40,
                              ),
                              title: Text(u?.displayName ?? uid),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.check_circle_rounded,
                                      color: AppTheme.success,
                                    ),
                                    onPressed: () =>
                                        _repo.approveJoinRequest(c.id, uid),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.cancel_rounded,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        _repo.rejectJoinRequest(c.id, uid),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const Divider(height: 24),
                      ],
                      ...filteredMembers.map((m) {
                        final u = _repo.userById(m.userId);
                        final name = _memberName(m.userId);
                        final canManage =
                            role?.canManageMembers == true &&
                            m.userId != 'me' &&
                            m.role != DemoCommRole.owner;
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            onTap: () => _openMemberProfile(m, c),
                            leading: BantuKitaAvatar(
                              name: name,
                              assetPath: u?.avatarAsset,
                              size: 42,
                              isOnline: u?.isOnline ?? false,
                            ),
                            title: Text(
                              name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(m.role.label),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Chip(
                                  backgroundColor:
                                      m.role == DemoCommRole.owner ||
                                          m.role == DemoCommRole.admin
                                      ? context.colors.softBlue
                                      : null,
                                  label: Text(
                                    m.role.label,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ),
                                if (canManage)
                                  PopupMenuButton<String>(
                                    onSelected: (v) async {
                                      try {
                                        if (v == 'admin') {
                                          await _repo.setMemberRole(
                                            c.id,
                                            m.userId,
                                            DemoCommRole.admin,
                                          );
                                        } else if (v == 'mod') {
                                          await _repo.setMemberRole(
                                            c.id,
                                            m.userId,
                                            DemoCommRole.moderator,
                                          );
                                        } else if (v == 'member') {
                                          await _repo.setMemberRole(
                                            c.id,
                                            m.userId,
                                            DemoCommRole.member,
                                          );
                                        } else if (v == 'transfer') {
                                          await _repo.transferOwnership(
                                            c.id,
                                            m.userId,
                                          );
                                          _snack(
                                            'Kepemilikan ditransfer ke $name.',
                                          );
                                        } else if (v == 'kick') {
                                          await _repo.removeMember(
                                            c.id,
                                            m.userId,
                                          );
                                        } else if (v == 'ban') {
                                          await _repo.banMember(c.id, m.userId);
                                        }
                                      } catch (e) {
                                        _snack('$e');
                                      }
                                    },
                                    itemBuilder: (_) => [
                                      if (role?.canManageRoles == true) ...[
                                        const PopupMenuItem(
                                          value: 'admin',
                                          child: Text('Promote ke Admin'),
                                        ),
                                        const PopupMenuItem(
                                          value: 'mod',
                                          child: Text('Jadikan Moderator'),
                                        ),
                                        const PopupMenuItem(
                                          value: 'member',
                                          child: Text('Turunkan ke Member'),
                                        ),
                                        const PopupMenuItem(
                                          value: 'transfer',
                                          child: Text('Transfer Ownership'),
                                        ),
                                      ],
                                      const PopupMenuItem(
                                        value: 'kick',
                                        child: Text('Keluarkan'),
                                      ),
                                      const PopupMenuItem(
                                        value: 'ban',
                                        child: Text(
                                          'Ban Anggota',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        );
                      }),
                      if (role?.canManageMembers == true &&
                          c.bannedUserIds.isNotEmpty) ...[
                        const Divider(height: 24),
                        const Text(
                          'Daftar Banned',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        ...c.bannedUserIds.map(
                          (uid) => ListTile(
                            title: Text(_memberName(uid)),
                            trailing: TextButton(
                              onPressed: () => _repo.unbanMember(c.id, uid),
                              child: const Text('Unban'),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  // 3. Donations
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: (c.sharedCampaignIds.isEmpty
                            ? _repo.campaigns.take(2)
                            : c.sharedCampaignIds
                                  .map(_repo.campaignById)
                                  .whereType<DemoCampaign>())
                        .map(
                          (camp) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Center(
                              child: DonationShareCard(
                                shareType: 'campaign',
                                targetId: camp.id,
                                title: camp.title,
                                subtitle: camp.organizer,
                                imageAsset: camp.imageAsset,
                                collected: camp.collected,
                                target: camp.target,
                                isDemo: true,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  // 4. Announcements
                  Column(
                    children: [
                      if (role?.canPostAnnouncement == true)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                          child: ElevatedButton.icon(
                            onPressed: () => _openAnnouncementDialog(c),
                            icon: const Icon(Icons.campaign_outlined),
                            label: const Text('Buat Pengumuman'),
                          ),
                        ),
                      Expanded(
                        child: c.announcements.isEmpty
                            ? const Center(
                                child: Text('Belum ada pengumuman.'),
                              )
                            : ListView.separated(
                                padding: const EdgeInsets.all(16),
                                itemCount: c.announcements.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 10),
                                itemBuilder: (_, i) {
                                  final a = c.announcements[i];
                                  return Card(
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            a.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(a.body),
                                          const SizedBox(height: 6),
                                          Text(
                                            'Oleh ${a.authorName}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color:
                                                  context.colors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                  // 5. About
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr('Tentang', 'About'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(c.description),
                              const Divider(height: 24),
                              Text(
                                context.tr('Aturan Komunitas', 'Rules'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                c.rules.isEmpty
                                    ? 'Belum ada aturan tertulis.'
                                    : c.rules,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (c.isJoined)
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                          ),
                          onPressed: () => _confirmLeave(c),
                          icon: const Icon(Icons.exit_to_app_rounded),
                          label: const Text('Keluar dari Komunitas'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _memberChip(String key, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ChoiceChip(
        label: Text(label, style: const TextStyle(fontSize: 12)),
        selected: _memberFilter == key,
        selectedColor: context.colors.softBlue,
        onSelected: (_) => setState(() => _memberFilter = key),
      ),
    );
  }
}
