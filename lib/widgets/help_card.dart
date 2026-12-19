import 'package:material_ui/material_ui.dart';

import '../models/help_request.dart';
import '../theme/app_theme.dart';

/// Badge kecil untuk menampilkan status bantuan (teks minimal 14 px).
class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key});

  final HelpStatus status;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color foreground) = switch (status) {
      HelpStatus.waiting => (AppColors.waitingBg, AppColors.waitingText),
      HelpStatus.inProgress => (AppColors.progressBg, AppColors.progressText),
      HelpStatus.done => (AppColors.doneBg, AppColors.doneText),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: foreground,
          height: 1.2,
        ),
      ),
    );
  }
}

/// Chip jenis bantuan: Barang atau Jasa.
class TypeChip extends StatelessWidget {
  const TypeChip(this.type, {super.key});

  final HelpType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(type.icon, size: 17, color: AppColors.primary),
          const SizedBox(width: 5),
          Text(
            type.label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Baris chip jenis bantuan di kiri dan badge status di kanan.
/// Badge tetap rapi (membungkus ke baris baru) saat teks diperbesar.
class _TypeAndStatusRow extends StatelessWidget {
  const _TypeAndStatusRow({required this.type, required this.status});

  final HelpType type;
  final HelpStatus status;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TypeChip(type),
        const SizedBox(width: 8),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: StatusBadge(status),
          ),
        ),
      ],
    );
  }
}

/// Kartu permintaan bantuan selebar layar untuk Beranda dan halaman Bantuan.
class HelpListCard extends StatelessWidget {
  const HelpListCard({super.key, required this.request, required this.onTap});

  final HelpRequest request;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TypeAndStatusRow(type: request.type, status: request.status),
              const SizedBox(height: 12),
              Text(
                request.title,
                style: const TextStyle(
                  fontSize: 17.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.place_outlined,
                      size: 20,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      request.location,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textMuted,
                        height: 1.35,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: 24,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu aktivitas: permintaan milik pengguna atau bantuan yang diberikan.
class ActivityCard extends StatelessWidget {
  const ActivityCard({
    super.key,
    required this.request,
    required this.roleLabel,
    required this.onTap,
    this.onFinish,
  });

  final HelpRequest request;
  final String roleLabel;
  final VoidCallback onTap;

  /// Jika diisi, tombol "Tandai Selesai" akan muncul (status Sedang Dibantu).
  final VoidCallback? onFinish;

  Future<void> _handleFinish(BuildContext context) async {
    final confirmed = await showFinishConfirmDialog(context);
    if (confirmed) {
      onFinish?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TypeAndStatusRow(type: request.type, status: request.status),
              const SizedBox(height: 12),
              Text(
                request.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.place_outlined,
                      size: 18,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      request.location,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textMuted,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.person_outline_rounded,
                      size: 18,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      roleLabel,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
              if (onFinish != null) ...[
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _handleFinish(context),
                    icon: const Icon(Icons.check_circle_outline_rounded, size: 22),
                    label: const Text('Tandai Selesai'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Dialog konfirmasi sebelum status bantuan diubah menjadi Selesai.
Future<bool> showFinishConfirmDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: const Icon(
        Icons.check_circle_outline_rounded,
        color: AppColors.primary,
        size: 40,
      ),
      title: const Text('Tandai Selesai?'),
      content: const Text(
        'Bantuan ini akan ditandai selesai dan statusnya berubah menjadi "Selesai".',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Ya, Selesai'),
        ),
      ],
    ),
  );
  return result ?? false;
}
