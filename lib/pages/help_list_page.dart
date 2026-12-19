import 'package:material_ui/material_ui.dart';

import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/help_card.dart';

/// Halaman Bantuan: daftar seluruh permintaan bantuan masyarakat.
class HelpListPage extends StatelessWidget {
  const HelpListPage({
    super.key,
    required this.requests,
    required this.onOpenDetail,
  });

  final List<HelpRequest> requests;
  final ValueChanged<HelpRequest> onOpenDetail;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
      itemCount: requests.length + 1,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        // Item pertama adalah judul halaman.
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daftar Permintaan Bantuan',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${requests.length} permintaan dari warga sekitar',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 4),
            ],
          );
        }

        final request = requests[index - 1];
        return HelpListCard(
          request: request,
          onTap: () => onOpenDetail(request),
        );
      },
    );
  }
}
