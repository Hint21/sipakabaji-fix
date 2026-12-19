import 'package:material_ui/material_ui.dart';

import '../data/dummy_data.dart';
import '../models/help_request.dart';
import '../theme/app_theme.dart';

/// Halaman Profil: informasi pengguna contoh dan ringkasan aktivitas.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.requests});

  final List<HelpRequest> requests;

  @override
  Widget build(BuildContext context) {
    final mineCount = requests.where((request) => request.isMine).length;
    final helpedCount = requests.where((request) => request.helpedByMe).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      children: [
        // Avatar inisial
        Center(
          child: Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primarySoft, width: 6),
            ),
            alignment: Alignment.center,
            child: const Text(
              'AR',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Center(
          child: Text(
            currentUserName,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
        ),
        const SizedBox(height: 4),
        const Center(
          child: Text(
            '61 tahun • Tamalanrea, Makassar',
            style: TextStyle(fontSize: 14, color: AppColors.textMuted),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Anggota Sipakabaji',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),

        // Ringkasan aktivitas
        Row(
          children: [
            Expanded(
              child: _StatCard(
                value: '$mineCount',
                label: 'Permintaan Saya',
                icon: Icons.campaign_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                value: '$helpedCount',
                label: 'Bantuan Diberikan',
                icon: Icons.volunteer_activism_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Informasi sederhana pengguna
        Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const _ProfileRow(
                  icon: Icons.phone_outlined,
                  label: 'Nomor HP',
                  value: '0812-3456-7890',
                ),
                Divider(height: 24, color: AppColors.border),
                const _ProfileRow(
                  icon: Icons.home_outlined,
                  label: 'Alamat',
                  value: 'Jl. Tamalanrea Indah, Makassar',
                ),
                Divider(height: 24, color: AppColors.border),
                const _ProfileRow(
                  icon: Icons.calendar_month_outlined,
                  label: 'Bergabung',
                  value: 'Maret 2025',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded, color: AppColors.primary),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Di Sipakabaji, siapa saja bisa memberi dan menerima bantuan. '
                  'Tidak perlu daftar khusus untuk membantu.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.primary,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
