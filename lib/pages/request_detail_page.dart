import 'package:material_ui/material_ui.dart';

import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/help_card.dart';

/// Halaman Detail Bantuan: informasi lengkap dan tombol kesediaan membantu.
class RequestDetailPage extends StatefulWidget {
  const RequestDetailPage({
    super.key,
    required this.request,
    required this.onHelp,
    required this.onFinish,
    required this.onOpenActivity,
  });

  final HelpRequest request;
  final VoidCallback onHelp;
  final VoidCallback onFinish;
  final VoidCallback onOpenActivity;

  @override
  State<RequestDetailPage> createState() => _RequestDetailPageState();
}

class _RequestDetailPageState extends State<RequestDetailPage> {
  HelpRequest get request => widget.request;

  Future<void> _offerHelp() async {
    // Status langsung diperbarui, lalu dialog terima kasih ditampilkan.
    widget.onHelp();
    setState(() {});

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.volunteer_activism_rounded,
          color: AppColors.primary,
          size: 36,
        ),
        title: const Text('Terima Kasih!'),
        content: const Text(
          'Kesediaan Anda sudah tercatat. Status permintaan ini sekarang '
          'menjadi "Sedang Dibantu".',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tutup'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
              widget.onOpenActivity();
            },
            child: const Text('Lihat Aktivitas'),
          ),
        ],
      ),
    );
  }

  Future<void> _finishHelp() async {
    final confirmed = await showFinishConfirmDialog(context);
    if (!confirmed) return;
    widget.onFinish();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SipakabajiAppBar(title: 'Detail Bantuan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TypeChip(request.type),
                const SizedBox(width: 8),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: StatusBadge(request.status),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              request.title,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: AppColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Diajukan oleh',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        request.requester,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  request.timeLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Jenis bantuan
            const _DetailLabel('Jenis Bantuan'),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      request.type.icon,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request.type.label,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          request.type.description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Deskripsi
            const _DetailLabel('Deskripsi Kebutuhan'),
            Text(
              request.description,
              style: const TextStyle(
                fontSize: 15.5,
                color: AppColors.textDark,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 20),

            // Lokasi
            const _DetailLabel('Lokasi'),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.place_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      request.location,
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.textDark,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: _buildBottomAction(),
      ),
    );
  }

  Widget _buildBottomAction() {
    // Bantuan sudah selesai.
    if (request.status == HelpStatus.done) {
      return const _InfoBanner(
        icon: Icons.check_circle_rounded,
        text: 'Bantuan sudah selesai. Terima kasih kepada semua yang membantu.',
        background: AppColors.doneBg,
        foreground: AppColors.doneText,
      );
    }

    // Permintaan milik pengguna sendiri.
    if (request.isMine) {
      if (request.status == HelpStatus.waiting) {
        return const _InfoBanner(
          icon: Icons.info_outline_rounded,
          text:
              'Ini permintaan Anda. Kami akan mengabarkan saat ada warga yang bersedia membantu.',
          background: AppColors.primarySoft,
          foreground: AppColors.primary,
        );
      }
      return ElevatedButton.icon(
        onPressed: _finishHelp,
        icon: const Icon(Icons.check_circle_outline_rounded),
        label: const Text('Tandai Selesai'),
      );
    }

    // Permintaan orang lain.
    if (request.status == HelpStatus.waiting) {
      return ElevatedButton.icon(
        onPressed: _offerHelp,
        icon: const Icon(Icons.volunteer_activism_outlined),
        label: const Text('Saya Bersedia Membantu'),
      );
    }
    if (request.helpedByMe) {
      return ElevatedButton.icon(
        onPressed: _finishHelp,
        icon: const Icon(Icons.check_circle_outline_rounded),
        label: const Text('Tandai Selesai'),
      );
    }
    return const _InfoBanner(
      icon: Icons.hourglass_bottom_rounded,
      text: 'Permintaan ini sedang dibantu oleh warga lain.',
      background: AppColors.progressBg,
      foreground: AppColors.progressText,
    );
  }
}

class _DetailLabel extends StatelessWidget {
  const _DetailLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({
    required this.icon,
    required this.text,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String text;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: foreground, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: foreground,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
