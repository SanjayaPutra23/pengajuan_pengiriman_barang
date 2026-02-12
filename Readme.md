# 📦 K4 LOGISTICS - SISTEM PENGAJUAN PENGIRIMAN BARANG

**Status:** Completed
**UI Theme:** Neon Glass
**Backend:** PHP Native

---

## 📌 Deskripsi Aplikasi

K4 Logistics adalah aplikasi web modern untuk mengelola pengajuan pengiriman barang.
Aplikasi ini dirancang untuk Kelompok 4 dengan fokus pada antarmuka pengguna (UI) bertema **Neon Glass (Cyberpunk Style)** dan pengalaman pengguna (UX) yang interaktif.

---

## ✨ Fitur Unggulan

### 🔐 Autentikasi Modern

* Login & Register dengan validasi aman.
* Show/Hide Password toggle.
* Animasi Lottie interaktif pada halaman depan.

### 🚛 Manajemen Pengiriman (Master-Detail)

* **Input Data Pengirim & Penerima**
  Nomor resi digenerate otomatis oleh sistem dengan format:
  `RESI-YYYYMMDD-XXXX`

* **Detail Barang**
  Satu nomor resi dapat menampung banyak barang (*One-to-Many Relationship*).

* **Bulk Insert**
  Input banyak barang sekaligus dalam satu kali klik.

* **Image Upload**
  Upload foto bukti fisik barang dengan fitur *Live Preview*.

### 📊 Dashboard Admin

* **Real-time Statistik**
  Menampilkan total pengiriman, jumlah barang, dan status terkini.

* **Chart.js Integration**
  Grafik donat untuk visualisasi status paket.

* **Riwayat Transaksi**
  Tabel 5 pengiriman terbaru.

### 🖨️ Cetak & Dokumentasi

* **Cetak Resi/Nota**
  Fitur print otomatis format kertas A4/Struk berisi barcode, alamat, rincian barang, dan total ongkir.

* Tampilan cetak otomatis hitam-putih (hemat tinta) meskipun aplikasi bertema gelap.

### 🔍 Public Tracking (Pelacakan)

* Halaman khusus pelacakan resi tanpa perlu login.
* **Visual Timeline**
  Progress perjalanan paket:
  `Pending → Proses → Dikirim → Selesai`

---

## 🛠️ Teknologi yang Digunakan

| Komponen | Teknologi                              |
| -------- | -------------------------------------- |
| Backend  | PHP Native (Versi 8.x)                 |
| Database | MySQL / MariaDB                        |
| Frontend | Bootstrap 5.3 (Custom CSS Neon)        |
| Assets   | Bootstrap Icons, Google Fonts (Outfit) |
| Plugins  | Chart.js, LottieFiles                  |
| Server   | XAMPP (Apache)                         |

---

## 📂 Struktur Database

Aplikasi ini menggunakan **3 tabel utama** yang saling berelasi:

### 1️⃣ users

Menyimpan data akun admin/petugas.

### 2️⃣ pengiriman (Master)

* nomor_resi
* nama_pengirim
* nama_penerima
* no_telepon
* alamat
* status
* tanggal

### 3️⃣ pengiriman_detail (Detail)

* id_pengiriman (*Foreign Key*)
* nama_barang
* berat_kg
* ongkir
* foto_barang

---

## 📸 Panduan Instalasi

### 1️⃣ Clone / Download Project

* Pindahkan project ke folder `www` di dalam LARAGON.
* Nama folder: `kelompok_4`

### 2️⃣ Import Database

1. Buka `http://localhost/phpmyadmin`
2. Buat database baru dengan nama: `kelompok_4`
3. Import file `.sql` yang disertakan dalam project

### 3️⃣ Jalankan Aplikasi

Buka browser dan akses:

```
http://localhost/kelompok_4/login.php
```

---

## 👥 Tim Pengembang (Kelompok 4)

* **Naufal Faiz Alfaridz:** [230511091] [*KETUA*]
* **Andre Maulana Jayudin:** [230511050]
* **Sanjaya:** [230511039]

---

*Dibuat untuk memenuhi Tugas Besar Mata Kuliah Pemrograman V (Pemrograman Web).*