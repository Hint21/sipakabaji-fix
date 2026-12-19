import 'package:material_ui/material_ui.dart';

import '../data/dummy_data.dart';
import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/help_card.dart';

/// Halaman Beranda: sambutan, tombol utama, dan permintaan terbaru.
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
    final recent = requests.take(5).toList();
    final more = requests.skip(5).take(2).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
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
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Mau dibantu apa hari ini?',
                style: TextStyle(fontSize: 15, color: AppColors.textMuted),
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
        const SizedBox(height: 10),

        // Kartu aksi utama
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _MainActionCard(
            onRequestHelp: onOpenForm,
            onSeeRequests: onSeeAll,
          ),
        ),
        const SizedBox(height: 22),

        // Permintaan terbaru (daftar mendatar)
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
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('Lihat Semua'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 170,
          child: recent.isEmpty
              ? const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Text(
                      'Belum ada permintaan bantuan.',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  ),
                )
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: recent.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final request = recent[index];
                    return RecentHelpCard(
                      request: request,
                      onTap: () => onOpenDetail(request),
                    );
                  },
                ),
        ),

        // Beberapa permintaan lain dalam bentuk baris lebar
        if (more.isNotEmpty) ...[
          const SizedBox(height: 16),
          for (final request in more)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: HelpListCard(
                request: request,
                onTap: () => onOpenDetail(request),
              ),
            ),
        ],
      ],
    );
  }
}

/// Kartu besar berwarna hijau tua sebagai aksi utama di Beranda.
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
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0x26FFFFFF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_rounded,
              color: AppColors.accent,
              size: 24,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Butuh bantuan atau ingin membantu?',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Sampaikan kebutuhan Anda, nanti warga sekitar yang akan membantu.',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFFD6E4DC),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onRequestHelp,
              icon: const Icon(Icons.campaign_outlined),
              label: const Text('Minta Bantuan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onSeeRequests,
              icon: const Icon(Icons.list_alt_rounded),
              label: const Text('Lihat Permintaan Bantuan'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Color(0xB3FFFFFF), width: 1.4),
                minimumSize: const Size.fromHeight(52),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
