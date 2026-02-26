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
<img width="975" height="450" alt="image" src="https://github.com/user-attachments/assets/a977d8a6-64eb-418c-a0d8-571a1fb91a62" />
<img width="975" height="440" alt="image" src="https://github.com/user-attachments/assets/3a294174-2f01-46e9-95c4-f5d2645ea0d1" />
<img width="975" height="352" alt="image" src="https://github.com/user-attachments/assets/18302c27-ef32-48a0-913a-20e478b19dd5" />
<img width="975" height="453" alt="image" src="https://github.com/user-attachments/assets/540e2188-5c45-4f9d-af46-ddaf36550116" />
<img width="975" height="453" alt="image" src="https://github.com/user-attachments/assets/e044189f-9fe4-4635-838c-143d938b0151" />
<img width="975" height="453" alt="image" src="https://github.com/user-attachments/assets/8793730b-89bd-4275-9650-cb84bbca1035" />
<img width="975" height="455" alt="image" src="https://github.com/user-attachments/assets/506df5fd-299e-41d3-9cdc-57be52527aaf" />
<img width="975" height="454" alt="image" src="https://github.com/user-attachments/assets/d590d9ec-dcd9-4f49-8538-07b70b04fe8a" />
