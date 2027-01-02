import 'package:flutter/material.dart';
import '../../../l10n/app_language.dart';
import '../../../models/orphanage.dart' show rupiah;
import '../../../theme/app_theme.dart';
import '../shared/bryan_widgets.dart';

/// Kartu kaya untuk berbagi Kampanye Donasi / Kebutuhan Panti / Panti Asuhan di chat.
class DonationShareCard extends StatelessWidget {
  final String shareType; // campaign | need | orphanage | report | achievement
  final String targetId;
  final String title;
  final String subtitle;
  final String? imageAsset;
  final String? imageUrl;
  final int? collected;
  final int? target;
  final String? description;
  final String? caption;
  final String? senderName;
  final String? timestamp;
  final String? statusLabel;
  final bool isDemo;
  final VoidCallback? onAction;

  const DonationShareCard({
    super.key,
    required this.shareType,
    required this.targetId,
    required this.title,
    required this.subtitle,
    this.imageAsset,
    this.imageUrl,
    this.collected,
    this.target,
    this.description,
    this.caption,
    this.senderName,
    this.timestamp,
    this.statusLabel,
    this.isDemo = false,
    this.onAction,
  });

  bool get _isCompleted =>
      collected != null && target != null && target! > 0 && collected! >= target!;

  double? get _progress {
    if (collected == null || target == null || target! <= 0) return null;
    return (collected! / target!).clamp(0.0, 1.0);
  }

  String _badgeLabel(BuildContext context) => switch (shareType) {
    'orphanage' => context.tr('Panti Asuhan', 'Orphanage'),
    'need' => context.tr('Kebutuhan Panti', 'Orphanage Need'),
    'achievement' => context.tr('Pencapaian', 'Achievement'),
    'report' => context.tr('Laporan Dana', 'Fund Report'),
    _ => context.tr('Kampanye Donasi', 'Donation Campaign'),
  };

  String _ctaLabel(BuildContext context) => switch (shareType) {
    'orphanage' || 'need' => context.tr('Lihat Detail', 'View Detail'),
    'achievement' => context.tr('Lihat Lencana', 'View Badge'),
    _ => context.tr('Lihat Donasi', 'View Donation'),
  };

  Widget _buildCover(BuildContext context) {
    if (imageAsset != null && imageAsset!.isNotEmpty) {
      return Image.asset(
        imageAsset!,
        height: 120,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallbackCover(),
      );
    }
    if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      return Image.network(
        imageUrl!.trim(),
        height: 120,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallbackCover(),
      );
    }
    return _fallbackCover();
  }

  Widget _fallbackCover() {
    return Container(
      height: 86,
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppTheme.headerGradient),
      alignment: Alignment.center,
      child: Icon(
        shareType == 'orphanage'
            ? Icons.home_work_rounded
            : shareType == 'need'
            ? Icons.inventory_2_rounded
            : shareType == 'achievement'
            ? Icons.emoji_events_rounded
            : Icons.volunteer_activism_rounded,
        size: 38,
        color: Colors.white,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _progress;
    return Container(
      width: 264,
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              _buildCover(context),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isDemo ? '[DEMO] ${_badgeLabel(context)}' : _badgeLabel(context),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (_isCompleted)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.success,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      context.tr('Tercapai', 'Funded'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (caption != null && caption!.trim().isNotEmpty) ...[
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.softBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      caption!.trim(),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: context.colors.textPrimary,
                      ),
                    ),
                  ),
                ],
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: context.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: context.colors.textSecondary,
                  ),
                ),
                if (description != null && description!.trim().isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    description!.trim(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
                if (progress != null) ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: context.colors.softBlue,
                      color: AppTheme.deepBlue,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          rupiah(collected ?? 0),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.deepBlue,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          '${context.tr('dari', 'of')} ${rupiah(target ?? 0)}',
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontSize: 10,
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                if (statusLabel != null && statusLabel!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    statusLabel!,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if ((senderName != null && senderName!.isNotEmpty) ||
                    (timestamp != null && timestamp!.isNotEmpty)) ...[
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (senderName != null && senderName!.isNotEmpty)
                        Flexible(
                          child: Text(
                            senderName!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ),
                      if (timestamp != null && timestamp!.isNotEmpty)
                        Text(
                          timestamp!,
                          style: TextStyle(
                            fontSize: 10,
                            color: context.colors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 32,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onAction ??
                        () {
                          if (isDemo) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.tr(
                                    'Ini adalah preview mode DEMO (tidak membuat transaksi).',
                                    'This is a DEMO preview card (no transaction created).',
                                  ),
                                ),
                              ),
                            );
                            return;
                          }
                          if (targetId.isEmpty) return;
                          openSharedTarget(
                            context,
                            shareType: shareType,
                            targetId: targetId,
                            title: title,
                            subtitle: subtitle,
                          );
                        },
                    child: Text(
                      _ctaLabel(context),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
