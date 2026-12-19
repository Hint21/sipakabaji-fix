import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// AppBar hijau tua khas Sipakabaji.
/// Jika [title] kosong, AppBar menampilkan logo Sipakabaji.
class SipakabajiAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SipakabajiAppBar({super.key, this.title});

  final String? title;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title == null
          ? Image.asset(
              'assets/images/logo_sipakabaji.png',
              height: 28,
              alignment: Alignment.centerLeft,
            )
          : Text(
              title!,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(14)),
      ),
    );
  }
}

/// Label kecil berlatar abu-abu terang di atas setiap bagian halaman.
/// Mengikuti gaya chip judul pada referensi desain.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.chip,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
