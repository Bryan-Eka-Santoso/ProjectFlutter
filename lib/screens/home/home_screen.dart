import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/dummy_data.dart' show DonationCampaign;
import '../../features/bryan/communities/community_models.dart';
import '../../features/bryan/communities/community_service.dart';
import '../../features/bryan/demo/demo_repository.dart';
import '../../features/bryan/demo/screens/demo_communities_view.dart';
import '../../features/bryan/impact/impact_analytics.dart';
import '../../features/bryan/messaging/bantu_kita_avatar.dart';
import '../../features/bryan/reminders/reminders_module.dart';
import '../../features/bryan/shared/bryan_widgets.dart';
import '../../features/bryan/shared/donation_organizer_chat_button.dart';
import '../../l10n/app_language.dart';
import '../../models/orphanage.dart';
import '../../providers/auth_provider.dart';
import '../../services/home_feed_service.dart';
import '../../services/notification_service.dart';
import '../../services/orphanage_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/orphanage_widgets.dart';
import '../../widgets/user_avatar.dart';

/// Home Dashboard Redesign (milik Bryan).
///
/// Mengonsumsi service Vincent (`AuthProvider`), Gilbert (`OrphanageService`),
/// Matthew (`campaigns` read-only via `HomeFeedService`, `donations` read-only
/// via `ImpactAnalyticsService`), serta Bryan (`NotificationService`, `CommunityService`).
class HomeScreen extends StatefulWidget {
  final VoidCallback onOpenDonationsTab;

