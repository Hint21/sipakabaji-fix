import 'package:material_ui/material_ui.dart';

/// Warna yang dipakai di seluruh aplikasi Sipakabaji.
/// Hijau tua menjadi warna utama, dengan warna pendukung yang terang.
/// Semua pasangan teks dan latar memiliki kontras minimal 4,5:1.
class AppColors {
  static const Color primary = Color(0xFF174D35);
  static const Color primarySoft = Color(0xFFE6EFE9);
  static const Color sage = Color(0xFFC9D6D0);
  static const Color background = Color(0xFFF6F8F7);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE0E7E2);
  static const Color chip = Color(0xFFE6EAE8);
  static const Color textDark = Color(0xFF17231D);

  /// Teks keterangan: kontras 5,4:1 di atas putih dan 5,0:1 di atas background.
  static const Color textMuted = Color(0xFF5E6E66);

  /// Label menu bawah yang tidak aktif: kontras 6,9:1 di atas warna sage.
  static const Color navInactive = Color(0xFF33443C);
  static const Color accent = Color(0xFFF4B942);

  // Warna badge status bantuan
  static const Color waitingBg = Color(0xFFFDEFC9);
  static const Color waitingText = Color(0xFF7A4F00);
  static const Color progressBg = Color(0xFFDCE9FB);
  static const Color progressText = Color(0xFF1D4E89);
  static const Color doneBg = Color(0xFFD9EFE2);
  static const Color doneText = Color(0xFF14532D);
}

class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
    ).copyWith(primary: AppColors.primary, onPrimary: Colors.white);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shadowColor: Colors.black26,
        toolbarHeight: 64,
        centerTitle: false,
        titleSpacing: 20,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.6),
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        hintStyle: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        helperStyle: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 14,
        ),
        errorStyle: const TextStyle(fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFB3261E)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFB3261E), width: 2),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
        ),
        contentTextStyle: const TextStyle(
          fontSize: 16,
          color: AppColors.textMuted,
          height: 1.45,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
