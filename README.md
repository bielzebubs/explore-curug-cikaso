# Explore Curug Cikaso App 🌊

Aplikasi wisata interaktif berbasis Flutter untuk memperkenalkan **Curug Cikaso**, destinasi wisata alam tersembunyi di Kabupaten Sukabumi, Jawa Barat.

---

## 📋 Informasi Project

| Field | Detail |
|---|---|
| **Nama** | Mohammad Nabiel Attallah Sandrieva |
| **NIM** | 2490343079 |
| **Kelas** | RJ24A |
| **Prodi** | Teknologi Rekayasa Multimedia |
| **Framework** | Flutter (Dart) |
| **Metode** | SDLC Waterfall |

---

## 📁 Struktur Project

```
curug_cikaso/
├── lib/
│   ├── main.dart                    # Entry point aplikasi
│   ├── theme/
│   │   └── app_theme.dart           # Warna, font, dan ThemeData
│   ├── models/
│   │   ├── quiz_model.dart          # Model data kuis
│   │   └── gallery_model.dart       # Model data galeri
│   ├── data/
│   │   └── app_data.dart            # Semua konten statis aplikasi
│   └── screens/
│       ├── splash_screen.dart       # Halaman splash dengan animasi
│       ├── main_navigation.dart     # Bottom navigation scaffold
│       ├── home_screen.dart         # Halaman beranda
│       ├── info_screen.dart         # Halaman informasi (3 tab)
│       ├── gallery_screen.dart      # Halaman galeri foto
│       └── quiz_screen.dart         # Halaman kuis interaktif
├── assets/
│   └── images/                      # Aset gambar lokal
└── pubspec.yaml                     # Konfigurasi dependencies
```

---

## 🚀 Cara Menjalankan

### 1. Pastikan Flutter sudah terinstall
```bash
flutter --version
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Jalankan aplikasi
```bash
flutter run
```

### 4. Build APK (untuk Android)
```bash
flutter build apk --release
```

---

## 🔑 Konfigurasi Google Maps
Untuk menampilkan peta di semua platform, tambahkan Google Maps API key Anda di file berikut:

- `web/index.html` pada variabel `mapsApiKey`
- `android/app/src/main/AndroidManifest.xml` pada `com.google.android.geo.API_KEY`
- `ios/Runner/Info.plist` pada kunci `GMSApiKey`

Jika belum menambahkan API key, tampilan peta web akan beralih ke pesan fallback dan tombol akan membuka lokasi Curug Cikaso di Google Maps.

## 📦 Dependencies

| Package | Versi | Kegunaan |
|---|---|---|
| `google_fonts` | ^6.1.0 | Font Poppins |
| `smooth_page_indicator` | ^1.1.0 | Indikator halaman |
| `flutter_animate` | ^4.3.0 | Animasi UI |
| `cached_network_image` | ^3.3.0 | Cache gambar dari network |
| `url_launcher` | ^6.2.3 | Buka link eksternal |
| `share_plus` | ^7.2.1 | Fitur berbagi konten |

---

## 🎨 Fitur Aplikasi

### 🏠 Halaman Home (Beranda)
- Hero banner dengan gradient hijau-biru natural
- Statistik singkat wisata (tinggi terjun, jumlah aliran, status)
- Grid menu 4 kartu (Informasi, Galeri, Kuis, Lokasi)
- Section highlight keunggulan Curug Cikaso
- Tips kunjungan

### 📖 Halaman Informasi
- TabBar dengan 3 tab:
  - **Sejarah** — Latar belakang dan detail umum
  - **Lokasi** — Cara menuju, koordinat, jam operasional
  - **Keunikan** — 5 keunikan dengan ikon dan deskripsi
- Placeholder peta (siap integrasi Google Maps)

### 🖼️ Halaman Galeri
- Filter kategori (Semua, Air Terjun, Hutan, Kolam, Perahu)
- Grid foto 2 kolom dengan label overlay
- Halaman detail foto dengan caption lengkap

### ❓ Halaman Kuis
- 10 pertanyaan pilihan ganda tentang Curug Cikaso
- Progress bar soal
- Feedback langsung benar/salah per opsi
- Penjelasan jawaban di setiap soal
- Halaman hasil skor dengan grade dan ringkasan
- Fitur ulangi kuis

### ✨ Splash Screen
- Animasi logo (scale + fade)
- Animasi teks (slide + fade)
- Transisi smooth ke halaman utama

---

## 🎨 Desain & UI/UX

- **Warna utama**: Hijau hutan (#1A6B3C) dan biru teal (#2196A0)
- **Font**: Poppins (Regular, Medium, SemiBold, Bold)
- **Konsep**: Minimalis natural — merepresentasikan alam
- **Navigasi**: Bottom Navigation Bar dengan 4 item
- **Tema**: Material 3

---

## 📈 Pengembangan Selanjutnya

- [ ] Integrasi Google Maps API untuk peta lokasi
- [ ] Sistem login/registrasi pengguna (Firebase Auth)
- [ ] Konten dinamis via Firebase Firestore
- [ ] Notifikasi push untuk info terbaru
- [ ] Fitur bookmark/favorit lokasi
- [ ] Perluasan ke destinasi wisata lain di Jawa Barat