  const HomeScreen({super.key, required this.onOpenDonationsTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _orphanageService = OrphanageService();
  final _notificationService = NotificationService();
  final _homeFeedService = HomeFeedService();
  final _impactService = ImpactAnalyticsService();
  final _communityService = CommunityService();
  final _reminderService = ReminderService();
  final _demo = DemoRepository.instance;

  late Stream<List<NeedRecord>> _needsStream;
  late Stream<List<Orphanage>> _orphanagesStream;
  late Stream<List<DonationCampaign>> _campaignsStream;
  late Stream<int> _unreadNotifStream;
  late Stream<ImpactAnalytics> _impactStream;
  late Stream<List<Community>> _communitiesStream;
  late Stream<List<DonationReminder>> _remindersStream;
  String? _lastUid;
  bool _hideBalance = true;

  @override
  void initState() {
    super.initState();
    _demo.addListener(_onDemoChanged);
    _initStreams(null);
  }

  void _onDemoChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _demo.removeListener(_onDemoChanged);
    super.dispose();
  }

  void _initStreams(String? uid) {
    _lastUid = uid;
    _needsStream = _orphanageService.watchNeeds();
    _orphanagesStream = _orphanageService.watchOrphanages();
    _campaignsStream = _homeFeedService.watchFeaturedCampaigns();
    _unreadNotifStream = _notificationService.watchUnreadCount();
    _impactStream = _impactService.watchMyAnalytics();
    _communitiesStream = _communityService.watchCommunities();
    _remindersStream = _reminderService.watchMyReminders();
  }

  Future<void> _refresh() async {
    setState(() => _initStreams(_lastUid));
    await Future<void>.delayed(const Duration(milliseconds: 350));
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (auth.uid != _lastUid) {
      _initStreams(auth.uid);
    }
    final user = auth.user;
    final balance = user?.walletBalance ?? 0;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 158,
              pinned: true,
              backgroundColor: AppTheme.deepBlue,
              foregroundColor: Colors.white,
              title: const Row(
                children: [
                  Icon(Icons.volunteer_activism_rounded, size: 22),
                  SizedBox(width: 8),
                  Text(
                    'Bantu Kita',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              actions: [
                StreamBuilder<int>(
                  stream: _unreadNotifStream,
                  builder: (context, snap) {
                    final unread = snap.data ?? 0;
                    return IconButton(
                      tooltip: context.tr('Notifikasi', 'Notifications'),
                      onPressed: () =>
                          Navigator.pushNamed(context, '/notifications'),
                      icon: Badge(
                        isLabelVisible: unread > 0,
                        label: Text(unread > 99 ? '99+' : '$unread'),
                        child: const Icon(Icons.notifications_outlined),
                      ),
                    );
                  },
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: AppTheme.headerGradient,
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 92, 16, 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (auth.uid != null) {
                            Navigator.pushNamed(
                              context,
                              '/social-profile',
                              arguments: auth.uid,
                            );
                          }
                        },
                        child: UserAvatar(
                          photoBase64: user?.photoBase64,
                          radius: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '${context.tr('Halo', 'Hi')}, ${user?.firstName ?? ''}!',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              context.tr(
                                'Siap menebar kebaikan hari ini?',
                                'Ready to spread kindness today?',
                              ),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Dompet Donasi Card (Vincent's AuthProvider)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: context.colors.softBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.account_balance_wallet_rounded,
                              color: AppTheme.deepBlue,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.tr(
                                    'Dompet Donasi',
                                    'Donation Wallet',
                                  ),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: context.colors.textSecondary,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      _hideBalance
                                          ? 'Rp••••••••'
                                          : rupiah(balance),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    GestureDetector(
                                      onTap: () => setState(
                                        () => _hideBalance = !_hideBalance,
                                      ),
                                      child: Icon(
                                        _hideBalance
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        size: 18,
                                        color: context.colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Chip(
                            backgroundColor: context.colors.softBlue,
                            label: Text(
                              user?.isOrphanage == true
                                  ? context.tr('Panti', 'Orphanage')
                                  : context.tr('Donatur', 'Donor'),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.deepBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Impact & Achievement Highlight Card (Bryan's ImpactAnalytics)
                  if (auth.uid != null)
                    StreamBuilder<ImpactAnalytics>(
                      stream: _impactStream,
                      builder: (context, snap) {
                        final stats = snap.data ?? ImpactAnalytics.empty();
                        return Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () =>
                                Navigator.pushNamed(context, '/achievements'),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        context.tr(
                                          'Dampak & Levelmu',
                                          'Your Impact & Level',
                                        ),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        'Level ${stats.level} • ${stats.dailyStreak} ${context.tr('hari streak', 'day streak')}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.deepBlue,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: stats.levelProgress,
                                      minHeight: 7,
                                      backgroundColor: context.colors.softBlue,
                                      color: AppTheme.deepBlue,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${rupiah(stats.totalAmount)} • ${stats.paidCount} ${context.tr('donasi', 'donations')}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: context.colors.textSecondary,
                                        ),
                                      ),
                                      Text(
                                        context.tr(
                                          'Lihat Lencana →',
                                          'View Badges →',
                                        ),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.deepBlue,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  const SizedBox(height: 14),

                  // Quick Menu (4 menu tetap, tanpa scroll horizontal)
                  Row(
                    children: [
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.favorite_rounded,
                          label: context.tr('Donasi', 'Donate'),
                          color: const Color(0xFF1570EF),
                          onTap: widget.onOpenDonationsTab,
                        ),
                      ),
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.location_on_rounded,
                          label: context.tr('Sekitar', 'Nearby'),
                          color: const Color(0xFF12B76A),
                          onTap: () => Navigator.pushNamed(context, '/nearby'),
                        ),
                      ),
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.alarm_rounded,
                          label: context.tr('Pengingat', 'Reminders'),
                          color: const Color(0xFFEE46BC),
                          onTap: () =>
                              Navigator.pushNamed(context, '/reminders'),
                        ),
                      ),
                      Expanded(
                        child: _QuickAction(
                          icon: Icons.diversity_3_rounded,
                          label: context.tr('Sosial', 'Social'),
                          color: const Color(0xFF7A5AF8),
                          onTap: () => _openSocialMenu(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Pengingat Donasi Mendatang (Live Firestore / Demo Mode)
                  SectionHeader(
                    title: _demo.demoMode
                        ? '[DEMO] ${context.tr('Pengingat Mendatang', 'Upcoming Reminders')}'
                        : context.tr('Pengingat Mendatang', 'Upcoming Reminders'),
                    actionText: context.tr('Atur', 'Manage'),
                    onAction: () => Navigator.pushNamed(context, '/reminders'),
                  ),
                  const SizedBox(height: 8),
                  if (_demo.demoMode)
                    _buildReminderPreview(context, _demo.upcomingReminders, isDemo: true)
                  else if (auth.uid == null)
                    _EmptyCard(
                      icon: Icons.alarm_outlined,
                      text: context.tr(
                        'Masuk untuk mengatur jadwal pengingat donasimu.',
                        'Sign in to manage your donation reminders.',
                      ),
                    )
                  else
                    StreamBuilder<List<DonationReminder>>(
                      stream: _remindersStream,
                      builder: (context, snap) {
                        if (snap.hasError && isPermissionDenied(snap.error!)) {
                          return const RulesPendingBanner(
                            collectionLabel: 'donation_reminders',
                          );
                        }
                        final upcoming = (snap.data ?? const <DonationReminder>[])
                            .where((r) => r.enabled && !r.completed)
                            .toList();
                        return _buildReminderPreview(context, upcoming, isDemo: false);
                      },
                    ),
                  const SizedBox(height: 18),

                  // Kebutuhan Panti Mendesak (Gilbert's OrphanageService)
                  SectionHeader(
                    title: context.tr(
                      'Kebutuhan Panti Mendesak',
                      'Urgent Orphanage Needs',
                    ),
                    actionText: context.tr('Lihat Sekitar', 'See Nearby'),
                    onAction: () => Navigator.pushNamed(context, '/nearby'),
                  ),
                  const SizedBox(height: 10),
                  if (auth.uid == null)
                    _EmptyCard(
                      icon: Icons.lock_outline_rounded,
                      text: context.tr(
                        'Masuk untuk melihat kebutuhan panti terbaru.',
                        'Sign in to view urgent orphanage needs.',
                      ),
                    )
                  else
                    StreamBuilder<List<NeedRecord>>(
                      stream: _needsStream,
                      builder: (context, snap) {
                        if (snap.hasError) {
                          return _EmptyCard(
                            icon: Icons.error_outline_rounded,
                            text: context.tr(
                              'Gagal memuat kebutuhan panti.',
                              'Failed to load orphanage needs.',
                            ),
                          );
                        }
                        if (snap.connectionState == ConnectionState.waiting &&
                            !snap.hasData) {
                          return const Column(
                            children: [
                              SkeletonBox(height: 92),
                              SizedBox(height: 8),
                              SkeletonBox(height: 92),
                            ],
                          );
                        }
                        final needs = (snap.data ?? const <NeedRecord>[])
                            .take(3)
                            .toList();
                        if (needs.isEmpty) {
                          return _EmptyCard(
                            icon: Icons.inventory_2_outlined,
                            text: context.tr(
                              'Belum ada kebutuhan panti yang terdaftar.',
                              'No orphanage needs posted yet.',
                            ),
                          );
                        }
                        return Column(
                          children: needs
                              .map(
                                (need) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: LiveNeedCard(
                                    need: need,
                                    onTap: () => Navigator.pushNamed(
                                      context,
                                      '/orphanage-need',
                                      arguments: need,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                  const SizedBox(height: 16),

                  // Panti Terdekat (Gilbert's OrphanageService + Bryan ChatWithOrphanageButton)
                  SectionHeader(
                    title: context.tr('Panti Terdekat', 'Nearby Orphanages'),
                    actionText: context.tr('Lihat Semua', 'See All'),
                    onAction: () => Navigator.pushNamed(context, '/nearby'),
                  ),
                  const SizedBox(height: 10),
                  if (auth.uid == null)
                    _EmptyCard(
                      icon: Icons.lock_outline_rounded,
                      text: context.tr(
                        'Masuk untuk melihat daftar panti asuhan.',
                        'Sign in to browse orphanages.',
                      ),
                    )
                  else
                    StreamBuilder<List<Orphanage>>(
                      stream: _orphanagesStream,
                      builder: (context, snap) {
                        if (snap.connectionState == ConnectionState.waiting &&
                            !snap.hasData) {
                          return const SkeletonBox(height: 76);
                        }
                        final list = (snap.data ?? const <Orphanage>[])
                            .take(3)
                            .toList();
                        if (list.isEmpty) {
                          return _EmptyCard(
                            icon: Icons.home_work_outlined,
                            text: context.tr(
                              'Belum ada panti asuhan terdaftar.',
                              'No orphanages registered yet.',
                            ),
                          );
                        }
                        return Column(
                          children: list
                              .map(
                                (p) => Card(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: context.colors.softBlue,
                                      child: const Icon(
                                        Icons.home_work_rounded,
                                        color: AppTheme.deepBlue,
                                      ),
                                    ),
                                    title: p.verified
                                        ? VerifiedBadge(label: p.name)
                                        : Text(
                                            p.name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                    subtitle: Text(
                                      p.address,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    trailing: p.ownerUid != auth.uid &&
                                            p.ownerUid.isNotEmpty
                                        ? ChatWithOrphanageButton(
                                            ownerUid: p.ownerUid,
                                            orphanageName: p.name,
                                            compact: true,
                                          )
                                        : const Icon(
                                            Icons.chevron_right_rounded,
                                          ),
                                    onTap: () => Navigator.pushNamed(
                                      context,
                                      '/orphanage-profile',
                                      arguments: p.id,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                  const SizedBox(height: 16),

                  // Kampanye Donasi Pilihan (read-only from Firestore `campaigns`)
                  SectionHeader(
                    title: context.tr(
                      'Kampanye Donasi Pilihan',
                      'Featured Campaigns',
                    ),
                    actionText: context.tr('Lihat Semua', 'See All'),
                    onAction: widget.onOpenDonationsTab,
                  ),
                  const SizedBox(height: 10),
                  if (auth.uid == null)
                    _EmptyCard(
                      icon: Icons.lock_outline_rounded,
                      text: context.tr(
                        'Masuk untuk melihat kampanye pilihan.',
                        'Sign in to view featured campaigns.',
                      ),
                    )
                  else
                    StreamBuilder<List<DonationCampaign>>(
                      stream: _campaignsStream,
                      builder: (context, snap) {
                        if (snap.connectionState == ConnectionState.waiting &&
                            !snap.hasData) {
                          return const SkeletonBox(height: 180);
                        }
                        final campaigns =
                            snap.data ?? const <DonationCampaign>[];
                        if (campaigns.isEmpty) {
                          return _EmptyCard(
                            icon: Icons.volunteer_activism_outlined,
                            text: context.tr(
                              'Belum ada kampanye aktif saat ini.',
                              'No active campaigns right now.',
                            ),
                          );
                        }
                        return Column(
                          children: campaigns
                              .map(
                                (campaign) => Stack(
                                  children: [
                                    CampaignCard(
                                      campaign: campaign,
                                      onTap: () => Navigator.pushNamed(
                                        context,
                                        '/donation-detail',
                                        arguments: campaign,
                                      ),
                                    ),
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: IconButton.filledTonal(
                                        tooltip: context.tr(
                                          'Bagikan ke Chat',
                                          'Share to Chat',
                                        ),
                                        onPressed: () =>
                                            showShareDestinationSheet(
                                              context,
                                              targetType: 'campaign',
                                              targetId: campaign.id,
                                              title: campaign.title,
                                              subtitle: campaign.organizer,
                                            ),
                                        icon: const Icon(
                                          Icons.share_rounded,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                  const SizedBox(height: 16),

                  // Rekomendasi Komunitas (Bryan's CommunityService / Demo Mode)
                  SectionHeader(
                    title: _demo.demoMode
                        ? '[DEMO] ${context.tr('Rekomendasi Komunitas', 'Recommended Communities')}'
                        : context.tr(
                            'Rekomendasi Komunitas',
                            'Recommended Communities',
                          ),
                    actionText: context.tr('Jelajahi', 'Explore'),
                    onAction: () =>
                        Navigator.pushNamed(context, '/communities'),
                  ),
                  const SizedBox(height: 8),
                  if (_demo.demoMode)
                    Column(
                      children: _demo.communities
                          .take(3)
                          .map(
                            (c) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: BantuKitaAvatar(
                                  name: c.name,
                                  assetPath: c.avatarAsset,
                                  size: 42,
                                ),
                                title: Text(
                                  c.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                subtitle: Text(
                                  '${c.category} • ${c.memberCount} ${context.tr('Anggota', 'Members')}',
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                ),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DemoCommunityDetailScreen(
                                      communityId: c.id,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  else if (auth.uid != null)
                    StreamBuilder<List<Community>>(
                      stream: _communitiesStream,
                      builder: (context, snap) {
                        if (snap.hasError && isPermissionDenied(snap.error!)) {
                          return const RulesPendingBanner(
                            collectionLabel: 'communities',
                          );
                        }
                        final list = (snap.data ?? const <Community>[])
                            .take(3)
                            .toList();
                        if (list.isEmpty) {
                          return _EmptyCard(
                            icon: Icons.groups_outlined,
                            text: context.tr(
                              'Belum ada komunitas. Yuk buat komunitas relawan pertamamu!',
                              'No communities yet. Create the first volunteer group!',
                            ),
                          );
                        }
                        return Column(
                          children: list
                              .map(
                                (c) => Card(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: context.colors.softBlue,
                                      child: const Icon(
                                        Icons.groups_rounded,
                                        color: AppTheme.deepBlue,
                                      ),
                                    ),
                                    title: Text(
                                      c.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    subtitle: Text(
                                      '${c.category} • ${c.memberCount} ${context.tr('Anggota', 'Members')}',
                                    ),
                                    trailing: const Icon(
                                      Icons.chevron_right_rounded,
                                    ),
                                    onTap: () => Navigator.pushNamed(
                                      context,
                                      '/community-detail',
                                      arguments: c,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                  const SizedBox(height: 16),

                  // Donation Motivation (positif & jujur)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.colors.softBlue,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          color: AppTheme.deepBlue,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            context.tr(
                              'Langkah kecil yang konsisten dapat menghadirkan dukungan nyata bagi sesama. Terima kasih sudah berbagi melalui Bantu Kita.',
                              'Consistent small steps can bring real support to others. Thank you for sharing through Bantu Kita.',
                            ),
                            style: TextStyle(
                              fontSize: 13,
                              color: context.colors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
  void _openSocialMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFF79009).withValues(alpha: 0.14),
                child: const Icon(
                  Icons.people_rounded,
                  color: Color(0xFFF79009),
                ),
              ),
              title: Text(
                context.tr('Pertemanan', 'Friends'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                context.tr(
                  'Cari teman, permintaan masuk, dan daftar teman',
                  'Find friends, requests, and your friends list',
                ),
                style: const TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.pushNamed(context, '/friends');
              },
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF7A5AF8).withValues(alpha: 0.14),
                child: const Icon(
                  Icons.groups_rounded,
                  color: Color(0xFF7A5AF8),
                ),
              ),
              title: Text(
                context.tr('Komunitas Relawan', 'Volunteer Communities'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                context.tr(
                  'Jelajahi, buat, dan diskusi bersama komunitas',
                  'Explore, create, and chat with communities',
                ),
                style: const TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.pushNamed(context, '/communities');
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderPreview(
    BuildContext context,
    List<DonationReminder> upcoming, {
    required bool isDemo,
  }) {
    final items = upcoming.take(2).toList();
    if (items.isEmpty) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.alarm_add_rounded, color: AppTheme.deepBlue),
          title: Text(
            context.tr('Belum ada pengingat aktif', 'No active reminders'),
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            context.tr(
              'Buat jadwal rutin agar tidak melewatkan momen berbagi.',
              'Create a schedule so you never miss a moment to share.',
            ),
            style: const TextStyle(fontSize: 12),
          ),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.pushNamed(context, '/reminders'),
        ),
      );
    }
    return Column(
      children: items.map((r) {
        final next = r.nextRunDate();
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: context.colors.softBlue,
              child: const Icon(Icons.alarm_rounded, color: AppTheme.deepBlue),
            ),
            title: Text(
              r.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              next != null
                  ? DonationReminder.formatScheduleDateTime(next, timezone: r.timezone)
                  : r.scheduleSummary,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ReminderDetailScreen(
                  reminderId: r.id,
                  initial: r,
                  isDemo: isDemo,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const _EmptyCard({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: context.colors.textSecondary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 13,
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: SizedBox(
        width: 78,
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: context.colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
