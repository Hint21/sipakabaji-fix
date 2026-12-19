import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sipakabaji/main.dart';

void main() {
  Future<void> pumpApp(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    double textScale = 1.0,
  }) async {
    // Ukuran layar ponsel supaya tata letak diuji seperti di perangkat asli.
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const SipakabajiApp());
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('Beranda menampilkan dua tombol utama, tiga permintaan '
      'terbaru, dan navigasi empat menu', (tester) async {
    await pumpApp(tester);

    expect(find.text('Halo, Abdul Rahman'), findsOneWidget);
    expect(find.text('SAYA BUTUH BANTUAN'), findsOneWidget);
    expect(find.text('SAYA INGIN MEMBANTU'), findsOneWidget);
    expect(find.text('Permintaan Terbaru'), findsOneWidget);
    expect(find.text('Lihat Semua'), findsOneWidget);

    // Kedua tombol utama terlihat tanpa perlu menggulir.
    final navTop = tester.getTopLeft(find.text('Beranda')).dy;
    expect(
      tester.getBottomRight(find.text('SAYA INGIN MEMBANTU')).dy,
      lessThan(navTop),
    );

    // Permintaan terbaru tampil vertikal, maksimal tiga kartu.
    final homeScroll = find.byType(Scrollable).first;
    expect(find.text('Kursi roda untuk kontrol ke rumah sakit'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Diantar kontrol ke rumah sakit hari Kamis'),
      200,
      scrollable: homeScroll,
    );
    expect(
      find.text('Diantar kontrol ke rumah sakit hari Kamis'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.text('Sembako untuk keluarga lansia'),
      200,
      scrollable: homeScroll,
    );
    expect(find.text('Sembako untuk keluarga lansia'), findsOneWidget);
    expect(find.text('Bantuan pasang tiang kanopi'), findsNothing);

    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Bantuan'), findsOneWidget);
    expect(find.text('Aktivitas'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);

    await tester.tap(find.text('Bantuan'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Permintaan Bantuan'), findsOneWidget);
    expect(find.text('Kursi roda untuk kontrol ke rumah sakit'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Abdul Rahman'), findsOneWidget);
    expect(find.text('Anggota Sipakabaji'), findsOneWidget);

    await tester.tap(find.text('Aktivitas'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan Saya'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Bantuan yang Saya Berikan'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Bantuan yang Saya Berikan'), findsOneWidget);
  });

  testWidgets('Kesediaan membantu memakai konfirmasi, tidak dihitung dua '
      'kali, dan status Selesai menolak bantuan baru', (tester) async {
    await pumpApp(tester);

    // Permintaan baru (Menunggu Bantuan, belum ada yang membantu).
    await tapVisible(tester, find.text('Kursi roda untuk kontrol ke rumah sakit'));
    expect(find.text('Detail Bantuan'), findsOneWidget);
    expect(find.text('Belum ada yang bersedia membantu.'), findsOneWidget);
    expect(find.text('Saya Bersedia Membantu'), findsOneWidget);

    await tester.tap(find.text('Saya Bersedia Membantu'));
    await tester.pumpAndSettle();
    expect(find.text('Bersedia Membantu?'), findsOneWidget);
    await tester.tap(find.text('Ya, Saya Bersedia'));
    await tester.pumpAndSettle();

    expect(find.text('Sedang Dibantu'), findsOneWidget);
    expect(find.text('1 orang bersedia membantu.'), findsOneWidget);
    expect(find.text('Anda termasuk di dalamnya.'), findsOneWidget);
    expect(find.text('Anda sudah bersedia membantu permintaan ini.'), findsOneWidget);
    expect(find.text('Saya Bersedia Membantu'), findsNothing);
    expect(find.text('Saya Juga Ingin Membantu'), findsNothing);

    // Tandai selesai dengan konfirmasi.
    await tester.tap(find.text('Tandai Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Tandai Selesai?'), findsOneWidget);
    await tester.tap(find.text('Ya, Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Selesai'), findsOneWidget);
    expect(find.textContaining('Bantuan sudah selesai'), findsOneWidget);
    expect(find.text('Saya Bersedia Membantu'), findsNothing);
    expect(find.text('Saya Juga Ingin Membantu'), findsNothing);

    // Kembali, lalu buka permintaan lain yang sudah Sedang Dibantu 2 orang.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bantuan'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Teman mengantar belanja ke pasar'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapVisible(tester, find.text('Teman mengantar belanja ke pasar'));
    expect(find.text('2 orang bersedia membantu.'), findsOneWidget);
    expect(find.text('Saya Juga Ingin Membantu'), findsOneWidget);

    await tester.tap(find.text('Saya Juga Ingin Membantu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya, Saya Bersedia'));
    await tester.pumpAndSettle();
    expect(find.text('3 orang bersedia membantu.'), findsOneWidget);
    expect(find.text('Saya Juga Ingin Membantu'), findsNothing);

    // Buka ulang: pengguna yang sama tidak dihitung lagi.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Teman mengantar belanja ke pasar'));
    expect(find.text('3 orang bersedia membantu.'), findsOneWidget);
    expect(find.text('Saya Juga Ingin Membantu'), findsNothing);
    expect(find.text('Saya Bersedia Membantu'), findsNothing);

    // Permintaan yang sudah Selesai hanya menampilkan informasi.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Bantu pindahkan lemari tua'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapVisible(tester, find.text('Bantu pindahkan lemari tua'));
    expect(find.textContaining('Bantuan sudah selesai'), findsOneWidget);
    expect(find.text('Saya Bersedia Membantu'), findsNothing);
    expect(find.text('Saya Juga Ingin Membantu'), findsNothing);
  });

  testWidgets('Formulir hanya mewajibkan nama dan lokasi, deskripsi kosong '
      'ditampilkan di detail, dan permintaan baru masuk daftar', (
    tester,
  ) async {
    await pumpApp(tester);

    await tapVisible(tester, find.text('SAYA BUTUH BANTUAN'));
    expect(find.text('Ajukan Bantuan'), findsOneWidget);

    // Kirim tanpa mengisi: hanya nama dan lokasi yang wajib.
    await tapVisible(tester, find.text('Kirim Permintaan'));
    expect(find.text('Nama kebutuhan wajib diisi.'), findsOneWidget);
    expect(find.text('Lokasi wajib diisi.'), findsOneWidget);
    expect(find.textContaining('Deskripsi'), findsWidgets);
    expect(find.text('Deskripsi wajib diisi.'), findsNothing);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Butuh tongkat jalan',
    );
    await tester.tap(find.text('Jasa'));
    await tester.pump();
    // Deskripsi sengaja dikosongkan.
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'Jl. Tamalanrea Indah, Makassar',
    );

    await tapVisible(tester, find.text('Kirim Permintaan'));
    expect(find.text('Permintaan Terkirim'), findsOneWidget);

    await tester.tap(find.text('Lihat Aktivitas'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan Saya'), findsOneWidget);
    expect(find.text('Butuh tongkat jalan'), findsOneWidget);
    expect(find.text('Menunggu Bantuan'), findsWidgets);

    // Permintaan baru juga menjadi kartu terbaru di Beranda.
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Butuh tongkat jalan'));
    expect(find.text('Jasa'), findsWidgets);
    expect(
      find.text('Belum ada deskripsi tambahan dari pemohon.'),
      findsOneWidget,
    );
    expect(find.textContaining('Ini permintaan Anda'), findsOneWidget);
  });

  testWidgets('Layar kecil 360x800 dengan teks diperbesar tidak overflow', (
    tester,
  ) async {
    await pumpApp(tester, size: const Size(360, 800), textScale: 1.3);
    expect(tester.takeException(), isNull);

    await tapVisible(tester, find.text('SAYA INGIN MEMBANTU'));
    expect(tester.takeException(), isNull);
    await tapVisible(tester, find.text('Kursi roda untuk kontrol ke rumah sakit'));
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Saya Bersedia Membantu'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Ya, Saya Bersedia'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Aktivitas'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('SAYA BUTUH BANTUAN'));
    expect(tester.takeException(), isNull);
    await tapVisible(tester, find.text('Kirim Permintaan'));
    expect(tester.takeException(), isNull);
  });
}
