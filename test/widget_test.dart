import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sipakabaji/main.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    // Ukuran layar ponsel supaya tata letak diuji seperti di perangkat asli.
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const SipakabajiApp());
    await tester.pumpAndSettle();
  }

  testWidgets('Beranda, Bantuan, dan Profil tampil dengan benar', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('Halo, Abdul Rahman'), findsOneWidget);
    expect(find.text('Minta Bantuan'), findsOneWidget);
    expect(find.text('Lihat Permintaan Bantuan'), findsOneWidget);
    expect(find.text('Permintaan Terbaru'), findsOneWidget);

    await tester.tap(find.text('Bantuan'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Permintaan Bantuan'), findsOneWidget);
    expect(find.text('Kursi roda untuk kontrol ke rumah sakit'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Abdul Rahman'), findsOneWidget);
    expect(find.text('Anggota Sipakabaji'), findsOneWidget);
  });

  testWidgets('Menyatakan kesediaan membantu lalu menandai selesai', (
    tester,
  ) async {
    await pumpApp(tester);

    final firstRequest = find.text('Kursi roda untuk kontrol ke rumah sakit');
    await tester.ensureVisible(firstRequest);
    await tester.pumpAndSettle();
    await tester.tap(firstRequest);
    await tester.pumpAndSettle();
    expect(find.text('Detail Bantuan'), findsOneWidget);
    expect(find.text('Saya Bersedia Membantu'), findsOneWidget);

    await tester.tap(find.text('Saya Bersedia Membantu'));
    await tester.pumpAndSettle();
    expect(find.text('Terima Kasih!'), findsOneWidget);

    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();
    expect(find.text('Sedang Dibantu'), findsOneWidget);

    await tester.tap(find.text('Tandai Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Tandai Selesai?'), findsOneWidget);

    await tester.tap(find.text('Ya, Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Selesai'), findsOneWidget);
    expect(find.textContaining('Bantuan sudah selesai'), findsOneWidget);
  });

  testWidgets('Formulir tervalidasi dan permintaan baru masuk Aktivitas', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('Minta Bantuan'));
    await tester.pumpAndSettle();
    expect(find.text('Ajukan Bantuan'), findsOneWidget);

    // Kirim tanpa mengisi: validasi harus muncul.
    await tester.ensureVisible(find.text('Kirim Permintaan'));
    await tester.tap(find.text('Kirim Permintaan'));
    await tester.pumpAndSettle();
    expect(find.text('Nama kebutuhan wajib diisi.'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Butuh tongkat jalan',
    );
    await tester.tap(find.text('Jasa'));
    await tester.pump();
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Tongkat untuk membantu berjalan ke pasar setiap pagi.',
    );
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'Jl. Tamalanrea Indah, Makassar',
    );

    await tester.ensureVisible(find.text('Kirim Permintaan'));
    await tester.tap(find.text('Kirim Permintaan'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan Terkirim'), findsOneWidget);

    await tester.tap(find.text('Lihat Aktivitas'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan Saya'), findsOneWidget);
    expect(find.text('Butuh tongkat jalan'), findsOneWidget);
    expect(find.text('Menunggu Bantuan'), findsWidgets);
  });
}
