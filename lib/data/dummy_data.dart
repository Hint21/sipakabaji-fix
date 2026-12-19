import '../models/help_request.dart';

/// Nama pengguna contoh yang sedang memakai aplikasi.
const String currentUserName = 'Abdul Rahman';

/// Data dummy permintaan bantuan masyarakat.
/// Setiap kali aplikasi dibuka, data ini dibuat ulang.
List<HelpRequest> buildDummyRequests() {
  return [
    HelpRequest(
      id: 1,
      title: 'Kursi roda untuk kontrol ke rumah sakit',
      type: HelpType.barang,
      description:
          'Ibu saya berusia 67 tahun dan perlu kontrol ke rumah sakit minggu depan. '
          'Kami belum memiliki kursi roda. Apakah ada warga yang bersedia meminjamkan '
          'kursi roda untuk satu hari?',
      location: 'Jl. Tamalanrea Raya, Makassar',
      requester: 'Ibu Fatimah (67 tahun)',
      timeLabel: '2 jam lalu',
    ),
    HelpRequest(
      id: 2,
      title: 'Diantar kontrol ke rumah sakit hari Kamis',
      type: HelpType.jasa,
      description:
          'Saya sudah lanjut usia dan tidak bisa mengendarai kendaraan sendiri. '
          'Saya butuh ditemani untuk kontrol ke rumah sakit pada hari Kamis pagi. '
          'Jarak rumah ke rumah sakit sekitar 4 km.',
      location: 'BTP Blok AF, Makassar',
      requester: 'Pak Hasan (70 tahun)',
      timeLabel: '4 jam lalu',
    ),
    HelpRequest(
      id: 3,
      title: 'Sembako untuk keluarga lansia',
      type: HelpType.barang,
      description:
          'Kami membutuhkan beras, minyak goreng, dan telur untuk kebutuhan makan '
          'selama seminggu. Saat ini saya tinggal berdua dengan suami yang sedang sakit.',
      location: 'Jl. Antang Raya, Makassar',
      requester: 'Ibu Rosmini (63 tahun)',
      timeLabel: '6 jam lalu',
    ),
    HelpRequest(
      id: 4,
      title: 'Bantuan pasang tiang kanopi',
      type: HelpType.jasa,
      description:
          'Kanopi teras rumah sudah mulai turun karena tiangnya lapuk. '
          'Saya butuh bantuan tenaga untuk mendirikan dua tiang baru. '
          'Bahan sudah tersedia di rumah.',
      location: 'Jl. Daeng Tata, Makassar',
      requester: 'Pak Yusuf (58 tahun)',
      timeLabel: '1 hari lalu',
    ),
    HelpRequest(
      id: 5,
      title: 'Obat rutin diabetes dan tensi',
      type: HelpType.barang,
      description:
          'Saya membutuhkan bantuan untuk membeli obat rutin diabetes dan tekanan darah '
          'untuk pemakaian satu bulan. Resep dokter sudah ada.',
      location: 'Jl. Landak Baru, Panakkukang',
      requester: 'Ibu Nurlaela (61 tahun)',
      timeLabel: '1 hari lalu',
    ),
    HelpRequest(
      id: 6,
      title: 'Teman mengantar belanja ke pasar',
      type: HelpType.jasa,
      description:
          'Saya ingin berbelanja kebutuhan dapur di pasar pagi, tetapi sulit berjalan jauh. '
          'Saya butuh ditemani dan dibantu membawa barang belanjaan.',
      location: 'Jl. Mariso, Makassar',
      requester: 'Ibu Salma (66 tahun)',
      timeLabel: '2 hari lalu',
      status: HelpStatus.inProgress,
      helperCount: 2,
    ),
    HelpRequest(
      id: 7,
      title: 'Perbaiki atap rumah yang bocor',
      type: HelpType.jasa,
      description:
          'Atap seng di bagian dapur bocor saat hujan. Saya butuh bantuan untuk menambal '
          'dan mengganti beberapa lembar seng yang sudah rusak.',
      location: 'Jl. Rappocini Raya, Makassar',
      requester: 'Pak Sangkala (69 tahun)',
      timeLabel: '3 hari lalu',
      status: HelpStatus.inProgress,
      helpedByMe: true,
      helperCount: 1,
    ),
    HelpRequest(
      id: 8,
      title: 'Bantu pindahkan lemari tua',
      type: HelpType.jasa,
      description:
          'Lemari kayu di kamar perlu dipindahkan ke ruang depan karena kamar akan '
          'dibersihkan. Butuh dua orang untuk mengangkatnya.',
      location: 'Jl. Perintis Kemerdekaan, Makassar',
      requester: 'Ibu Hasnah (64 tahun)',
      timeLabel: '1 minggu lalu',
      status: HelpStatus.done,
      helpedByMe: true,
      helperCount: 2,
    ),
    HelpRequest(
      id: 9,
      title: 'Pompa air sumur tidak mau menyala',
      type: HelpType.jasa,
      description:
          'Pompa air sumur di rumah saya tiba-tiba tidak mau menyala sejak kemarin. '
          'Saya butuh bantuan untuk memeriksa dan memperbaikinya.',
      location: 'Jl. Tamalanrea Indah, Makassar',
      requester: '$currentUserName (Anda)',
      timeLabel: 'Baru saja',
      isMine: true,
    ),
    HelpRequest(
      id: 10,
      title: 'Diantar ke puskesmas untuk cek gula darah',
      type: HelpType.jasa,
      description:
          'Saya perlu kontrol rutin cek gula darah ke puskesmas pagi hari. '
          'Saya butuh ditemani karena pendengaran saya sudah berkurang.',
      location: 'Jl. Tamalanrea Indah, Makassar',
      requester: '$currentUserName (Anda)',
      timeLabel: 'Kemarin',
      status: HelpStatus.inProgress,
      isMine: true,
      helperCount: 1,
    ),
  ];
}
