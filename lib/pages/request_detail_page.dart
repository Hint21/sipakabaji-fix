import 'package:material_ui/material_ui.dart';

import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/help_card.dart';

/// Halaman Detail Bantuan: informasi lengkap, jumlah orang yang bersedia
/// membantu, dan tombol tindakan utama.
class RequestDetailPage extends StatefulWidget {
  const RequestDetailPage({
    super.key,
    required this.request,
    required this.onHelp,
    required this.onFinish,
  });

  final HelpRequest request;
  final VoidCallback onHelp;
  final VoidCallback onFinish;

  @override
  State<RequestDetailPage> createState() => _RequestDetailPageState();
}

class _RequestDetailPageState extends State<RequestDetailPage> {
  HelpRequest get request => widget.request;

  /// Konfirmasi dulu, baru mencatat kesediaan membantu.
  Future<void> _askToHelp() async {
    if (request.status == HelpStatus.done ||
        request.helpedByMe ||
        request.isMine) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.volunteer_activism_rounded,
          color: AppColors.primary,
          size: 40,
        ),
        title: const Text('Bersedia Membantu?'),
        content: Text(
          'Anda akan tercatat sebagai orang yang bersedia membantu '
          '"${request.title}".',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Ya, Saya Bersedia'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    widget.onHelp();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Terima kasih! Anda tercatat bersedia membantu.',
          style: TextStyle(fontSize: 15),
        ),
      ),
    );
  }

  Future<void> _finishHelp() async {
    final confirmed = await showFinishConfirmDialog(context);
    if (!confirmed || !mounted) return;
    widget.onFinish();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final hasDescription = request.description.trim().isNotEmpty;

    return Scaffold(
      appBar: const SipakabajiAppBar(title: 'Detail Bantuan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: AppColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.primary,
                    size: 26,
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
                          fontSize: 14,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        request.requester,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  request.timeLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Jumlah orang yang bersedia membantu
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.groups_outlined,
                    color: AppColors.primary,
                    size: 30,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request.helperLabel,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            height: 1.3,
                          ),
                        ),
                        if (request.helpedByMe) ...[
                          const SizedBox(height: 2),
                          const Text(
                            'Anda termasuk di dalamnya.',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primary,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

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
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      request.type.icon,
                      color: AppColors.primary,
                      size: 26,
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
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          request.type.description,
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: AppColors.textMuted,
                            height: 1.35,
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
              hasDescription
                  ? request.description
                  : 'Belum ada deskripsi tambahan dari pemohon.',
              style: TextStyle(
                fontSize: 17,
                color: hasDescription ? AppColors.textDark : AppColors.textMuted,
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
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.place_outlined,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      request.location,
                      style: const TextStyle(
                        fontSize: 16.5,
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
    // Bantuan sudah selesai: tidak menerima kesediaan baru.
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
        icon: const Icon(Icons.check_circle_outline_rounded, size: 24),
        label: const Text('Tandai Selesai'),
      );
    }

    // Pengguna sudah tercatat bersedia membantu: tidak bisa dihitung ulang.
    if (request.helpedByMe) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _InfoBanner(
            icon: Icons.check_circle_rounded,
            text: 'Anda sudah bersedia membantu permintaan ini.',
            background: AppColors.doneBg,
            foreground: AppColors.doneText,
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _finishHelp,
              icon: const Icon(Icons.task_alt_rounded, size: 24),
              label: const Text('Tandai Selesai'),
            ),
          ),
        ],
      );
    }

    // Pengguna belum membantu: tombol sesuai status permintaan.
    final label = request.status == HelpStatus.waiting
        ? 'Saya Bersedia Membantu'
        : 'Saya Juga Ingin Membantu';
    return ElevatedButton.icon(
      onPressed: _askToHelp,
      icon: const Icon(Icons.volunteer_activism_outlined, size: 24),
      label: Text(label),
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
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textMuted,
          height: 1.3,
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
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: foreground, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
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
