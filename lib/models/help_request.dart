import 'package:material_ui/material_ui.dart';

/// Jenis bantuan yang bisa diminta atau diberikan.
enum HelpType { barang, jasa }

extension HelpTypeInfo on HelpType {
  String get label => this == HelpType.barang ? 'Barang' : 'Jasa';

  IconData get icon => this == HelpType.barang
      ? Icons.inventory_2_outlined
      : Icons.handyman_outlined;

  String get description => this == HelpType.barang
      ? 'Bantuan berupa barang atau kebutuhan pokok'
      : 'Bantuan berupa tenaga atau jasa';
}

/// Status perkembangan sebuah permintaan bantuan.
enum HelpStatus { waiting, inProgress, done }

extension HelpStatusInfo on HelpStatus {
  String get label => switch (this) {
    HelpStatus.waiting => 'Menunggu Bantuan',
    HelpStatus.inProgress => 'Sedang Dibantu',
    HelpStatus.done => 'Selesai',
  };
}

/// Data satu permintaan bantuan.
class HelpRequest {
  HelpRequest({
    required this.id,
    required this.title,
    required this.type,
    required this.description,
    required this.location,
    required this.requester,
    required this.timeLabel,
    this.status = HelpStatus.waiting,
    this.isMine = false,
    this.helpedByMe = false,
    this.helperCount = 0,
  });

  final int id;
  final String title;
  final HelpType type;
  final String description;
  final String location;
  final String requester;
  final String timeLabel;

  /// Status, jumlah relawan, dan status bantuan pengguna diubah saat interaksi.
  HelpStatus status;

  /// True jika pengguna aplikasi sudah bersedia membantu permintaan ini.
  bool helpedByMe;

  /// Jumlah orang yang bersedia membantu (termasuk pengguna ini).
  int helperCount;

  /// True jika permintaan ini dibuat oleh pengguna aplikasi.
  final bool isMine;

  /// Kalimat jumlah orang yang bersedia membantu untuk halaman detail.
  String get helperLabel => helperCount == 0
      ? 'Belum ada yang bersedia membantu.'
      : '$helperCount orang bersedia membantu.';
}
