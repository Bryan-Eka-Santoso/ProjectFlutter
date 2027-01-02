import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/chat_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/user_avatar.dart';
import '../friends/friends_service.dart';
import '../shared/bryan_widgets.dart';
import 'social_profile_models.dart';
import 'social_profile_service.dart';

/// Profil sosial tambahan milik Bryan (`user_social_profiles/{uid}`).
///
/// Tidak menggantikan Edit Account / User Profile milik Vincent.
class UserSocialProfileScreen extends StatefulWidget {
  final String targetUid;

  const UserSocialProfileScreen({super.key, required this.targetUid});

  @override
  State<UserSocialProfileScreen> createState() =>
      _UserSocialProfileScreenState();
}

class _UserSocialProfileScreenState extends State<UserSocialProfileScreen> {
  final _socialService = SocialProfileService();
  final _chatService = ChatService();
  final _friendsService = FriendsService();

  Future<void> _editMyProfile(SocialProfile current) async {
    final userCtrl = TextEditingController(text: current.username);
    final bioCtrl = TextEditingController(text: current.bio);
    var isPublic = current.isPublic;
    var whoCanFriend = current.whoCanFriend;
    var whoCanMessage = current.whoCanMessage;
    var shareActivity = current.shareActivity;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dCtx, setDState) => AlertDialog(
          title: Text(context.tr('Atur Profil Sosial', 'Edit Social Profile')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: userCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    prefixText: '@',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bioCtrl,
                  maxLines: 3,
                  maxLength: 200,
                  decoration: const InputDecoration(labelText: 'Bio'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.tr('Profil Publik', 'Public Profile')),
                  value: isPublic,
                  onChanged: (v) => setDState(() => isPublic = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    context.tr(
                      'Bagikan Aktivitas ke Teman',
                      'Share Activity to Friends',
                    ),
                  ),
                  value: shareActivity,
                  onChanged: (v) => setDState(() => shareActivity = v),
                ),
                DropdownButtonFormField<String>(
                  initialValue: whoCanFriend,
                  decoration: InputDecoration(
                    labelText: context.tr(
                      'Siapa boleh mengajak berteman',
                      'Who can send friend requests',
                    ),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'everyone',
                      child: Text(context.tr('Semua orang', 'Everyone')),
                    ),
                    DropdownMenuItem(
                      value: 'nobody',
                      child: Text(context.tr('Tidak ada', 'Nobody')),
                    ),
                  ],
                  onChanged: (v) =>
                      setDState(() => whoCanFriend = v ?? 'everyone'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: whoCanMessage,
                  decoration: InputDecoration(
                    labelText: context.tr(
                      'Siapa boleh mengirim pesan',
                      'Who can message me',
                    ),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'everyone',
                      child: Text(context.tr('Semua orang', 'Everyone')),
                    ),
                    DropdownMenuItem(
                      value: 'friends',
                      child: Text(context.tr('Hanya teman', 'Friends only')),
                    ),
                  ],
                  onChanged: (v) =>
                      setDState(() => whoCanMessage = v ?? 'everyone'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dCtx, false),
              child: Text(context.tr('Batal', 'Cancel')),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
              onPressed: () => Navigator.pop(dCtx, true),
              child: Text(context.tr('Simpan', 'Save')),
            ),
          ],
        ),
      ),
    );

    if (saved == true && mounted) {
      try {
        await _socialService.saveMyProfile(
          current.copyWith(
            username: userCtrl.text.trim().replaceAll('@', ''),
            bio: bioCtrl.text.trim(),
            isPublic: isPublic,
            whoCanFriend: whoCanFriend,
            whoCanMessage: whoCanMessage,
            shareActivity: shareActivity,
          ),
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.tr('Profil sosial disimpan.', 'Social profile saved.'),
              ),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('$e')));
        }
      }
    }
    userCtrl.dispose();
    bioCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isMe = auth.uid == widget.targetUid;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Profil Sosial', 'Social Profile')),
      ),
      body: FutureBuilder<PublicProfile?>(
        future: _chatService.getProfile(widget.targetUid),
        builder: (context, pubSnap) {
          final pub =
              pubSnap.data ??
              PublicProfile(
                uid: widget.targetUid,
                name: isMe
                    ? (auth.user?.name ?? 'Kamu')
                    : context.tr('Pengguna Bantu Kita', 'Bantu Kita User'),
                photoBase64: isMe ? auth.user?.photoBase64 : null,
                role: isMe ? (auth.user?.role.name ?? 'donor') : 'donor',
              );

          return StreamBuilder<SocialProfile>(
            stream: _socialService.watchProfile(widget.targetUid),
            builder: (context, socSnap) {
              final rulesBlocked =
                  socSnap.hasError && isPermissionDenied(socSnap.error!);
              final soc =
                  socSnap.data ?? SocialProfile(uid: widget.targetUid);

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (rulesBlocked)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: RulesPendingBanner(
                        collectionLabel: 'user_social_profiles',
                      ),
                    ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          UserAvatar(photoBase64: pub.photoBase64, radius: 40),
                          const SizedBox(height: 12),
                          Text(
                            pub.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (soc.username.isNotEmpty)
                            Text(
                              '@${soc.username}',
                              style: const TextStyle(
                                color: AppTheme.deepBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          const SizedBox(height: 6),
                          Chip(
                            label: Text(
                              pub.isOrphanage
                                  ? context.tr('Panti Asuhan', 'Orphanage')
                                  : context.tr(
                                      'Donatur / Relawan',
                                      'Donor / Volunteer',
                                    ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            soc.bio.isNotEmpty
                                ? soc.bio
                                : context.tr(
                                    'Belum ada bio sosial.',
                                    'No social bio yet.',
                                  ),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: context.colors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 18),
                          if (isMe)
                            ElevatedButton.icon(
                              onPressed: () => _editMyProfile(soc),
                              icon: const Icon(Icons.edit_outlined),
                              label: Text(
                                context.tr(
                                  'Edit Bio & Privasi Sosial',
                                  'Edit Bio & Social Privacy',
                                ),
                              ),
                            )
                          else
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      try {
                                        final room = await _chatService
                                            .getOrCreateDirectChat(
                                              otherUid: pub.uid,
                                              otherName: pub.name,
                                            );
                                        if (context.mounted) {
                                          await Navigator.pushNamed(
                                            context,
                                            '/chat-detail',
                                            arguments: room,
                                          );
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(content: Text('$e')),
                                              );
                                        }
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.chat_bubble_outline_rounded,
                                    ),
                                    label: Text(context.tr('Pesan', 'Message')),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () async {
                                      try {
                                        await _friendsService.sendFriendRequest(
                                          targetUid: pub.uid,
                                          myName:
                                              auth.user?.name ?? 'Pengguna',
                                        );
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    context.tr(
                                                      'Permintaan terkirim!',
                                                      'Request sent!',
                                                    ),
                                                  ),
                                                ),
                                              );
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(content: Text('$e')),
                                              );
                                        }
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.person_add_alt_1_rounded,
                                    ),
                                    label: Text(context.tr('Tambah', 'Add')),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
