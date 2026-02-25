# Getting Started: Biodata Flutter - Sinta

Selamat datang di program pengolahan informasi biodata siswa (Sinta Edition). File ini akan menunjukkan rincian direktori dan skenario eksekusinya.

### Deskripsi Modul
- `sekolah.sql` → Kumpulan tabel mentah MySQL.
- `kode php/` → Berfungsi sebagai API yang menjawab permintaan HTTP. Di dalamnya sudah disiapkan operasi baku CRUD (Create, Read, Update, Delete) seperti file `list.php` dan `create.php`.
- `lib/` → Inti dari aplikasi Mobile Flutter. Sudah disusun mengusung arsitektur MVC secara halus, tampak dengan eksistensi folder `views/` (layar user) dan `models/` (peta data).

### Cara Integrasi Backend & Frontend
1. **Bagian Database:** Anda mutlak membutuhkan XAMPP / server apache-mysql. Import `sekolah.sql` ke database.
2. **Bagian Endpoint:** Jangan diamkan `kode php/`! Pindahkan itu ke dalam root server (`htdocs`) dan jalankan modul Apache/MySQL.
3. **Bagian Flutter:** Buka terminal pada IDE Anda (VS Code/Android Studio), lalu tembak eksekusinya dengan perintah standar: `flutter run`.
