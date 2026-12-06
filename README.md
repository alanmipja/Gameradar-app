# GameRadar

Aplikasi Flutter katalog game free-to-play untuk proyek akhir bootcamp. Katalog dan detail diambil dari FreeToGame API; akun dan daftar game pribadi menggunakan Firebase Authentication dan Cloud Firestore.

## Fitur

- Katalog game dengan pencarian judul/deskripsi, filter genre, dan filter platform.
- Loading shimmer, pesan error dengan tombol coba lagi, dan empty state.
- Halaman detail game, termasuk spesifikasi minimum yang tersedia dari API.
- Registrasi/login email-password dengan validasi dan Firebase Authentication.
- Simpan game beserta catatan pribadi, daftar Firestore real-time, hapus, dan logout.
- Data Firestore disimpan pada `users/{uid}/saved_games/{gameId}`.
- GetX MVVM: bindings, controllers, views, repositories, dan named routes.

## Wireframe dan alur

Wireframe lima layar ada di [docs/wireframe/gameradar-wireframe.svg](docs/wireframe/gameradar-wireframe.svg).

Home → Detail → Simpan. Jika belum login, akses daftar tersimpan dialihkan ke Login; setelah berhasil login pengguna kembali ke halaman yang diminta.

## Menjalankan aplikasi

Pastikan Flutter stable dan Android SDK sudah terpasang, lalu jalankan:

```bash
flutter pub get
flutter run
```

Katalog FreeToGame dapat dibuka tanpa API key. Login dan fitur simpan membutuhkan Firebase milik peserta.

## Setup Firebase (wajib untuk login dan Cloud Firestore)

1. Buat project di [Firebase Console](https://console.firebase.google.com/) dan tambahkan aplikasi Android dengan application ID `com.gameradar.app`.
2. Jalankan `dart pub global activate flutterfire_cli`, lalu `flutterfire configure` dari root project. Pilih project Firebase dan platform Android.
3. Aktifkan **Authentication → Sign-in method → Email/Password**.
4. Buat database **Cloud Firestore** dan pasang rules terbatas per pengguna:

   ```text
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId}/saved_games/{gameId} {
         allow read, write: if request.auth != null
                           && request.auth.uid == userId;
       }
     }
   }
   ```

5. FlutterFire akan membuat `lib/firebase_options.dart` dan konfigurasi platform. Di `lib/main.dart`, import file itu, lalu ubah inisialisasi Firebase menjadi:

   ```dart
   await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
   );
   firebaseReady = true;
   ```

   Pertahankan `try/catch` untuk menampilkan error konfigurasi. Jika Firebase belum disiapkan, katalog masih dapat dipakai, tetapi login/simpan akan menampilkan pesan bahwa Firebase belum siap.
6. Jalankan `flutter run`, buat akun, simpan sebuah game, pastikan game tampil di daftar, lalu uji hapus dan logout.

Jangan publikasikan file konfigurasi privat atau kredensial server. Firestore Rules di atas membatasi setiap akun hanya ke dokumennya sendiri.

## Build APK rilis

```bash
flutter analyze
flutter test
flutter build apk --split-per-abi
```

APK arm64 ada di `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`. Instal dan tes APK ini di HP Android fisik. Nama aplikasi, ikon GameRadar, dan izin internet sudah diatur.

## Yang perlu dilengkapi sebelum dikumpulkan

- Setup Firebase sesuai langkah di atas; tes login, registrasi, Firestore, dan logout pada perangkat.
- Ikon GameRadar sudah tersedia. Regenerasikan aset Android dengan `dart run flutter_launcher_icons`.
- Isi identitas peserta di README ini dan unggah APK rilis.
- Kerjakan dan push perubahan per branch fitur (`docs/wireframe`, `feat/auth`, `feat/home-api`, `feat/detail-firestore`, `chore/release-apk`); merge hasil teruji ke `main`. Jangan membuat commit atas nama orang lain.
- Kumpulkan tautan repository GitHub, wireframe, dan APK di LMS sebelum **Minggu, 6 Desember 2026 pukul 23:59 WIB**.

## Identitas peserta

- **Nama lengkap:** isi nama kamu
- **Sekolah / kelas:** isi sekolah dan kelas
- **Link repository:** isi setelah repository GitHub dibuat
- **Link APK:** isi setelah APK diunggah
