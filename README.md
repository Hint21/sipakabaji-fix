# Sipakabaji

Aplikasi mobile Flutter yang mempertemukan warga yang membutuhkan bantuan dengan
warga yang bersedia membantu. Dibuat untuk mini project Mobile 3, tim **capcipcup**.

Warna utama hijau tua (`#174D35`), mengikuti referensi desain pada brief proyek
(logo dan susunan halaman Beranda).

## Menjalankan aplikasi

```bash
flutter pub get
flutter run
```

Perintah lain:

```bash
flutter analyze   # cek error dan peringatan kode
flutter test      # jalankan pengujian interaksi
```

Butuh Flutter 3.50 atau lebih baru. Tidak ada dependency tambahan selain Flutter
dan `material_ui` bawaan template.

## Halaman

| Halaman | File | Isi |
|---|---|---|
| Kerangka utama | `lib/pages/main_shell.dart` | AppBar logo, BottomNavigationBar 4 menu, penyimpanan data dengan `setState` |
| Beranda | `lib/pages/home_page.dart` | Sambutan, tombol "SAYA BUTUH BANTUAN" dan "SAYA INGIN MEMBANTU", tiga permintaan terbaru |
| Bantuan | `lib/pages/help_list_page.dart` | Daftar semua permintaan (judul, jenis, lokasi, status) |
| Detail Bantuan | `lib/pages/request_detail_page.dart` | Informasi lengkap, jumlah orang yang bersedia membantu, tombol kesediaan membantu dan "Tandai Selesai" |
| Ajukan Bantuan | `lib/pages/request_form_page.dart` | Formulir dengan validasi, menambah permintaan baru |
| Aktivitas | `lib/pages/activity_page.dart` | Permintaan saya dan bantuan yang saya berikan |
| Profil | `lib/pages/profile_page.dart` | Informasi pengguna contoh dan ringkasan aktivitas |

## Struktur folder

```
lib/
  main.dart                  # Titik awal aplikasi dan tema
  theme/app_theme.dart       # Warna dan gaya komponen
  models/help_request.dart   # Data permintaan, jenis, dan status
  data/dummy_data.dart       # Data contoh masyarakat
  widgets/
    common_widgets.dart      # AppBar logo dan label bagian
    help_card.dart           # Badge status, chip jenis, kartu bantuan, dialog selesai
  pages/                     # Satu file untuk setiap halaman
assets/images/logo_sipakabaji.png
test/widget_test.dart        # Pengujian alur utama
```

## Alur demo

1. **Beranda** → tekan **SAYA BUTUH BANTUAN** → isi formulir → **Kirim Permintaan**.
   Hanya nama kebutuhan dan lokasi yang wajib diisi. Permintaan baru langsung
   muncul di Beranda, daftar Bantuan, dan Aktivitas.
2. **Bantuan** → pilih salah satu kartu → **Saya Bersedia Membantu** → konfirmasi.
   Status berubah menjadi *Sedang Dibantu*. Warga lain tetap bisa ikut membantu
   lewat tombol **Saya Juga Ingin Membantu**, dan jumlah yang bersedia tampil di
   halaman Detail. Satu pengguna hanya dihitung satu kali.
3. **Aktivitas** → tekan **Tandai Selesai** → konfirmasi → status menjadi *Selesai*.
   Permintaan yang sudah selesai tidak menerima kesediaan baru.

Semua data hanya tersimpan di memori (data lokal/dummy). Menutup aplikasi akan
mengembalikan data ke contoh awal.
