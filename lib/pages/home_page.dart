import 'package:material_ui/material_ui.dart';

import '../data/dummy_data.dart';
import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/help_card.dart';

/// Halaman Beranda: sambutan, dua tombol utama, dan tiga permintaan terbaru.
class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.requests,
    required this.onOpenDetail,
    required this.onOpenForm,
    required this.onSeeAll,
  });

  final List<HelpRequest> requests;
  final ValueChanged<HelpRequest> onOpenDetail;
  final VoidCallback onOpenForm;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final recent = requests.take(3).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: 28),
      children: [
        // Sambutan
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, $currentUserName',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Mau dibantu apa hari ini?',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textMuted,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Label bagian pertama (mengikuti gaya chip pada referensi desain)
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: SectionLabel('Apa Yang Ingin Kamu Lakukan?'),
          ),
        ),
        const SizedBox(height: 12),

        // Kartu aksi utama dengan dua tombol besar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _MainActionCard(
            onRequestHelp: onOpenForm,
            onSeeRequests: onSeeAll,
          ),
        ),
        const SizedBox(height: 24),

        // Judul daftar permintaan terbaru + tombol lihat semua
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SectionLabel('Permintaan Terbaru'),
                ),
              ),
              TextButton(
                onPressed: onSeeAll,
                child: const Text('Lihat Semua'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),

        // Daftar vertikal selebar layar, maksimal tiga permintaan
        if (recent.isEmpty)
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              'Belum ada permintaan bantuan.',
              style: TextStyle(fontSize: 16, color: AppColors.textMuted),
            ),
          )
        else
          for (final request in recent)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
              child: HelpListCard(
                request: request,
                onTap: () => onOpenDetail(request),
              ),
            ),
      ],
    );
  }
}

/// Kartu besar berwarna hijau tua dengan dua pilihan utama:
/// "SAYA BUTUH BANTUAN" dan "SAYA INGIN MEMBANTU".
class _MainActionCard extends StatelessWidget {
  const _MainActionCard({
    required this.onRequestHelp,
    required this.onSeeRequests,
  });

  final VoidCallback onRequestHelp;
  final VoidCallback onSeeRequests;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Butuh bantuan atau ingin membantu?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pilih salah satu tombol di bawah ini.',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFFD6E4DC),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onRequestHelp,
              icon: const Icon(Icons.front_hand_outlined, size: 26),
              label: const Text('SAYA BUTUH BANTUAN'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                minimumSize: const Size.fromHeight(58),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onSeeRequests,
              icon: const Icon(Icons.volunteer_activism_outlined, size: 26),
              label: const Text('SAYA INGIN MEMBANTU'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.textDark,
                minimumSize: const Size.fromHeight(58),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
