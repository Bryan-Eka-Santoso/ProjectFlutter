import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/chat_service.dart';
import '../../../services/home_feed_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/common_widgets.dart';
import '../demo/demo_repository.dart';
import '../demo/screens/demo_communities_view.dart';
import '../shared/bryan_widgets.dart';
import '../shared/donation_organizer_chat_button.dart';
import '../messaging/bantu_kita_avatar.dart';
import 'community_models.dart';
import 'community_service.dart';

/// Explore Communities, My Communities, Search, dan Create Community.
class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen> {
  final _service = CommunityService();
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openCreateDialog() async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    final rulesCtrl = TextEditingController();
    String category = 'Kegiatan Sosial';
    bool isPrivate = false;
    bool requiresApproval = false;
    final formKey = GlobalKey<FormState>();

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dCtx, setDState) => AlertDialog(
          title: Text(context.tr('Buat Komunitas', 'Create Community')),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? context.tr('Wajib diisi', 'Required')
                        : null,
                    decoration: InputDecoration(
                      labelText: context.tr('Nama Komunitas', 'Community Name'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: InputDecoration(
                      labelText: context.tr('Kategori', 'Category'),
                    ),
                    items: const [
                      'Kegiatan Sosial',
                      'Pendidikan',
                      'Panti Asuhan',
                      'Bencana Alam',
                      'Kesehatan',
                      'Lingkungan',
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) =>
                        setDState(() => category = v ?? 'Kegiatan Sosial'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: context.tr('Deskripsi', 'Description'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: locCtrl,
                    decoration: InputDecoration(
                      labelText: context.tr('Lokasi / Kota', 'Location / City'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: rulesCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: context.tr(
                        'Aturan Komunitas',
                        'Community Rules',
                      ),
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.tr('Privat', 'Private')),
                    value: isPrivate,
                    onChanged: (v) => setDState(() => isPrivate = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      context.tr(
                        'Perlu Persetujuan Admin',
                        'Require Approval',
                      ),
                    ),
                    value: requiresApproval,
                    onChanged: (v) => setDState(() => requiresApproval = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dCtx, false),
              child: Text(context.tr('Batal', 'Cancel')),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dCtx, true);
                }
              },
              child: Text(context.tr('Buat', 'Create')),
            ),
          ],
        ),
      ),
    );

    if (created == true && mounted) {
      try {
        final comm = await _service.createCommunity(
          name: nameCtrl.text,
          description: descCtrl.text,
          category: category,
          location: locCtrl.text,
          rules: rulesCtrl.text,
          isPrivate: isPrivate,
          requiresApproval: requiresApproval,
        );
        if (!mounted) return;
        await Navigator.pushNamed(
          context,
          '/community-detail',
          arguments: comm,
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
    nameCtrl.dispose();
    descCtrl.dispose();
    locCtrl.dispose();
    rulesCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (DemoRepository.instance.demoMode) {
      return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              '[DEMO] ${context.tr('Komunitas Relawan', 'Communities')}',
            ),
            bottom: TabBar(
              labelColor: AppTheme.deepBlue,
              indicatorColor: AppTheme.deepBlue,
              tabs: [
                Tab(text: context.tr('Jelajahi', 'Explore')),
                Tab(text: context.tr('Komunitasku', 'My Communities')),
              ],
            ),
          ),
          body: const DemoCommunitiesView(),
        ),
      );
    }
    final uid = context.watch<AuthProvider>().uid;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('Komunitas Relawan', 'Volunteer Communities')),
          bottom: TabBar(
            labelColor: AppTheme.deepBlue,
            indicatorColor: AppTheme.deepBlue,
            tabs: [
              Tab(text: context.tr('Jelajahi', 'Explore')),
              Tab(text: context.tr('Komunitasku', 'My Communities')),
            ],
          ),
        ),
        floatingActionButton: uid == null
            ? null
            : FloatingActionButton.extended(
                backgroundColor: AppTheme.deepBlue,
                foregroundColor: Colors.white,
                onPressed: _openCreateDialog,
                icon: const Icon(Icons.add_rounded),
                label: Text(context.tr('Buat Komunitas', 'Create')),
              ),
        body: StreamBuilder<List<Community>>(
          stream: _service.watchCommunities(),
          builder: (context, snap) {
            final rulesBlocked =
                snap.hasError && isPermissionDenied(snap.error!);
            final q = _query.trim().toLowerCase();
            final all = (snap.data ?? const <Community>[]).where((c) {
              if (q.isEmpty) return true;
              return c.name.toLowerCase().contains(q) ||
                  c.category.toLowerCase().contains(q) ||
                  c.location.toLowerCase().contains(q);
            }).toList();

            final mine = all.where((c) => c.ownerUid == uid).toList();

            return Column(
              children: [
                if (rulesBlocked)
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: RulesPendingBanner(collectionLabel: 'communities'),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: context.tr(
                        'Cari komunitas atau kategori...',
                        'Search communities or categories...',
                      ),
                      prefixIcon: const Icon(Icons.search_rounded),
                    ),
                  ),
                ),
                Expanded(
                  child: snap.connectionState == ConnectionState.waiting &&
                          !snap.hasData
                      ? const Center(child: CircularProgressIndicator())
                      : TabBarView(
                          children: [
                            _buildList(all),
                            _buildList(mine),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildList(List<Community> list) {
    if (list.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            context.tr(
              'Belum ada komunitas. Jadilah yang pertama membuatnya!',
              'No communities yet. Be the first to create one!',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(color: context.colors.textSecondary),
          ),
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
            onTap: () =>
                Navigator.pushNamed(context, '/community-detail', arguments: c),
            leading: CircleAvatar(
              backgroundColor: context.colors.softBlue,
              child: const Icon(
                Icons.groups_rounded,
                color: AppTheme.deepBlue,
              ),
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
              '${c.category} • ${c.memberCount} ${context.tr('Anggota', 'Members')}',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
        );
      },
    );
  }
}

/// Loader route `/community-detail` saat menerima `String communityId`
/// (mis. dari header Chat Komunitas). Tidak pernah fallback ke Explore.
class CommunityDetailByIdScreen extends StatelessWidget {
  final String communityId;

  const CommunityDetailByIdScreen({super.key, required this.communityId});

  @override
  Widget build(BuildContext context) {
    if (DemoRepository.instance.demoMode &&
        DemoRepository.instance.communityById(communityId) != null) {
      return DemoCommunityDetailScreen(communityId: communityId);
    }
    return StreamBuilder<Community?>(
      stream: CommunityService().watchCommunity(communityId),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
          return Scaffold(
            appBar: AppBar(title: Text(context.tr('Komunitas', 'Community'))),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text(context.tr('Komunitas', 'Community'))),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  isPermissionDenied(snap.error!)
                      ? context.tr(
                          'Akses Firestore untuk komunitas menunggu deploy rules.',
                          'Firestore access for communities is awaiting rules deploy.',
                        )
                      : context.tr(
                          'Gagal memuat komunitas: ${snap.error}',
                          'Failed to load community: ${snap.error}',
                        ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }
        final comm = snap.data;
        if (comm == null) {
          return Scaffold(
            appBar: AppBar(title: Text(context.tr('Komunitas', 'Community'))),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  context.tr(
                    'Komunitas tidak ditemukan atau sudah dihapus.',
                    'Community not found or has been deleted.',
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }
        return CommunityDetailScreen(community: comm);
      },
    );
  }
}

/// Detail Komunitas lengkap dengan 5 tab: Chat, Members, Donations, Announcements, About.
class CommunityDetailScreen extends StatefulWidget {
  final Community community;

  const CommunityDetailScreen({super.key, required this.community});

  @override
  State<CommunityDetailScreen> createState() => _CommunityDetailScreenState();
}

class _CommunityDetailScreenState extends State<CommunityDetailScreen> {
  final _service = CommunityService();
  final _chatService = ChatService();
  final _feedService = HomeFeedService();

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _postAnnouncement(Community c) async {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.tr('Pengumuman Baru', 'New Announcement')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: context.tr('Judul', 'Title'),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: bodyCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: context.tr('Isi Pengumuman', 'Body'),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.tr('Batal', 'Cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.tr('Kirim', 'Publish')),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      try {
        await _service.postAnnouncement(
          community: c,
          title: titleCtrl.text,
          body: bodyCtrl.text,
        );
        _snack(context.tr('Pengumuman dipublikasikan.', 'Published.'));
      } catch (e) {
        _snack('$e');
      }
    }
    titleCtrl.dispose();
    bodyCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (DemoRepository.instance.demoMode &&
        DemoRepository.instance.communityById(widget.community.id) != null) {
      return DemoCommunityDetailScreen(communityId: widget.community.id);
    }
    final auth = context.watch<AuthProvider>();
    final uid = auth.uid;
    final myName = auth.user?.name.trim() ?? '';
    return StreamBuilder<Community?>(
      stream: _service.watchCommunity(widget.community.id),
      initialData: widget.community,
      builder: (context, commSnap) {
        final c = commSnap.data ?? widget.community;
        return StreamBuilder<List<CommunityMember>>(
          stream: _service.watchMembers(c.id),
          builder: (context, memberSnap) {
            final members = memberSnap.data ?? const <CommunityMember>[];
            CommunityMember? me;
            for (final m in members) {
              if (m.uid == uid) me = m;
            }
            final myRole = me?.role;
            final isMember = me != null || c.ownerUid == uid;
            final adminCount = members
                .where(
                  (m) =>
                      m.role == CommunityRole.owner ||
                      m.role == CommunityRole.admin,
                )
                .length;

            return StreamBuilder<List<PublicProfile>>(
              stream: _chatService.watchAllProfiles(),
              builder: (context, pSnap) {
                final pMap = {
                  for (final p in pSnap.data ?? const <PublicProfile>[])
                    p.uid: p,
                };
                String resolveName(String targetUid) {
                  final pName = pMap[targetUid]?.name.trim() ?? '';
                  if (targetUid == uid) {
                    final base = myName.isNotEmpty
                        ? myName
                        : (pName.isNotEmpty ? pName : context.tr('Saya', 'Me'));
                    return '$base (${context.tr('Saya', 'Me')})';
                  }
                  if (pName.isNotEmpty) return pName;
                  return context.tr(
                    'Pengguna tidak tersedia',
                    'User unavailable',
                  );
                }

                final ownerName = resolveName(c.ownerUid);

                return DefaultTabController(
                  length: 5,
                  child: Scaffold(
                    appBar: AppBar(
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 16),
                          ),
                          Text(
                            '${c.memberCount} ${context.tr('Anggota', 'Members')} • $adminCount ${context.tr('Admin', 'Admins')}',
                            style: TextStyle(
                              fontSize: 11,
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        IconButton(
                          tooltip: context.tr(
                            'Bagikan Komunitas',
                            'Share Community',
                          ),
                          onPressed: () => showShareDestinationSheet(
                            context,
                            targetType: 'community',
                            targetId: c.id,
                            title: c.name,
                            subtitle:
                                '${c.category} • ${c.memberCount} ${context.tr('Anggota', 'Members')}',
                          ),
                          icon: const Icon(Icons.share_rounded),
                        ),
                      ],
                      bottom: TabBar(
                        isScrollable: true,
                        labelColor: AppTheme.deepBlue,
                        indicatorColor: AppTheme.deepBlue,
                        tabs: [
                          Tab(text: context.tr('Diskusi', 'Discussion')),
                          Tab(text: context.tr('Anggota', 'Members')),
                          Tab(text: context.tr('Donasi', 'Donations')),
                          Tab(text: context.tr('Pengumuman', 'Announcements')),
                          Tab(text: context.tr('Tentang', 'About')),
                        ],
                      ),
                    ),
                    body: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: context.colors.softBlue.withValues(alpha: 0.45),
                            border: Border(
                              bottom: BorderSide(color: context.colors.border),
                            ),
                          ),
                          child: Row(
                            children: [
                              BantuKitaAvatar(
                                name: c.name,
                                photoBase64: c.avatarBase64.isEmpty
                                    ? null
                                    : c.avatarBase64,
                                fallbackIcon: Icons.groups_rounded,
                                size: 48,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${c.category} • ${c.isPrivate ? context.tr('Privat', 'Private') : context.tr('Publik', 'Public')}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.deepBlue,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${context.tr('Owner', 'Owner')}: $ownerName',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: context.colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isMember && c.chatId.isNotEmpty)
                                IconButton.filledTonal(
                                  tooltip: context.tr(
                                    'Buka Chat Grup',
                                    'Open Chat',
                                  ),
                                  onPressed: () => Navigator.pushNamed(
                                    context,
                                    '/chat-detail',
                                    arguments: ChatRoom(
                                      id: c.chatId,
                                      type: 'community',
                                      members:
                                          members.map((m) => m.uid).toList(),
                                      title: c.name,
                                      description: c.description,
                                      communityId: c.id,
                                    ),
                                  ),
                                  icon: const Icon(Icons.chat_rounded),
                                ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                    // 1. Chat tab
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.forum_outlined,
                              size: 54,
                              color: AppTheme.deepBlue,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              isMember
                                  ? context.tr(
                                      'Buka ruang diskusi grup "${c.name}".',
                                      'Open group chat for "${c.name}".',
                                    )
                                  : context.tr(
                                      'Gabung dulu untuk mengikuti chat grup.',
                                      'Join first to participate in group chat.',
                                    ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            if (isMember && c.chatId.isNotEmpty)
                              ElevatedButton.icon(
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  '/chat-detail',
                                  arguments: ChatRoom(
                                    id: c.chatId,
                                    type: 'community',
                                    members: members.map((m) => m.uid).toList(),
                                    title: c.name,
                                    description: c.description,
                                    communityId: c.id,
                                  ),
                                ),
                                icon: const Icon(Icons.chat_rounded),
                                label: Text(
                                  context.tr('Buka Chat Grup', 'Open Chat'),
                                ),
                              )
                            else if (!isMember)
                              ElevatedButton.icon(
                                onPressed: () async {
                                  try {
                                    final joined = await _service.joinOrRequest(
                                      c,
                                    );
                                    _snack(
                                      joined
                                          ? context.tr(
                                              'Berhasil bergabung!',
                                              'Joined!',
                                            )
                                          : context.tr(
                                              'Permintaan bergabung dikirim.',
                                              'Join request sent.',
                                            ),
                                    );
                                  } catch (e) {
                                    _snack('$e');
                                  }
                                },
                                icon: const Icon(Icons.group_add_rounded),
                                label: Text(
                                  c.requiresApproval || c.isPrivate
                                      ? context.tr(
                                          'Ajukan Bergabung',
                                          'Request to Join',
                                        )
                                      : context.tr('Gabung', 'Join'),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    // 2. Members tab
                    _buildMembersTab(c, members, myRole, pMap, resolveName),
                    // 3. Donations tab (read-only from Firestore campaigns)
                    StreamBuilder(
                      stream: _feedService.watchFeaturedCampaigns(limit: 10),
                      builder: (_, snap) {
                        final list = snap.data ?? const [];
                        if (list.isEmpty) {
                          return Center(
                            child: Text(
                              context.tr(
                                'Belum ada kampanye aktif.',
                                'No active campaigns yet.',
                              ),
                              style: TextStyle(
                                color: context.colors.textSecondary,
                              ),
                            ),
                          );
                        }
                        return ListView(
                          padding: const EdgeInsets.all(16),
                          children: list
                              .map(
                                (camp) => CampaignCard(
                                  campaign: camp,
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    '/donation-detail',
                                    arguments: camp,
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                    // 4. Announcements tab
                    _buildAnnouncementsTab(c, myRole),
                    // 5. About tab
                    _buildAboutTab(c, isMember),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildMembersTab(
    Community c,
    List<CommunityMember> members,
    CommunityRole? myRole,
    Map<String, PublicProfile> pMap,
    String Function(String uid) resolveName,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (myRole?.canManageMembers == true)
          StreamBuilder<List<CommunityJoinRequest>>(
            stream: _service.watchJoinRequests(c.id),
            builder: (_, rSnap) {
              final reqs = rSnap.data ?? const <CommunityJoinRequest>[];
              if (reqs.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('Permintaan Bergabung', 'Join Requests'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  ...reqs.map((r) {
                    final rName = resolveName(r.uid);
                    return Card(
                      child: ListTile(
                        leading: BantuKitaAvatar(
                          name: rName,
                          photoBase64: pMap[r.uid]?.photoBase64,
                          size: 40,
                        ),
                        title: Text(rName),
                        subtitle: r.message.isNotEmpty
                            ? Text(r.message)
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.check_circle_rounded,
                                color: AppTheme.success,
                              ),
                              onPressed: () =>
                                  _service.approveJoinRequest(c, r),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.cancel_rounded,
                                color: Colors.red,
                              ),
                              onPressed: () =>
                                  _service.rejectJoinRequest(c.id, r.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const Divider(height: 24),
                ],
              );
            },
          ),
        ...members.map((m) {
          final p = pMap[m.uid];
          final displayName = resolveName(m.uid);
          final canEdit =
              myRole?.canManageRoles == true && m.role != CommunityRole.owner;
          return Card(
            child: ListTile(
              onTap: () => Navigator.pushNamed(
                context,
                '/social-profile',
                arguments: m.uid,
              ),
              leading: BantuKitaAvatar(
                name: displayName,
                photoBase64: p?.photoBase64,
                size: 40,
              ),
              title: Text(
                displayName,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(m.role.label),
              trailing: canEdit
                  ? PopupMenuButton<String>(
                      onSelected: (val) async {
                        try {
                          if (val == 'admin') {
                            await _service.setMemberRole(
                              community: c,
                              targetUid: m.uid,
                              newRole: CommunityRole.admin,
                            );
                          } else if (val == 'mod') {
                            await _service.setMemberRole(
                              community: c,
                              targetUid: m.uid,
                              newRole: CommunityRole.moderator,
                            );
                          } else if (val == 'member') {
                            await _service.setMemberRole(
                              community: c,
                              targetUid: m.uid,
                              newRole: CommunityRole.member,
                            );
                          } else if (val == 'kick') {
                            await _service.removeMember(
                              community: c,
                              targetUid: m.uid,
                            );
                          }
                        } catch (e) {
                          _snack('$e');
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'admin',
                          child: Text('Jadikan Admin'),
                        ),
                        PopupMenuItem(
                          value: 'mod',
                          child: Text('Jadikan Moderator'),
                        ),
                        PopupMenuItem(
                          value: 'member',
                          child: Text('Jadikan Member'),
                        ),
                        PopupMenuItem(
                          value: 'kick',
                          child: Text(
                            'Keluarkan',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    )
                  : null,
            ),
          );
        }),
      ],
    );
  }

  Widget _buildAnnouncementsTab(Community c, CommunityRole? myRole) {
    return Column(
      children: [
        if (myRole?.canPostAnnouncement == true)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: ElevatedButton.icon(
              onPressed: () => _postAnnouncement(c),
              icon: const Icon(Icons.campaign_outlined),
              label: Text(
                context.tr('Buat Pengumuman', 'Post Announcement'),
              ),
            ),
          ),
        Expanded(
          child: StreamBuilder<List<CommunityAnnouncement>>(
            stream: _service.watchAnnouncements(c.id),
            builder: (_, snap) {
              final list = snap.data ?? const <CommunityAnnouncement>[];
              if (list.isEmpty) {
                return Center(
                  child: Text(
                    context.tr(
                      'Belum ada pengumuman komunitas.',
                      'No community announcements yet.',
                    ),
                    style: TextStyle(color: context.colors.textSecondary),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final a = list[i];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(a.body),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAboutTab(Community c, bool isMember) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.category,
                  style: const TextStyle(
                    color: AppTheme.deepBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  c.description.isNotEmpty
                      ? c.description
                      : context.tr('Belum ada deskripsi.', 'No description.'),
                ),
                if (c.location.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16),
                      const SizedBox(width: 4),
                      Text(c.location),
                    ],
                  ),
                ],
                if (c.rules.isNotEmpty) ...[
                  const Divider(height: 24),
                  Text(
                    context.tr('Aturan Komunitas', 'Community Rules'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(c.rules),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (isMember)
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
            ),
            onPressed: () async {
              final yes = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(
                    context.tr(
                      'Keluar dari Komunitas',
                      'Leave Community',
                    ),
                  ),
                  content: Text(
                    context.tr(
                      'Apakah kamu yakin ingin keluar dari "${c.name}"? Kamu tidak akan lagi menerima pesan dan pembaruan komunitas.',
                      'Are you sure you want to leave "${c.name}"? You will stop receiving group messages and updates.',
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
                      child: Text(context.tr('Keluar', 'Leave')),
                    ),
                  ],
                ),
              );
              if (yes != true || !mounted) return;
              try {
                await _service.leaveCommunity(c);
                if (mounted) Navigator.pop(context);
              } catch (e) {
                _snack('$e');
              }
            },
            icon: const Icon(Icons.exit_to_app_rounded),
            label: Text(context.tr('Keluar dari Komunitas', 'Leave Community')),
          ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () async {
            final ctrl = TextEditingController();
            final ok = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(context.tr('Laporkan Komunitas', 'Report')),
                content: TextField(
                  controller: ctrl,
                  decoration: InputDecoration(
                    hintText: context.tr(
                      'Jelaskan alasan laporan...',
                      'Explain the reason...',
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: Text(context.tr('Batal', 'Cancel')),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: Text(context.tr('Kirim', 'Submit')),
                  ),
                ],
              ),
            );
            if (ok == true && mounted) {
              try {
                await _service.reportCommunity(
                  communityId: c.id,
                  reason: ctrl.text,
                );
                _snack(context.tr('Laporan terkirim.', 'Report submitted.'));
              } catch (e) {
                _snack('$e');
              }
            }
            ctrl.dispose();
          },
          icon: const Icon(Icons.flag_outlined),
          label: Text(context.tr('Laporkan', 'Report')),
        ),
      ],
    );
  }
}
