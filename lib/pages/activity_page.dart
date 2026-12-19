import 'package:material_ui/material_ui.dart';

import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/help_card.dart';

/// Halaman Aktivitas: permintaan yang dibuat pengguna dan bantuan yang diberikan.
class ActivityPage extends StatelessWidget {
  const ActivityPage({
    super.key,
    required this.requests,
    required this.onOpenDetail,
    required this.onFinish,
  });

  final List<HelpRequest> requests;
  final ValueChanged<HelpRequest> onOpenDetail;
  final ValueChanged<HelpRequest> onFinish;

  @override
  Widget build(BuildContext context) {
    final mine = requests.where((request) => request.isMine).toList();
    final helped = requests.where((request) => request.helpedByMe).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
      children: [
        const Text(
          'Aktivitas',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Pantau permintaan dan bantuan yang Anda berikan.',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textMuted,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 18),

        // Permintaan milik pengguna
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Flexible(child: SectionLabel('Permintaan Saya')),
            const SizedBox(width: 8),
            _CountPill(count: mine.length),
          ],
        ),
        const SizedBox(height: 10),
        if (mine.isEmpty)
          const _EmptyCard(
            text:
                'Belum ada permintaan. Tekan "SAYA BUTUH BANTUAN" di Beranda untuk membuat permintaan.',
          )
        else
          for (final request in mine)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ActivityCard(
                request: request,
                roleLabel: 'Anda meminta bantuan ini',
                onTap: () => onOpenDetail(request),
                onFinish: request.status == HelpStatus.inProgress
                    ? () => onFinish(request)
                    : null,
              ),
            ),
        const SizedBox(height: 12),

        // Bantuan yang diberikan pengguna
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Flexible(
              child: SectionLabel('Bantuan yang Saya Berikan'),
            ),
            const SizedBox(width: 8),
            _CountPill(count: helped.length),
          ],
        ),
        const SizedBox(height: 10),
        if (helped.isEmpty)
          const _EmptyCard(
            text:
                'Belum ada bantuan yang Anda berikan. Buka menu Bantuan dan pilih "Saya Bersedia Membantu".',
          )
        else
          for (final request in helped)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ActivityCard(
                request: request,
                roleLabel: 'Anda membantu permintaan ini',
                onTap: () => onOpenDetail(request),
                onFinish: request.status == HelpStatus.inProgress
                    ? () => onFinish(request)
                    : null,
              ),
            ),
      ],
    );
  }
}

class _CountPill extends StatelessWidget {
  const _CountPill({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: AppColors.primary,
          height: 1.2,
        ),
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: AppColors.textMuted,
          height: 1.45,
        ),
      ),
    );
  }
}
