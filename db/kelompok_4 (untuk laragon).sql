-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 12, 2026 at 09:56 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bali`
--
CREATE DATABASE IF NOT EXISTS `bali` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `bali`;

-- --------------------------------------------------------

--
-- Table structure for table `berita`
--

CREATE TABLE `berita` (
  `id` int NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi` text NOT NULL,
  `tanggal` date NOT NULL,
  `gambar` varchar(255) DEFAULT 'default_banner.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `berita`
--

INSERT INTO `berita` (`id`, `judul`, `isi`, `tanggal`, `gambar`) VALUES
(1, 'Revolusi AI: Startup Lokal Luncurkan Asisten Virtual Berbahasa Daerah', 'Sebuah perusahaan rintisan asal Yogyakarta resmi meluncurkan aplikasi asisten virtual yang mampu memahami dan merespons dalam 10 bahasa daerah di Indonesia. Teknologi ini diharapkan dapat membantu digitalisasi UMKM di pelosok desa yang masih terkendala bahasa dalam mengoperasikan perangkat pintar.', '2026-01-01', 'img_20260113222519_1e90e16f.webp'),
(2, 'Indeks Harga Saham Gabungan Menguat di Awal Kuartal Pertama', 'IHSG ditutup menguat 0,5% pada perdagangan sore ini, didorong oleh sektor perbankan dan energi. Analis memprediksi tren positif ini akan berlanjut seiring dengan masuknya investasi asing di sektor infrastruktur hijau yang baru saja diresmikan pemerintah pekan lalu.', '2026-01-10', 'img_20260113231953_0397a212.webp');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int NOT NULL,
  `kode_buku` int NOT NULL,
  `judul_buku` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pengarang` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `penerbit` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tahun_terbit` year DEFAULT NULL,
  `kategori` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_buku` enum('Tersedia','Dipinjam','Hilang','Rusak') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `foto` varchar(255) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'default.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `kode_buku`, `judul_buku`, `pengarang`, `penerbit`, `tahun_terbit`, `kategori`, `status_buku`, `foto`) VALUES
(1, 1001, 'Pemrograman Web dengan PHP', 'Andi Setiawan', 'Informatika', '2022', 'Teknologi', 'Tersedia', 'default.jpg'),
(2, 1002, 'Dasar-Dasar Python', 'Budi Santoso', 'Graha Ilmu', '2021', 'Teknologi', 'Dipinjam', 'default.jpg'),
(3, 1003, 'Pengantar Basis Data', 'Citra Dewi', 'Andi Offset', '2020', 'Teknologi', 'Tersedia', 'default.jpg'),
(4, 1004, 'Algoritma dan Struktur Data', 'Dewi Lestari', 'Informatika', '2019', 'Teknologi', 'Rusak', 'default.jpg'),
(5, 1005, 'Sistem Operasi Modern', 'Eko Prasetyo', 'Graha Ilmu', '2023', 'Teknologi', 'Hilang', 'default.jpg'),
(6, 1006, 'Jaringan Komputer', 'Fajar Nugroho', 'Informatika', '2022', 'Teknologi', 'Tersedia', 'default.jpg'),
(7, 1007, 'Keamanan Siber', 'Gilang Ramadhan', 'Andi Offset', '2021', 'Teknologi', 'Dipinjam', 'default.jpg'),
(8, 1008, 'Pengembangan Aplikasi Android', 'Hana Fitriani', 'Informatika', '2020', 'Teknologi', 'Tersedia', 'default.jpg'),
(9, 1009, 'Machine Learning untuk Pemula', 'Irfan Maulana', 'Graha Ilmu', '2023', 'Teknologi', 'Tersedia', 'default.jpg'),
(10, 1010, 'Pemrograman Java Komprehensif', 'Joko Widodo', 'Andi Offset', '2019', 'Teknologi', 'Dipinjam', 'default.jpg'),
(11, 1011, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', '2005', 'Fiksi', 'Tersedia', 'default.jpg'),
(12, 1012, 'Bumi Manusia', 'Pramoedya Ananta Toer', 'Hasta Mitra', '1980', 'Fiksi', 'Tersedia', 'default.jpg'),
(13, 1013, 'Cinta dalam Gelas', 'Dewi Lestari', 'Truedee Books', '2003', 'Fiksi', 'Hilang', 'default.jpg'),
(14, 1014, 'Negeri 5 Menara', 'Ahmad Fuadi', 'Gramedia', '2009', 'Fiksi', 'Dipinjam', 'default.jpg'),
(15, 1015, 'Sang Pemimpi', 'Andrea Hirata', 'Bentang Pustaka', '2006', 'Fiksi', 'Tersedia', 'default.jpg'),
(16, 1016, 'Atomic Habits', 'James Clear', 'Gramedia', '2018', 'Pengembangan Diri', 'Tersedia', 'default.jpg'),
(17, 1017, 'Think and Grow Rich', 'Napoleon Hill', 'Gramedia', '1937', 'Pengembangan Diri', 'Dipinjam', 'default.jpg'),
(18, 1018, 'The 7 Habits of Highly Effective People', 'Stephen R. Covey', 'Free Press', '1989', 'Pengembangan Diri', 'Tersedia', 'default.jpg'),
(19, 1019, 'Rich Dad Poor Dad', 'Robert T. Kiyosaki', 'Warner Books', '1997', 'Keuangan', 'Rusak', 'default.jpg'),
(20, 1020, 'Psikologi Investasi', 'Lutfi Arisandi', 'Bhuana Ilmu Populer', '2020', 'Keuangan', 'Tersedia', 'default.jpg'),
(21, 1021, 'Sejarah Indonesia Modern', 'M.C. Ricklefs', 'Serambi Ilmu Semesta', '2001', 'Sejarah', 'Dipinjam', 'default.jpg'),
(22, 1022, 'Revolusi Mental', 'Rhenald Kasali', 'Gramedia', '2014', 'Sosial', 'Tersedia', 'default.jpg'),
(23, 1023, 'Filosofi Teras', 'Henry Manampiring', 'Kompas Books', '2018', 'Filsafat', 'Tersedia', 'default.jpg'),
(24, 1024, 'Manusia Setengah Salmon', 'Raditya Dika', 'GagasMedia', '2011', 'Humor', 'Hilang', 'default.jpg'),
(25, 1025, 'Koala Kumal', 'Raditya Dika', 'GagasMedia', '2015', 'Humor', 'Tersedia', 'default.jpg'),
(26, 1026, 'Komik Sains: Tubuh Manusia', 'Narisa T', 'Bukune', '2019', 'Anak-Anak', 'Dipinjam', 'default.jpg'),
(27, 1027, 'Harry Potter dan Batu Bertuah', 'J.K. Rowling', 'Gramedia', '1997', 'Fiksi', 'Tersedia', 'default.jpg'),
(28, 1028, 'Bumi', 'Tere Liye', 'Gramedia', '2014', 'Fiksi', 'Rusak', 'default.jpg'),
(29, 1029, 'Hujan', 'Tere Liye', 'Gramedia', '2016', 'Fiksi', 'Tersedia', 'default.jpg'),
(30, 1030, 'Matahari', 'Tere Liye', 'Gramedia', '2018', 'Fiksi', 'Dipinjam', 'default.jpg'),
(31, 817294, 'Bisnis Tiktok', 'Sanjaya', 'Gramedia', '2026', 'Bisnis', 'Tersedia', 'buku_20260113111851_00090063.webp'),
(32, 686875, 'HAPPY BIRTH-DIE', 'Aa Ayunda', 'Alfamart', '2024', 'Comic', 'Dipinjam', 'img_20260113211132_d059ea38.webp');

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id` int NOT NULL,
  `nidn` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `foto` varchar(255) DEFAULT 'default.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id`, `nidn`, `nama`, `foto`) VALUES
(1, '0415087703', 'Prof. Siti Aminah, Ph.D.', 'img_20260113220413_1ffecb3f.webp'),
(2, '0928068801', 'Hendra Wijaya, M.Pd.', 'img_20260113230548_b6dd1e03.webp');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int NOT NULL,
  `nim` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jk` enum('L','P') NOT NULL,
  `prodi` varchar(255) NOT NULL,
  `foto` varchar(255) NOT NULL DEFAULT 'default.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `nim`, `nama`, `jk`, `prodi`, `foto`) VALUES
(1, '230511039', 'Sanjaya', 'L', 'S1 Teknik Informatika', 'img_20260113114121_fa440208.jpg'),
(2, '230511070', 'Aa Ayunda Putra', 'L', 'S1 Teknik Informatika', 'img_20260113211835_126482b5.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2b$12$UntpjOHY9NAKplr/Y/lhX.AtNodAbDgI46p6clQyAkMdZSfAgvPXe', 'admin', '2026-01-13 03:35:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `berita`
--
ALTER TABLE `berita`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_buku` (`kode_buku`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD KEY `prodi_id` (`prodi`),
  ADD KEY `idx_mahasiswa_nim` (`nim`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `berita`
--
ALTER TABLE `berita`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `db_karyawan`
--
CREATE DATABASE IF NOT EXISTS `db_karyawan` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_karyawan`;

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id_absensi` int NOT NULL,
  `id_karyawan` int DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_keluar` time DEFAULT NULL,
  `status` enum('Hadir','Izin','Sakit','Alpha') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id_absensi`, `id_karyawan`, `tanggal`, `jam_masuk`, `jam_keluar`, `status`) VALUES
(1, 1, '2025-01-02', '08:00:00', '17:00:00', 'Hadir'),
(2, 2, '2025-01-02', '08:10:00', '17:00:00', 'Hadir'),
(3, 3, '2025-01-02', '08:05:00', '16:50:00', 'Hadir'),
(4, 4, '2025-01-02', '08:00:00', '17:10:00', 'Hadir'),
(5, 5, '2025-01-02', NULL, NULL, 'Sakit'),
(6, 6, '2025-01-02', '08:30:00', '17:00:00', 'Hadir'),
(7, 7, '2025-01-02', '08:00:00', '16:30:00', 'Hadir'),
(8, 8, '2025-01-02', NULL, NULL, 'Izin'),
(9, 9, '2025-01-02', '08:00:00', '17:00:00', 'Hadir'),
(10, 10, '2025-01-02', '08:15:00', '17:00:00', 'Hadir'),
(11, 11, '2025-01-02', NULL, NULL, 'Alpha');

-- --------------------------------------------------------

--
-- Table structure for table `departemen`
--

CREATE TABLE `departemen` (
  `id_departemen` int NOT NULL,
  `nama_departemen` varchar(50) NOT NULL,
  `jumlah_karyawan` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `departemen`
--

INSERT INTO `departemen` (`id_departemen`, `nama_departemen`, `jumlah_karyawan`) VALUES
(1, 'Direksi', 1),
(2, 'Manajemen', 2),
(3, 'IT', 3),
(4, 'Administrasi', 2),
(5, 'HRD', 1),
(6, 'Keuangan', 2);

-- --------------------------------------------------------

--
-- Table structure for table `gaji`
--

CREATE TABLE `gaji` (
  `id_gaji` int NOT NULL,
  `id_karyawan` int DEFAULT NULL,
  `lembur` decimal(12,2) DEFAULT '0.00',
  `pph` decimal(12,2) DEFAULT '0.00',
  `tanggal_diterima` date DEFAULT NULL,
  `gaji_bersih` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gaji`
--

INSERT INTO `gaji` (`id_gaji`, `id_karyawan`, `lembur`, `pph`, `tanggal_diterima`, `gaji_bersih`) VALUES
(1, 1, 2000000.00, 1500000.00, '2025-01-31', 15500000.00),
(2, 2, 1500000.00, 1000000.00, '2025-01-31', 10500000.00),
(3, 3, 1200000.00, 900000.00, '2025-01-31', 10300000.00),
(4, 4, 800000.00, 600000.00, '2025-01-31', 6200000.00),
(5, 5, 500000.00, 400000.00, '2025-01-31', 6100000.00),
(6, 6, 700000.00, 500000.00, '2025-01-31', 6200000.00),
(7, 7, 400000.00, 300000.00, '2025-01-31', 5100000.00),
(8, 8, 300000.00, 250000.00, '2025-01-31', 5050000.00),
(9, 9, 600000.00, 450000.00, '2025-01-31', 6650000.00),
(10, 10, 700000.00, 500000.00, '2025-01-31', 7200000.00),
(11, 11, 650000.00, 480000.00, '2025-01-31', 7170000.00);

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id_jabatan` int NOT NULL,
  `nama_jabatan` varchar(50) NOT NULL,
  `gaji_pokok` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id_jabatan`, `nama_jabatan`, `gaji_pokok`) VALUES
(1, 'Direktur', 15000000.00),
(2, 'Manager', 10000000.00),
(3, 'Supervisor', 7500000.00),
(4, 'Staff IT', 7623000.00),
(5, 'Staff Administrasi', 5000000.00),
(6, 'HRD', 6500000.00),
(7, 'Finance', 7000000.00);

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `id_karyawan` int NOT NULL,
  `id_jabatan` int DEFAULT NULL,
  `id_departemen` int DEFAULT NULL,
  `gender` enum('L','P') NOT NULL,
  `nama` varchar(100) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `alamat` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `id_jabatan`, `id_departemen`, `gender`, `nama`, `no_hp`, `email`, `alamat`) VALUES
(1, 1, 1, 'L', 'Sanjaya', '081234567001', 'sanjaya@company.com', 'Jakarta'),
(2, 2, 2, 'L', 'AA Ayunda Putra', '081234567002', 'yuda@company.com', 'Bandung'),
(3, 2, 2, 'P', 'Andre Maulana Jayudin', '081234567003', 'mj@company.com', 'Bogor'),
(4, 4, 3, 'L', 'Mohammad Abdullah Fikri', '081234567004', 'fikri@company.com', 'Depok'),
(5, 4, 3, 'L', 'Hamdan Sadad', '081234567005', 'hamdan@company.com', 'Bekasi'),
(6, 4, 3, 'P', 'Dheo Prasetio', '081234567006', 'dheo@company.com', 'Tangerang'),
(7, 5, 4, 'P', 'Mohammad Hafiz Naufal', '081234567007', 'nopal@company.com', 'Jakarta'),
(8, 5, 4, 'L', 'Rizal Syalvian', '081234567008', 'zal@company.com', 'Cibubur'),
(9, 6, 5, 'P', 'Fauzan', '081234567009', 'ozan@company.com', 'Bekasi'),
(10, 7, 6, 'L', 'Muhammad Danil', '081234567010', 'danil@company.com', 'Jakarta'),
(11, 7, 6, 'P', 'Diva Baihaqi', '081234567011', 'diva@company.com', 'Depok');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_karyawan` (`id_karyawan`);

--
-- Indexes for table `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`id_departemen`);

--
-- Indexes for table `gaji`
--
ALTER TABLE `gaji`
  ADD PRIMARY KEY (`id_gaji`),
  ADD KEY `id_karyawan` (`id_karyawan`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id_jabatan`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id_karyawan`),
  ADD KEY `id_jabatan` (`id_jabatan`),
  ADD KEY `id_departemen` (`id_departemen`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id_absensi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id_departemen` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `gaji`
--
ALTER TABLE `gaji`
  MODIFY `id_gaji` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id_jabatan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `id_karyawan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `gaji`
--
ALTER TABLE `gaji`
  ADD CONSTRAINT `gaji_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD CONSTRAINT `karyawan_ibfk_1` FOREIGN KEY (`id_jabatan`) REFERENCES `jabatan` (`id_jabatan`),
  ADD CONSTRAINT `karyawan_ibfk_2` FOREIGN KEY (`id_departemen`) REFERENCES `departemen` (`id_departemen`);
--
-- Database: `db_klinik_recovery`
--
CREATE DATABASE IF NOT EXISTS `db_klinik_recovery` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_klinik_recovery`;

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id_dokter` int NOT NULL,
  `nama_dokter` varchar(100) NOT NULL,
  `spesialis` varchar(50) DEFAULT NULL,
  `tarif_konsultasi` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id_dokter`, `nama_dokter`, `spesialis`, `tarif_konsultasi`) VALUES
(1, 'dr. Heru Prasetyo', 'Umum', 100000.00),
(2, 'dr. Linda Sari', 'Anak', 150000.00);

-- --------------------------------------------------------

--
-- Table structure for table `obat`
--

CREATE TABLE `obat` (
  `id_obat` int NOT NULL,
  `nama_obat` varchar(100) NOT NULL,
  `stok` int DEFAULT '0',
  `harga_satuan` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `obat`
--

INSERT INTO `obat` (`id_obat`, `nama_obat`, `stok`, `harga_satuan`) VALUES
(1, 'Paracetamol', 100, 5000.00),
(2, 'Amoxicillin', 50, 12000.00),
(3, 'Vitamin C', 200, 2000.00);

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `id_pasien` int NOT NULL,
  `nama_pasien` varchar(100) NOT NULL,
  `alamat` text,
  `tgl_lahir` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`id_pasien`, `nama_pasien`, `alamat`, `tgl_lahir`) VALUES
(1, 'Budi Raharjo', 'Jl. Kesambi No. 5, Cirebon', '1990-05-12'),
(2, 'Siti Aminah', 'Jl. Tuparev No. 10, Cirebon', '1985-11-20'),
(3, 'Andi Wijaya', 'Jl. Kartini No. 2, Cirebon', '2000-01-15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id_dokter`);

--
-- Indexes for table `obat`
--
ALTER TABLE `obat`
  ADD PRIMARY KEY (`id_obat`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`id_pasien`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id_dokter` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `obat`
--
ALTER TABLE `obat`
  MODIFY `id_obat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pasien`
--
ALTER TABLE `pasien`
  MODIFY `id_pasien` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Database: `db_klinik_sanjaya`
--
CREATE DATABASE IF NOT EXISTS `db_klinik_sanjaya` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_klinik_sanjaya`;

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id_dokter` int NOT NULL,
  `nama_dokter` varchar(100) NOT NULL,
  `spesialis` varchar(50) DEFAULT NULL,
  `tarif_konsultasi` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id_dokter`, `nama_dokter`, `spesialis`, `tarif_konsultasi`) VALUES
(1, 'dr. Heru Prasetyo', 'Umum', 100000.00),
(2, 'dr. Linda Sari', 'Anak', 150000.00);

-- --------------------------------------------------------

--
-- Table structure for table `obat`
--

CREATE TABLE `obat` (
  `id_obat` int NOT NULL,
  `nama_obat` varchar(100) NOT NULL,
  `stok` int DEFAULT '0',
  `harga_satuan` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `obat`
--

INSERT INTO `obat` (`id_obat`, `nama_obat`, `stok`, `harga_satuan`) VALUES
(1, 'Paracetamol', 100, 5000.00),
(2, 'Amoxicillin', 50, 12000.00),
(3, 'Vitamin C', 200, 2000.00);

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `id_pasien` int NOT NULL,
  `nama_pasien` varchar(100) NOT NULL,
  `alamat` text,
  `tgl_lahir` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`id_pasien`, `nama_pasien`, `alamat`, `tgl_lahir`) VALUES
(1, 'Budi Raharjo', 'Jl. Kesambi No. 5, Cirebon', '1990-05-12'),
(2, 'Siti Aminah', 'Jl. Tuparev No. 10, Cirebon', '1985-11-20'),
(3, 'Andi Wijaya', 'Jl. Kartini No. 2, Cirebon', '2000-01-15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id_dokter`);

--
-- Indexes for table `obat`
--
ALTER TABLE `obat`
  ADD PRIMARY KEY (`id_obat`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`id_pasien`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id_dokter` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `obat`
--
ALTER TABLE `obat`
  MODIFY `id_obat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pasien`
--
ALTER TABLE `pasien`
  MODIFY `id_pasien` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Database: `db_mart_sejahtera`
--
CREATE DATABASE IF NOT EXISTS `db_mart_sejahtera` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_mart_sejahtera`;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `aktivitas` varchar(255) DEFAULT NULL,
  `waktu` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `user_id`, `aktivitas`, `waktu`) VALUES
(1, 1, 'Login ke sistem', '2026-01-25 09:23:55'),
(2, 1, 'Tarik Data (Simulasi 20 Transaksi)', '2026-01-25 09:30:59'),
(3, 1, 'Logout dari sistem', '2026-01-25 09:41:37');

-- --------------------------------------------------------

--
-- Table structure for table `dimensi_lokasi`
--

CREATE TABLE `dimensi_lokasi` (
  `id` int NOT NULL,
  `nama_cabang` varchar(100) DEFAULT NULL,
  `provinsi` varchar(100) DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `lng` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dimensi_lokasi`
--

INSERT INTO `dimensi_lokasi` (`id`, `nama_cabang`, `provinsi`, `lat`, `lng`) VALUES
(1, 'Cabang Jakarta Pusat', 'DKI Jakarta', -6.2088, 106.8456),
(2, 'Cabang Surabaya', 'Jawa Timur', -7.2575, 112.7521),
(3, 'Cabang Medan', 'Sumatera Utara', 3.5952, 98.6722),
(4, 'Cabang Makassar', 'Sulawesi Selatan', -5.1477, 119.4328),
(5, 'Cabang Denpasar', 'Bali', -8.6705, 115.2126);

-- --------------------------------------------------------

--
-- Table structure for table `dimensi_pelanggan`
--

CREATE TABLE `dimensi_pelanggan` (
  `id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `pekerjaan` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dimensi_pelanggan`
--

INSERT INTO `dimensi_pelanggan` (`id`, `nama`, `jenis_kelamin`, `pekerjaan`) VALUES
(1, 'Sultan Andara', 'L', 'Artis'),
(2, 'Budi Santoso', 'L', 'PNS'),
(3, 'Siti Aminah', 'P', 'Pengusaha'),
(4, 'Dewi Persik', 'P', 'Penyanyi'),
(5, 'Elon Musk', 'L', 'Tech CEO');

-- --------------------------------------------------------

--
-- Table structure for table `dimensi_produk`
--

CREATE TABLE `dimensi_produk` (
  `id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `harga` decimal(15,2) DEFAULT NULL,
  `stok` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dimensi_produk`
--

INSERT INTO `dimensi_produk` (`id`, `nama`, `kategori`, `harga`, `stok`) VALUES
(1, 'Laptop Gaming ROG', 'Elektronik', 25000000.00, 15),
(2, 'iPhone 15 Pro Max', 'Elektronik', 23000000.00, 50),
(3, 'Kopi Kapal Api', 'F&B', 2500.00, 1000),
(4, 'Meja Kerja Ergonomis', 'Furniture', 3500000.00, 10),
(5, 'Sepatu Nike Air Jordan', 'Fashion', 5000000.00, 5);

-- --------------------------------------------------------

--
-- Table structure for table `dimensi_supplier`
--

CREATE TABLE `dimensi_supplier` (
  `id` int NOT NULL,
  `nama_supplier` varchar(100) DEFAULT NULL,
  `kontak` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dimensi_supplier`
--

INSERT INTO `dimensi_supplier` (`id`, `nama_supplier`, `kontak`) VALUES
(1, 'PT. Elektronik Jaya', '08123456789'),
(2, 'CV. Sumber Makmur', '08198765432'),
(3, 'Distributor Kopi Nasional', '021-555666');

-- --------------------------------------------------------

--
-- Table structure for table `fakta_pembelian`
--

CREATE TABLE `fakta_pembelian` (
  `id` int NOT NULL,
  `id_produk` int DEFAULT NULL,
  `id_supplier` int DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `tanggal` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fakta_penjualan`
--

CREATE TABLE `fakta_penjualan` (
  `id` int NOT NULL,
  `id_produk` int DEFAULT NULL,
  `id_lokasi` int DEFAULT NULL,
  `id_pelanggan` int DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `total_harga` decimal(15,2) DEFAULT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `fakta_penjualan`
--

INSERT INTO `fakta_penjualan` (`id`, `id_produk`, `id_lokasi`, `id_pelanggan`, `jumlah`, `total_harga`, `tanggal`) VALUES
(1, 3, 3, 5, 7, 17500.00, '2026-01-12'),
(2, 1, 3, 3, 7, 175000000.00, '2025-12-29'),
(3, 1, 3, 2, 10, 250000000.00, '2026-01-21'),
(4, 5, 4, 2, 9, 45000000.00, '2026-01-06'),
(5, 3, 4, 3, 6, 15000.00, '2026-01-06'),
(6, 1, 4, 5, 10, 250000000.00, '2025-12-27'),
(7, 3, 4, 4, 2, 5000.00, '2025-12-28'),
(8, 5, 1, 3, 5, 25000000.00, '2026-01-24'),
(9, 3, 4, 5, 6, 15000.00, '2026-01-05'),
(10, 1, 1, 4, 10, 250000000.00, '2026-01-09'),
(11, 3, 2, 4, 3, 7500.00, '2026-01-19'),
(12, 1, 1, 4, 10, 250000000.00, '2026-01-10'),
(13, 4, 3, 2, 3, 10500000.00, '2026-01-24'),
(14, 5, 1, 4, 3, 15000000.00, '2025-12-27'),
(15, 1, 5, 5, 7, 175000000.00, '2025-12-27'),
(16, 5, 1, 1, 7, 35000000.00, '2025-12-26'),
(17, 4, 1, 2, 10, 35000000.00, '2026-01-03'),
(18, 3, 2, 2, 3, 7500.00, '2026-01-22'),
(19, 5, 5, 2, 1, 5000000.00, '2026-01-06'),
(20, 2, 4, 1, 2, 46000000.00, '2026-01-10'),
(21, 2, 4, 3, 5, 115000000.00, '2026-01-23'),
(22, 3, 4, 5, 1, 2500.00, '2026-01-16'),
(23, 1, 1, 2, 6, 150000000.00, '2026-01-13'),
(24, 2, 4, 2, 2, 46000000.00, '2026-01-03'),
(25, 4, 1, 2, 7, 24500000.00, '2026-01-02'),
(26, 1, 4, 3, 14, 350000000.00, '2026-01-25'),
(27, 5, 5, 4, 4, 20000000.00, '2026-01-24'),
(28, 5, 5, 4, 3, 15000000.00, '2026-01-23'),
(29, 1, 1, 2, 1, 25000000.00, '2026-01-23'),
(30, 3, 2, 2, 3, 7500.00, '2026-01-25'),
(31, 4, 2, 2, 2, 7000000.00, '2026-01-23'),
(32, 5, 5, 1, 9, 45000000.00, '2026-01-23'),
(33, 4, 5, 3, 1, 3500000.00, '2026-01-25'),
(34, 4, 3, 5, 9, 31500000.00, '2026-01-23'),
(35, 4, 1, 1, 7, 24500000.00, '2026-01-23'),
(36, 5, 5, 4, 10, 50000000.00, '2026-01-23'),
(37, 5, 3, 1, 1, 5000000.00, '2026-01-25'),
(38, 1, 4, 1, 1, 25000000.00, '2026-01-23'),
(39, 4, 4, 1, 15, 52500000.00, '2026-01-24'),
(40, 1, 2, 3, 11, 275000000.00, '2026-01-25'),
(41, 3, 5, 2, 8, 20000.00, '2026-01-23'),
(42, 1, 2, 2, 11, 275000000.00, '2026-01-25'),
(43, 5, 5, 5, 13, 65000000.00, '2026-01-23'),
(44, 2, 2, 3, 1, 23000000.00, '2026-01-24'),
(45, 1, 1, 5, 11, 275000000.00, '2026-01-24');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int NOT NULL,
  `kunci` varchar(50) DEFAULT NULL,
  `nilai` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `kunci`, `nilai`) VALUES
(1, 'target_omzet', '500000000');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`) VALUES
(1, 'admin', '123', 'Administrator Sultan');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dimensi_lokasi`
--
ALTER TABLE `dimensi_lokasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dimensi_pelanggan`
--
ALTER TABLE `dimensi_pelanggan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dimensi_produk`
--
ALTER TABLE `dimensi_produk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dimensi_supplier`
--
ALTER TABLE `dimensi_supplier`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fakta_pembelian`
--
ALTER TABLE `fakta_pembelian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_produk` (`id_produk`),
  ADD KEY `id_supplier` (`id_supplier`);

--
-- Indexes for table `fakta_penjualan`
--
ALTER TABLE `fakta_penjualan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_produk` (`id_produk`),
  ADD KEY `id_lokasi` (`id_lokasi`),
  ADD KEY `id_pelanggan` (`id_pelanggan`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kunci` (`kunci`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `dimensi_lokasi`
--
ALTER TABLE `dimensi_lokasi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `dimensi_pelanggan`
--
ALTER TABLE `dimensi_pelanggan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `dimensi_produk`
--
ALTER TABLE `dimensi_produk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `dimensi_supplier`
--
ALTER TABLE `dimensi_supplier`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fakta_pembelian`
--
ALTER TABLE `fakta_pembelian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fakta_penjualan`
--
ALTER TABLE `fakta_penjualan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `fakta_pembelian`
--
ALTER TABLE `fakta_pembelian`
  ADD CONSTRAINT `fakta_pembelian_ibfk_1` FOREIGN KEY (`id_produk`) REFERENCES `dimensi_produk` (`id`),
  ADD CONSTRAINT `fakta_pembelian_ibfk_2` FOREIGN KEY (`id_supplier`) REFERENCES `dimensi_supplier` (`id`);

--
-- Constraints for table `fakta_penjualan`
--
ALTER TABLE `fakta_penjualan`
  ADD CONSTRAINT `fakta_penjualan_ibfk_1` FOREIGN KEY (`id_produk`) REFERENCES `dimensi_produk` (`id`),
  ADD CONSTRAINT `fakta_penjualan_ibfk_2` FOREIGN KEY (`id_lokasi`) REFERENCES `dimensi_lokasi` (`id`),
  ADD CONSTRAINT `fakta_penjualan_ibfk_3` FOREIGN KEY (`id_pelanggan`) REFERENCES `dimensi_pelanggan` (`id`);
--
-- Database: `kelompok_4`
--
CREATE DATABASE IF NOT EXISTS `kelompok_4` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `kelompok_4`;

-- --------------------------------------------------------

--
-- Table structure for table `pengiriman`
--

CREATE TABLE `pengiriman` (
  `id_pengiriman` int NOT NULL,
  `nomor_resi` varchar(20) DEFAULT NULL,
  `nama_pengirim` varchar(100) NOT NULL,
  `nama_penerima` varchar(100) DEFAULT NULL,
  `no_telepon` varchar(20) NOT NULL,
  `alamat_tujuan` text,
  `tanggal_pengajuan` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','proses','dikirim','selesai') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengiriman`
--

INSERT INTO `pengiriman` (`id_pengiriman`, `nomor_resi`, `nama_pengirim`, `nama_penerima`, `no_telepon`, `alamat_tujuan`, `tanggal_pengajuan`, `status`) VALUES
(11, 'RESI-20260127-774D', 'pais', 'rehan bijor', '0825519329', 'Jawa barat- cirebon', '2026-01-27 03:52:00', 'proses'),
(13, 'RESI-20260127-3709', 'Sanjaya', 'Pais', '0825582418', 'Korpri cirebon', '2026-01-27 04:37:00', 'dikirim'),
(14, 'RESI-20260127-9039', 'Andre', 'Sanjaya', '081623417214', 'Jakarta', '2026-01-27 05:03:00', 'pending'),
(15, 'RESI-20260207-23CE', 'PT. Cinta Sejati', 'Faiz ganteng', '08766787761', 'Sumber bagian indonesia', '2026-02-07 03:10:00', 'dikirim');

-- --------------------------------------------------------

--
-- Table structure for table `pengiriman_detail`
--

CREATE TABLE `pengiriman_detail` (
  `id_detail` int NOT NULL,
  `id_pengiriman` int DEFAULT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `berat_kg` float DEFAULT NULL,
  `ongkir` decimal(10,2) NOT NULL DEFAULT '0.00',
  `foto_barang` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengiriman_detail`
--

INSERT INTO `pengiriman_detail` (`id_detail`, `id_pengiriman`, `nama_barang`, `berat_kg`, `ongkir`, `foto_barang`) VALUES
(13, 13, 'Nitendo Switch', 0.5, 0.00, 'barang_13_69784581527a5.webp'),
(14, 13, 'Rumah Padang', 20, 15000.00, 'barang_13_697845941452e.webp'),
(15, 14, 'Laptop', 0.5, 5000.00, 'barang_14_69784798aa07e_item0.webp'),
(16, 14, 'nintendo', 1, 13000.00, 'barang_14_69784798ab8bc_item1.webp'),
(17, 15, 'Sepatu Adidas', 2.5, 5000.00, 'barang_15_6986aeb43e311_item0.jpg'),
(18, 15, 'Sepatu New-Basket', 1.8, 5000.00, 'barang_15_6986aeb4400a9_item1.jpg'),
(19, 15, 'Sepatu Nike', 1.5, 10000.00, 'barang_15_6986aeb44130f_item2.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2b$12$qXBT/YZojWaUYH7LTXurVewfMTYliYtv3aJoaliKyjWKsYHxzVcRi', 'admin', '2026-01-26 06:43:36');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pengiriman`
--
ALTER TABLE `pengiriman`
  ADD PRIMARY KEY (`id_pengiriman`),
  ADD UNIQUE KEY `nomor_resi` (`nomor_resi`);

--
-- Indexes for table `pengiriman_detail`
--
ALTER TABLE `pengiriman_detail`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_pengiriman` (`id_pengiriman`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pengiriman`
--
ALTER TABLE `pengiriman`
  MODIFY `id_pengiriman` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pengiriman_detail`
--
ALTER TABLE `pengiriman_detail`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pengiriman_detail`
--
ALTER TABLE `pengiriman_detail`
  ADD CONSTRAINT `pengiriman_detail_ibfk_1` FOREIGN KEY (`id_pengiriman`) REFERENCES `pengiriman` (`id_pengiriman`) ON DELETE CASCADE;
--
-- Database: `keuangan_pribadi_db`
--
CREATE DATABASE IF NOT EXISTS `keuangan_pribadi_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `keuangan_pribadi_db`;

-- --------------------------------------------------------

--
-- Table structure for table `budget`
--

CREATE TABLE `budget` (
  `id` int NOT NULL,
  `kategori_id` int NOT NULL,
  `nominal_max` decimal(15,2) NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `budget`
--

INSERT INTO `budget` (`id`, `kategori_id`, `nominal_max`, `updated_at`) VALUES
(1, 5, 2000000.00, '2026-01-30 06:27:45'),
(2, 3, 3000000.00, '2026-01-30 06:28:00'),
(3, 4, 5000000.00, '2026-01-30 06:28:08'),
(4, 6, 4000000.00, '2026-01-30 06:36:18'),
(5, 7, 2500000.00, '2026-01-30 06:36:18'),
(6, 8, 1000000.00, '2026-01-30 06:36:18'),
(7, 9, 800000.00, '2026-01-30 06:36:18');

-- --------------------------------------------------------

--
-- Table structure for table `debts`
--

CREATE TABLE `debts` (
  `id` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tipe` enum('hutang','piutang') NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `keterangan` text,
  `jatuh_tempo` date DEFAULT NULL,
  `status` enum('belum','lunas') DEFAULT 'belum',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `dibayar` decimal(15,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `debts`
--

INSERT INTO `debts` (`id`, `nama`, `tipe`, `jumlah`, `keterangan`, `jatuh_tempo`, `status`, `created_at`, `dibayar`) VALUES
(1, 'Andi Saputra', 'hutang', 2500000.00, 'Pinjam untuk kebutuhan darurat', '2026-02-15', 'lunas', '2026-01-30 08:51:20', 0.00),
(2, 'PT Sumber Rezeki', 'piutang', 5000000.00, 'Pembayaran proyek website', '2026-02-10', 'belum', '2026-01-30 08:51:20', 2000000.00),
(3, 'Budi Santoso', 'hutang', 1500000.00, 'Pinjam uang beli laptop', '2026-03-01', 'belum', '2026-01-30 08:51:20', 200000.00),
(4, 'Rina Maharani', 'piutang', 750000.00, 'Pinjaman sementara', '2026-02-05', 'lunas', '2026-01-30 08:51:20', 0.00),
(5, 'Koperasi Kantor', 'hutang', 10000000.00, 'Cicilan koperasi 3 bulan', '2026-04-01', 'belum', '2026-01-30 08:51:20', 3500000.00),
(6, 'CV Digital Kreatif', 'piutang', 3000000.00, 'Jasa desain UI/UX', '2026-02-20', 'belum', '2026-01-30 08:51:20', 1000000.00),
(7, 'Dimas Pratama', 'hutang', 500000.00, 'Pinjam uang makan', '2026-01-30', 'lunas', '2026-01-30 08:51:20', 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `goals`
--

CREATE TABLE `goals` (
  `id` int NOT NULL,
  `nama_tujuan` varchar(100) NOT NULL,
  `target_rupiah` decimal(15,2) NOT NULL,
  `terkumpul` decimal(15,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `goals`
--

INSERT INTO `goals` (`id`, `nama_tujuan`, `target_rupiah`, `terkumpul`, `created_at`) VALUES
(2, 'Liburan ke Jepang', 25000000.00, 8500000.00, '2026-01-30 07:22:37'),
(3, 'Beli Laptop Baru', 15000000.00, 5000000.00, '2026-01-30 07:22:37'),
(4, 'Dana Darurat', 30000000.00, 12000000.00, '2026-01-30 07:22:37'),
(5, 'Renovasi Kamar', 10000000.00, 3500000.00, '2026-01-30 07:22:37'),
(6, 'Beli Motor', 22000000.00, 10000000.00, '2026-01-30 07:22:37'),
(7, 'Tabungan Nikah', 50000000.00, 17500000.00, '2026-01-30 07:22:37'),
(8, 'Beli iPhone', 18000000.00, 6000000.00, '2026-01-30 07:22:37'),
(9, 'Investasi Saham', 40000000.00, 22000000.00, '2026-01-30 07:22:37'),
(10, 'Umroh Orang Tua', 60000000.00, 25000000.00, '2026-01-30 07:22:37'),
(11, 'Beli Kamera Mirrorless', 20000000.00, 7000000.00, '2026-01-30 07:22:37');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `tipe` enum('pemasukan','pengeluaran') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`, `tipe`) VALUES
(1, 'Gaji', 'pemasukan'),
(2, 'Bonus', 'pemasukan'),
(3, 'Makan & Minum', 'pengeluaran'),
(4, 'Transportasi', 'pengeluaran'),
(5, 'Hiburan', 'pengeluaran'),
(6, 'Investasi', 'pengeluaran'),
(7, 'Belanja Bulanan', 'pengeluaran'),
(8, 'Tagihan Listrik', 'pengeluaran'),
(9, 'Tagihan Internet', 'pengeluaran'),
(10, 'Freelance', 'pemasukan'),
(11, 'THR', 'pemasukan'),
(12, 'Jual Barang', 'pemasukan');

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` int NOT NULL,
  `nama_layanan` varchar(100) NOT NULL,
  `biaya` decimal(15,2) NOT NULL,
  `siklus` enum('bulanan','tahunan') DEFAULT 'bulanan',
  `tanggal_tagihan` int NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `nama_layanan`, `biaya`, `siklus`, `tanggal_tagihan`, `keterangan`, `created_at`) VALUES
(1, 'Netflix', 186000.00, 'bulanan', 5, 'Paket Premium 4K', '2026-01-31 06:28:50'),
(2, 'Spotify', 54990.00, 'bulanan', 12, 'Paket Individual', '2026-01-31 06:28:50'),
(3, 'Disney+ Hotstar', 799000.00, 'tahunan', 20, 'Langganan tahunan hemat', '2026-01-31 06:28:50'),
(4, 'YouTube Premium', 99000.00, 'bulanan', 8, 'Bebas iklan & YouTube Music', '2026-01-31 06:28:50'),
(5, 'Canva Pro', 950000.00, 'tahunan', 15, 'Untuk desain dan konten sosial media', '2026-01-31 06:28:50'),
(6, 'Google One 100GB', 26900.00, 'bulanan', 3, 'Penyimpanan cloud tambahan', '2026-01-31 06:28:50'),
(7, 'iCloud+ 200GB', 45000.00, 'bulanan', 18, 'Backup perangkat Apple', '2026-01-31 06:28:50'),
(8, 'ChatGPT Plus', 300000.00, 'bulanan', 10, 'Akses fitur premium AI', '2026-01-31 06:28:50'),
(9, 'Adobe Creative Cloud', 1200000.00, 'tahunan', 25, 'Paket semua aplikasi Adobe', '2026-01-31 06:28:50'),
(10, 'Zoom Pro', 230000.00, 'bulanan', 7, 'Meeting tanpa batas waktu', '2026-01-31 06:28:50'),
(11, 'Microsoft 365', 1199000.00, 'tahunan', 22, 'Word, Excel, PowerPoint resmi', '2026-01-31 06:28:50'),
(12, 'Vidio Platinum', 59000.00, 'bulanan', 14, 'Streaming olahraga & film', '2026-01-31 06:28:50'),
(13, 'Amazon Prime Video', 79000.00, 'bulanan', 9, 'Streaming film & series', '2026-01-31 06:28:50'),
(14, 'HBO Go', 699000.00, 'tahunan', 27, 'Langganan tahunan promo', '2026-01-31 06:28:50'),
(15, 'GitHub Copilot', 100000.00, 'bulanan', 6, 'AI coding assistant', '2026-01-31 06:28:50'),
(16, 'Domain .com', 180000.00, 'tahunan', 30, 'Perpanjangan domain website', '2026-01-31 06:28:50'),
(17, 'Hosting Shared', 1500000.00, 'tahunan', 1, 'Hosting website pribadi', '2026-01-31 06:28:50'),
(18, 'Alight Motion Pro', 45000.00, 'bulanan', 17, 'Editing video tanpa watermark', '2026-01-31 06:28:50');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `keterangan` text,
  `kategori_id` int DEFAULT NULL,
  `tipe` enum('pemasukan','pengeluaran') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `tanggal`, `jumlah`, `keterangan`, `kategori_id`, `tipe`, `created_at`, `user_id`) VALUES
(1, '2026-01-29', 50000000.00, 'Bos telah gaji saya ', 1, 'pemasukan', '2026-01-30 02:06:58', NULL),
(2, '2026-01-30', 50000.00, 'Beli makan di restaurant', 3, 'pengeluaran', '2026-01-30 02:07:47', NULL),
(3, '2026-01-01', 50000000.00, 'Gaji Januari', 1, 'pemasukan', '2026-01-30 06:36:31', NULL),
(4, '2026-01-03', 750000.00, 'Belanja bulanan Alfamart', 7, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(5, '2026-01-04', 150000.00, 'Bayar listrik', 8, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(6, '2026-01-05', 200000.00, 'Bayar internet', 9, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(7, '2026-01-06', 300000.00, 'Nonton bioskop', 5, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(8, '2026-01-07', 2000000.00, 'Project freelance web', 10, 'pemasukan', '2026-01-30 06:36:31', NULL),
(9, '2026-01-08', 500000.00, 'Makan & nongkrong', 3, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(10, '2026-01-09', 1000000.00, 'Investasi saham', 6, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(11, '2026-01-10', 250000.00, 'Bensin motor', 4, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(12, '2026-01-11', 3000000.00, 'Bonus perusahaan', 2, 'pemasukan', '2026-01-30 06:36:31', NULL),
(13, '2026-01-12', 100000.00, 'Ngopi cantik', 3, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(14, '2026-01-13', 700000.00, 'Belanja Shopee', 7, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(15, '2026-01-14', 500000.00, 'Jual HP lama', 12, 'pemasukan', '2026-01-30 06:36:31', NULL),
(16, '2026-01-15', 120000.00, 'Makan siang', 3, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(17, '2026-01-16', 800000.00, 'Bayar listrik', 8, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(18, '2026-01-17', 150000.00, 'Parkir & tol', 4, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(19, '2026-01-18', 10000000.00, 'THR', 11, 'pemasukan', '2026-01-30 06:36:31', NULL),
(20, '2026-01-19', 400000.00, 'Hiburan karaoke', 5, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(21, '2026-01-20', 500000.00, 'Freelance desain', 10, 'pemasukan', '2026-01-30 06:36:31', NULL),
(22, '2026-01-21', 200000.00, 'Internet bulanan', 9, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(23, '2026-01-22', 350000.00, 'Belanja bulanan', 7, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(24, '2026-01-23', 180000.00, 'Makan malam', 3, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(25, '2026-01-24', 250000.00, 'Transportasi grab', 4, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(26, '2026-01-25', 600000.00, 'Investasi crypto', 6, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(27, '2026-01-26', 1500000.00, 'Freelance UI/UX', 10, 'pemasukan', '2026-01-30 06:36:31', NULL),
(28, '2026-01-27', 120000.00, 'Ngemil', 3, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(29, '2026-01-28', 400000.00, 'Belanja bulanan', 7, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(30, '2026-01-29', 200000.00, 'Hiburan game', 5, 'pengeluaran', '2026-01-30 06:36:31', NULL),
(31, '2026-01-30', 50000000.00, 'Gaji Februari', 1, 'pemasukan', '2026-01-30 06:36:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_pic` varchar(255) DEFAULT NULL,
  `role` enum('suami','istri','anak') NOT NULL DEFAULT 'suami',
  `nama_panggilan` varchar(50) DEFAULT 'User'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `profile_pic`, `role`, `nama_panggilan`) VALUES
(2, 'Sanjaya', 'scrypt:32768:8:1$MUonTd3wb5MPU403$307bef5de7d95714a3514c6b4222a705fb6227ab5cc9e56f1745e416731911484838d170028c61dcf7004ef312f5f5fd4557fc05360b7478778c862537c8b229', 'user_2.jpg', 'suami', 'Seorang Suami'),
(3, 'Ayu Rianti', 'scrypt:32768:8:1$cbe7eoQZ6HHVQKCi$1162b02f4a7d3e684e4f53c65ae11313e976913df40be5cc750c1107e714a3221c0d604c124842fddfe575787f72a491943093b1d08715a0f77f881c391ea8e9', NULL, 'istri', 'Ibu Negara'),
(4, 'AA Ayunda Putra', 'scrypt:32768:8:1$cbe7eoQZ6HHVQKCi$1162b02f4a7d3e684e4f53c65ae11313e976913df40be5cc750c1107e714a3221c0d604c124842fddfe575787f72a491943093b1d08715a0f77f881c391ea8e9', 'user_4.jpeg', 'anak', 'Kakak Yuda');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `budget`
--
ALTER TABLE `budget`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_kategori` (`kategori_id`);

--
-- Indexes for table `debts`
--
ALTER TABLE `debts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`),
  ADD KEY `fk_transaksi_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `budget`
--
ALTER TABLE `budget`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `debts`
--
ALTER TABLE `debts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `goals`
--
ALTER TABLE `goals`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `budget`
--
ALTER TABLE `budget`
  ADD CONSTRAINT `budget_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `fk_transaksi_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE SET NULL;
--
-- Database: `keuangan_rumah_tangga_db`
--
CREATE DATABASE IF NOT EXISTS `keuangan_rumah_tangga_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `keuangan_rumah_tangga_db`;

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `details` text,
  `ip_address` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `details`, `ip_address`, `created_at`) VALUES
(1, 1, 'UPLOAD_FOTO', 'Mengganti foto profil baru', '127.0.0.1', '2026-02-05 16:23:01'),
(2, 1, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-06 01:39:59'),
(3, 5, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-06 01:40:20'),
(4, 1, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-06 01:41:58'),
(5, 1, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-06 01:43:05'),
(6, 1, 'LOGIN', 'User berhasil masuk ke sistem', '127.0.0.1', '2026-02-06 01:43:12'),
(7, 1, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-06 01:52:18'),
(8, 5, 'LOGIN', 'User berhasil masuk ke sistem', '127.0.0.1', '2026-02-06 01:52:26'),
(9, 5, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-06 01:52:46'),
(10, 1, 'LOGIN', 'User berhasil masuk ke sistem', '127.0.0.1', '2026-02-06 01:52:51'),
(11, 1, 'LOGIN', 'User berhasil masuk ke sistem', '127.0.0.1', '2026-02-07 07:45:57'),
(12, 1, 'LOGOUT', 'User keluar dari sistem', '127.0.0.1', '2026-02-07 08:08:56'),
(13, 5, 'LOGIN', 'User berhasil masuk ke sistem', '127.0.0.1', '2026-02-07 08:09:02'),
(14, 1, 'LOGIN', 'User berhasil masuk ke sistem', '127.0.0.1', '2026-02-10 14:23:34'),
(15, 1, 'LOGOUT', 'User keluar dari sistem', NULL, '2026-02-10 14:38:42'),
(16, 1, 'HAPUS_TRANSAKSI', 'Menghapus data ID 50 senilai Rp 100.000', NULL, '2026-02-10 14:39:48');

-- --------------------------------------------------------

--
-- Table structure for table `aset`
--

CREATE TABLE `aset` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `nama_aset` varchar(100) NOT NULL,
  `kategori` enum('kendaraan','properti','emas','elektronik','investasi','tabungan_bank','lainnya') NOT NULL,
  `nilai_saat_ini` decimal(15,2) NOT NULL,
  `tanggal_beli` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `aset`
--

INSERT INTO `aset` (`id`, `user_id`, `nama_aset`, `kategori`, `nilai_saat_ini`, `tanggal_beli`) VALUES
(1, 5, 'Rumah Utama (Tipe 70)', 'properti', 850000000.00, '2015-06-20'),
(2, 5, 'Tanah Kavling Bogor', 'properti', 120000000.00, '2018-03-15'),
(3, 5, 'Toyota Innova Reborn', 'kendaraan', 280000000.00, '2020-01-10'),
(4, 5, 'Motor NMAX 155', 'kendaraan', 28000000.00, '2022-08-05'),
(5, 5, 'Saham BBCA (10 Lot)', 'investasi', 9500000.00, '2021-11-01'),
(6, 5, 'Saham TLKM (20 Lot)', 'investasi', 7800000.00, '2021-12-15'),
(7, 5, 'Reksadana Pasar Uang', 'investasi', 15000000.00, '2023-01-20'),
(8, 5, 'Laptop MacBook Pro M2', 'elektronik', 22000000.00, '2023-05-10'),
(9, 5, 'Jam Tangan Seiko', 'lainnya', 3500000.00, '2019-07-25'),
(10, 5, 'Tabungan Payroll Mandiri', 'tabungan_bank', 45000000.00, NULL),
(11, 6, 'Honda Scoopy Stylish', 'kendaraan', 18000000.00, '2021-04-12'),
(12, 6, 'Logam Mulia Antam 10gr', 'emas', 11500000.00, '2020-09-09'),
(13, 6, 'Logam Mulia Antam 5gr', 'emas', 5800000.00, '2021-02-14'),
(14, 6, 'Kalung Emas 10 Karat', 'emas', 4500000.00, '2019-12-25'),
(15, 6, 'Gelang Emas Putih', 'emas', 7200000.00, '2022-01-01'),
(16, 6, 'Deposito Bank BCA', 'tabungan_bank', 50000000.00, '2023-01-01'),
(17, 6, 'Arisan Keluarga (Pencairan)', 'lainnya', 5000000.00, '2024-01-10'),
(18, 6, 'iPhone 13 128GB', 'elektronik', 10500000.00, '2022-06-15'),
(19, 6, 'Mesin Cuci 2 Tabung', 'elektronik', 2500000.00, '2023-03-20'),
(20, 6, 'Kulkas 2 Pintu', 'elektronik', 4800000.00, '2021-11-20'),
(21, 7, 'Tabungan Junior (BJB)', 'tabungan_bank', 2500000.00, '2020-01-01'),
(22, 7, 'Celengan Ayam Jago', 'lainnya', 350000.00, '2023-01-01'),
(23, 7, 'Sepeda Polygon', 'kendaraan', 3500000.00, '2021-08-17'),
(24, 7, 'PlayStation 4 Slim', 'elektronik', 3000000.00, '2019-12-25'),
(25, 7, 'Laptop Asus ROG (Bekas)', 'elektronik', 8500000.00, '2022-07-10'),
(26, 7, 'HP Samsung Galaxy A54', 'elektronik', 5500000.00, '2023-09-01'),
(27, 7, 'Koleksi Hotwheels', 'lainnya', 1500000.00, '2022-05-05'),
(28, 7, 'Gitar Akustik Yamaha', 'lainnya', 1200000.00, '2021-03-20'),
(29, 7, 'Sepatu Futsal Specs', 'lainnya', 450000.00, '2023-11-10'),
(30, 7, 'Akun Game Mobile Legends (Estimasi)', 'investasi', 500000.00, '2020-06-01');

-- --------------------------------------------------------

--
-- Table structure for table `daftar_belanja`
--

CREATE TABLE `daftar_belanja` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `estimasi_harga` decimal(15,2) DEFAULT '0.00',
  `kategori_id` int DEFAULT NULL,
  `status` enum('pending','selesai') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `daftar_belanja`
--

INSERT INTO `daftar_belanja` (`id`, `user_id`, `nama_barang`, `estimasi_harga`, `kategori_id`, `status`, `created_at`) VALUES
(1, 6, 'Minyak Goreng 2L', 35000.00, 2, 'pending', '2026-02-04 13:38:25'),
(2, 6, 'Detergen Cair', 25000.00, 2, 'pending', '2026-02-04 13:38:25'),
(3, 6, 'Telur Ayam 1kg', 28000.00, 2, 'pending', '2026-02-04 13:38:25'),
(4, 6, 'Buah Naga 2kg', 40000.00, 2, 'pending', '2026-02-04 13:38:25');

-- --------------------------------------------------------

--
-- Table structure for table `financial_goals`
--

CREATE TABLE `financial_goals` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `nama_tujuan` varchar(100) NOT NULL,
  `target_nominal` decimal(15,2) NOT NULL,
  `terkumpul` decimal(15,2) DEFAULT '0.00',
  `ikon` varchar(50) DEFAULT 'bi-piggy-bank'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `financial_goals`
--

INSERT INTO `financial_goals` (`id`, `user_id`, `nama_tujuan`, `target_nominal`, `terkumpul`, `ikon`) VALUES
(1, 5, 'Ganti Mobil Keluarga (Innova)', 350000000.00, 75000000.00, 'bi-car-front-fill'),
(2, 5, 'Renovasi Garasi & Pagar', 25000000.00, 18500000.00, 'bi-house-heart-fill'),
(3, 5, 'Upgrade Laptop Kerja', 22000000.00, 5000000.00, 'bi-laptop-fill'),
(4, 5, 'Dana Darurat / Pensiun', 100000000.00, 35000000.00, 'bi-piggy-bank-fill'),
(5, 5, 'Beli HP Samsung Lipat', 18000000.00, 2000000.00, 'bi-phone-fill'),
(6, 6, 'Tabungan Umroh Sekeluarga', 120000000.00, 45000000.00, 'bi-airplane-engines-fill'),
(7, 6, 'Bikin Kitchen Set Dapur', 15000000.00, 12500000.00, 'bi-house-heart-fill'),
(8, 6, 'Liburan Akhir Tahun ke Bali', 20000000.00, 8000000.00, 'bi-airplane-engines-fill'),
(9, 6, 'Beli Mesin Cuci Front Loading', 7500000.00, 3000000.00, 'bi-house-heart-fill'),
(10, 6, 'Ganti Sofa Ruang Tamu', 5000000.00, 4800000.00, 'bi-piggy-bank-fill'),
(11, 7, 'Beli PlayStation 5', 9500000.00, 4200000.00, 'bi-laptop-fill'),
(12, 7, 'Rakit PC Gaming RTX', 18000000.00, 1500000.00, 'bi-laptop-fill'),
(13, 7, 'Beli Sepeda Listrik', 4500000.00, 1000000.00, 'bi-car-front-fill'),
(14, 7, 'Top Up Game / Skin Mahal', 500000.00, 450000.00, 'bi-phone-fill'),
(15, 7, 'Tiket Konser Musik', 2500000.00, 2500000.00, 'bi-piggy-bank-fill');

-- --------------------------------------------------------

--
-- Table structure for table `hutang`
--

CREATE TABLE `hutang` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `jenis` enum('hutang','piutang') NOT NULL,
  `nama_orang` varchar(100) NOT NULL,
  `nominal` decimal(15,2) NOT NULL,
  `dibayar` decimal(15,2) DEFAULT '0.00',
  `tanggal` date NOT NULL,
  `jatuh_tempo` date DEFAULT NULL,
  `keterangan` text,
  `status` enum('belum_lunas','lunas') DEFAULT 'belum_lunas'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `hutang`
--

INSERT INTO `hutang` (`id`, `user_id`, `jenis`, `nama_orang`, `nominal`, `dibayar`, `tanggal`, `jatuh_tempo`, `keterangan`, `status`) VALUES
(1, 5, 'hutang', 'Pak Anjay', 20000.00, 0.00, '2026-02-01', '2026-02-05', 'Untuk beli bensin', 'belum_lunas'),
(2, 5, 'hutang', 'Bengkel Pak Joko', 500000.00, 250000.00, '2026-02-01', '2026-02-15', 'Servis turun mesin motor', 'belum_lunas'),
(3, 5, 'hutang', 'Koperasi Kantor', 1500000.00, 1500000.00, '2026-02-02', '2026-02-25', 'Cicilan panci elektronik buat Ibu', 'lunas'),
(4, 5, 'hutang', 'Pak RT (Iuran)', 100000.00, 0.00, '2026-02-05', '2026-02-28', 'Talangan uang sampah & keamanan', 'belum_lunas'),
(5, 5, 'hutang', 'Teman Kantor (Dedi)', 200000.00, 200000.00, '2026-02-10', '2026-02-12', 'Pinjam uang makan siang ketinggalan dompet', 'lunas'),
(6, 5, 'hutang', 'Toko Material', 750000.00, 300000.00, '2026-02-12', '2026-02-28', 'Beli semen dan cat untuk pagar', 'belum_lunas'),
(7, 5, 'piutang', 'Mas Agus (Supir)', 300000.00, 100000.00, '2026-02-03', '2026-02-20', 'Kasbon buat bayar sekolah anak', 'belum_lunas'),
(8, 5, 'piutang', 'Pak Budi (Tetangga)', 50000.00, 50000.00, '2026-02-04', '2026-02-05', 'Pinjam beli rokok', 'lunas'),
(9, 5, 'piutang', 'Kantor (Reimburse)', 450000.00, 0.00, '2026-02-15', '2026-02-28', 'Uang bensin dinas luar kota', 'belum_lunas'),
(10, 5, 'piutang', 'Om Tono', 1000000.00, 500000.00, '2026-02-18', '2026-02-28', 'Pinjam modal dagang pulsa', 'belum_lunas'),
(11, 5, 'piutang', 'Panitia Masjid', 250000.00, 250000.00, '2026-02-20', '2026-02-22', 'Talangan beli konsumsi gotong royong', 'lunas'),
(12, 6, 'hutang', 'Bu Susi (Arisan)', 200000.00, 200000.00, '2026-02-01', '2026-02-05', 'Kurang bayar kocokan arisan', 'lunas'),
(13, 6, 'hutang', 'Warung Sayur Mbok Yem', 35000.00, 0.00, '2026-02-03', '2026-02-04', 'Kasbon beli ayam dan bumbu', 'belum_lunas'),
(14, 6, 'hutang', 'Toko Sembako Jaya', 150000.00, 75000.00, '2026-02-10', '2026-02-20', 'Ambil beras 10kg bayar setengah', 'belum_lunas'),
(15, 6, 'hutang', 'Ibu Kost Sebelah', 50000.00, 50000.00, '2026-02-14', '2026-02-15', 'Pinjam buat bayar kurir paket COD', 'lunas'),
(16, 6, 'hutang', 'Laundry Kiloan', 45000.00, 0.00, '2026-02-25', '2026-02-28', 'Cuci bedcover belum diambil', 'belum_lunas'),
(17, 6, 'piutang', 'Bu RT', 120000.00, 120000.00, '2026-02-02', '2026-02-10', 'Titip beli Tupperware promo', 'lunas'),
(18, 6, 'piutang', 'Mbak Yanti (ART)', 200000.00, 50000.00, '2026-02-05', '2026-02-28', 'Kasbon pulkam sebentar', 'belum_lunas'),
(19, 6, 'piutang', 'Tante Rina', 500000.00, 0.00, '2026-02-15', '2026-02-28', 'Pinjam buat tambahan beli makeup', 'belum_lunas'),
(20, 6, 'piutang', 'Tetangga Baru', 20000.00, 20000.00, '2026-02-18', '2026-02-19', 'Pinjam beli Galon Aqua', 'lunas'),
(21, 6, 'piutang', 'Jastip Makanan', 75000.00, 0.00, '2026-02-22', '2026-02-25', 'Talangin beli oleh-oleh', 'belum_lunas'),
(22, 7, 'hutang', 'Bendahara Kelas', 20000.00, 10000.00, '2026-02-02', '2026-02-28', 'Tunggakan uang kas kelas', 'belum_lunas'),
(23, 7, 'hutang', 'Kantin Sekolah', 15000.00, 0.00, '2026-02-05', '2026-02-06', 'Makan gorengan & es teh lupa bawa uang', 'belum_lunas'),
(24, 7, 'hutang', 'Teman (Andi)', 50000.00, 50000.00, '2026-02-12', '2026-02-14', 'Pinjam buat tiket nonton bioskop', 'lunas'),
(25, 7, 'hutang', 'Abang Warnet', 10000.00, 5000.00, '2026-02-20', '2026-02-25', 'Kurang bayar billing main game', 'belum_lunas'),
(26, 7, 'hutang', 'Photocopy Depan', 5000.00, 0.00, '2026-02-26', '2026-02-28', 'Print tugas makalah', 'belum_lunas'),
(27, 7, 'piutang', 'Budi', 30000.00, 0.00, '2026-02-03', '2026-02-10', 'Pinjam top up Diamond FF', 'belum_lunas'),
(28, 7, 'piutang', 'Siti', 10000.00, 10000.00, '2026-02-08', '2026-02-09', 'Pinjam buat ongkos angkot pulang', 'lunas'),
(29, 7, 'piutang', 'Doni', 25000.00, 15000.00, '2026-02-15', '2026-02-20', 'Gantiin uang iuran kelompok', 'belum_lunas'),
(30, 7, 'piutang', 'Eka', 5000.00, 0.00, '2026-02-22', '2026-02-23', 'Pinjam beli pulpen', 'belum_lunas'),
(31, 7, 'piutang', 'Fajar', 100000.00, 100000.00, '2026-02-01', '2026-02-28', 'Pinjam uang jajan bulanan habis', 'lunas');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL,
  `jenis` enum('pemasukan','pengeluaran') NOT NULL,
  `user_id` int DEFAULT NULL,
  `budget_limit` decimal(15,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`, `jenis`, `user_id`, `budget_limit`) VALUES
(1, 'Gaji', 'pemasukan', 5, 0.00),
(2, 'Belanja Sayur', 'pengeluaran', 6, 0.00),
(3, 'Listrik', 'pengeluaran', 5, 0.00),
(4, 'Bonus', 'pemasukan', 5, 0.00),
(5, 'Gaji Suami', 'pemasukan', 5, 0.00),
(6, 'Gaji Istri', 'pemasukan', 6, 0.00),
(7, 'Bonus Tahunan', 'pemasukan', 6, 0.00),
(8, 'THR', 'pemasukan', 5, 0.00),
(9, 'Freelance', 'pemasukan', 5, 0.00),
(10, 'Bisnis Online', 'pemasukan', 5, 0.00),
(11, 'Jual Barang Bekas', 'pemasukan', 5, 0.00),
(12, 'Dividen Investasi', 'pemasukan', 5, 0.00),
(13, 'Bunga Tabungan', 'pemasukan', 5, 0.00),
(14, 'Cashback', 'pemasukan', 1, 0.00),
(15, 'Hadiah Lomba', 'pemasukan', 6, 0.00),
(16, 'Uang Sewa Properti', 'pemasukan', 1, 0.00),
(17, 'Affiliate Marketing', 'pemasukan', 6, 0.00),
(18, 'YouTube Adsense', 'pemasukan', 6, 0.00),
(19, 'Refund Pembelian', 'pemasukan', 6, 0.00),
(20, 'Belanja Bulanan', 'pengeluaran', 6, 0.00),
(21, 'Belanja Sayur', 'pengeluaran', 5, 0.00),
(22, 'Listrik', 'pengeluaran', 5, 0.00),
(23, 'Air PDAM', 'pengeluaran', 5, 0.00),
(24, 'Internet', 'pengeluaran', 5, 0.00),
(25, 'Pulsa & Paket Data', 'pengeluaran', 5, 0.00),
(26, 'Gas LPG', 'pengeluaran', 1, 0.00),
(27, 'Iuran Sampah', 'pengeluaran', 1, 0.00),
(28, 'Iuran RT', 'pengeluaran', 1, 0.00),
(29, 'BPJS', 'pengeluaran', 1, 0.00),
(30, 'Asuransi', 'pengeluaran', 1, 0.00),
(31, 'Cicilan Rumah', 'pengeluaran', 1, 0.00),
(32, 'Cicilan Motor', 'pengeluaran', 1, 0.00),
(33, 'Cicilan Mobil', 'pengeluaran', 1, 0.00),
(34, 'Biaya Sekolah', 'pengeluaran', 1, 0.00),
(35, 'Uang Saku Anak', 'pengeluaran', 1, 0.00),
(36, 'Makan di Luar', 'pengeluaran', 1, 0.00),
(37, 'Ngopi', 'pengeluaran', 1, 0.00),
(38, 'Nonton Bioskop', 'pengeluaran', 1, 0.00),
(39, 'Langganan Netflix', 'pengeluaran', 1, 0.00),
(40, 'Langganan Spotify', 'pengeluaran', 1, 0.00),
(41, 'Liburan', 'pengeluaran', 1, 0.00),
(42, 'Jajan Anak', 'pengeluaran', 1, 0.00),
(43, 'Bensin', 'pengeluaran', 1, 0.00),
(44, 'Parkir', 'pengeluaran', 1, 0.00),
(45, 'Tol', 'pengeluaran', 6, 0.00),
(46, 'Servis Kendaraan', 'pengeluaran', 6, 0.00),
(47, 'Ganti Oli', 'pengeluaran', 6, 0.00),
(48, 'Obat-obatan', 'pengeluaran', 6, 0.00),
(49, 'Dokter', 'pengeluaran', 6, 0.00),
(50, 'Vitamin', 'pengeluaran', 6, 0.00),
(51, 'Tes Laboratorium', 'pengeluaran', 6, 0.00),
(52, 'Peralatan Dapur', 'pengeluaran', 6, 0.00),
(53, 'Perabot Rumah', 'pengeluaran', 6, 0.00),
(54, 'Renovasi Rumah', 'pengeluaran', 6, 0.00),
(55, 'Dekorasi', 'pengeluaran', 6, 0.00),
(56, 'Laundry', 'pengeluaran', 1, 0.00),
(57, 'Tabungan', 'pengeluaran', 1, 0.00),
(58, 'Dana Darurat', 'pengeluaran', 1, 0.00),
(59, 'Investasi Saham', 'pengeluaran', 1, 0.00),
(60, 'Investasi Reksadana', 'pengeluaran', 1, 0.00),
(61, 'Emas', 'pengeluaran', 1, 0.00),
(62, 'Donasi', 'pengeluaran', 1, 0.00),
(63, 'Zakat', 'pengeluaran', 1, 0.00),
(64, 'Kado', 'pengeluaran', 1, 0.00),
(65, 'Biaya Admin Bank', 'pengeluaran', 1, 0.00),
(66, 'Biaya Transfer', 'pengeluaran', 1, 0.00),
(67, 'Denda', 'pengeluaran', 1, 0.00),
(68, 'Keperluan Mendesak', 'pengeluaran', 5, 0.00),
(69, 'Uang Saku dari Orang Tua', 'pemasukan', 5, 0.00),
(70, 'Hadiah Ulang Tahun', 'pemasukan', 5, 0.00),
(71, 'Hadiah Prestasi Sekolah', 'pemasukan', 7, 0.00),
(72, 'Uang Lebaran', 'pemasukan', 7, 0.00),
(73, 'Tabungan dari Kakek Nenek', 'pemasukan', 1, 0.00),
(74, 'Jual Kerajinan Sekolah', 'pemasukan', 7, 0.00),
(75, 'Lomba Sekolah', 'pemasukan', 7, 0.00),
(76, 'Cashback Jajan', 'pemasukan', 7, 0.00),
(77, 'SPP Sekolah', 'pengeluaran', 6, 0.00),
(78, 'Buku & Alat Tulis', 'pengeluaran', 6, 0.00),
(79, 'Seragam Sekolah', 'pengeluaran', 6, 0.00),
(80, 'Les Privat', 'pengeluaran', 6, 0.00),
(81, 'Ekstrakurikuler', 'pengeluaran', 6, 0.00),
(82, 'Study Tour', 'pengeluaran', 6, 0.00),
(83, 'Ujian & Administrasi Sekolah', 'pengeluaran', 1, 0.00),
(84, 'Imunisasi', 'pengeluaran', 6, 0.00),
(85, 'Kontrol Dokter Anak', 'pengeluaran', 6, 0.00),
(86, 'Susu & Vitamin Anak', 'pengeluaran', 6, 0.00),
(87, 'Mainan', 'pengeluaran', 7, 0.00),
(88, 'Game Online', 'pengeluaran', 7, 0.00),
(89, 'Top Up Game', 'pengeluaran', 7, 0.00),
(90, 'Komik / Buku Cerita', 'pengeluaran', 7, 0.00),
(91, 'Main Playground', 'pengeluaran', 7, 0.00),
(92, 'Nonton Kartun', 'pengeluaran', 7, 0.00),
(93, 'Baju Anak', 'pengeluaran', 6, 0.00),
(94, 'Sepatu Anak', 'pengeluaran', 6, 0.00),
(95, 'Tas Sekolah', 'pengeluaran', 6, 0.00),
(96, 'Perlengkapan Bayi', 'pengeluaran', 6, 0.00),
(97, 'Tabungan Pendidikan Anak', 'pengeluaran', 1, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_bayar`
--

CREATE TABLE `riwayat_bayar` (
  `id` int NOT NULL,
  `hutang_id` int DEFAULT NULL,
  `tanggal_bayar` date NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `catatan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int NOT NULL,
  `tanggal` date NOT NULL,
  `kategori_id` int DEFAULT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `keterangan` text,
  `user_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_rutin` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `tanggal`, `kategori_id`, `jumlah`, `keterangan`, `user_id`, `created_at`, `is_rutin`) VALUES
(22, '2026-02-01', 1, 8000000.00, 'Gaji Bulan Februari', 5, '2026-02-04 03:48:14', 0),
(28, '2026-02-02', 2, 55000.00, 'Sayur Sop & Bakso', 6, '2026-02-04 03:48:14', 0),
(33, '2026-02-03', 6, 2000000.00, 'Gaji dari Suami', 6, '2026-02-04 05:06:32', 0),
(34, '2026-02-04', 2, 85000.00, 'Belanja Sayur & Lauk', 6, '2026-02-04 05:14:58', 0),
(35, '2026-02-04', 35, 20000.00, 'Jajan Sekolah', 7, '2026-02-04 05:14:58', 0),
(36, '2026-02-05', 22, 175000.00, 'Bayar Listrik', 5, '2026-02-04 05:14:58', 1),
(37, '2026-02-05', 23, 120000.00, 'Bayar Air PDAM', 6, '2026-02-04 05:14:58', 1),
(38, '2026-02-06', 43, 120000.00, 'Isi Bensin Motor', 5, '2026-02-04 05:14:58', 0),
(39, '2026-02-06', 78, 60000.00, 'Beli Buku Tulis', 7, '2026-02-04 05:14:58', 0),
(40, '2026-02-07', 20, 350000.00, 'Belanja Bulanan', 6, '2026-02-04 05:14:58', 1),
(41, '2026-02-07', 87, 90000.00, 'Mainan Anak', 7, '2026-02-04 05:14:58', 0),
(42, '2026-02-08', 48, 350000.00, 'Obat batuk', 5, '2026-02-04 05:14:58', 0),
(43, '2026-02-09', 37, 45000.00, 'Ngopi & Cemilan', 6, '2026-02-04 05:14:58', 0),
(44, '2026-02-09', 89, 75000.00, 'Top Up Game FF', 7, '2026-02-04 05:14:58', 0),
(45, '2026-02-10', 57, 500000.00, 'Tabungan Pendidikan Anak', 5, '2026-02-04 05:14:58', 1),
(46, '2026-02-11', 44, 30000.00, 'Parkir & Tol', 5, '2026-02-04 05:14:58', 0),
(47, '2026-02-11', 50, 85000.00, 'Vitamin Anak', 6, '2026-02-04 05:14:58', 0),
(48, '2026-02-12', 94, 250000.00, 'Sepatu Anak Baru', 6, '2026-02-04 05:14:58', 0),
(49, '2026-02-13', 36, 150000.00, 'Makan di Luar Kota\r\n', 6, '2026-02-04 05:14:58', 0),
(50, '2026-02-13', 75, 100000.00, 'Hadiah Prestasi Sekolah', 7, '2026-02-04 05:14:58', 0),
(51, '2026-02-14', 37, 75000.00, 'Ngopi Berdua', 6, '2026-02-04 05:14:58', 0),
(52, '2026-02-15', 46, 200000.00, 'Servis Motor', 5, '2026-02-04 05:14:58', 0),
(53, '2026-02-16', 77, 150000.00, 'Bayar SPP Sekolah', 6, '2026-02-04 05:14:58', 1),
(54, '2026-02-17', 43, 100000.00, 'Isi Bensin', 5, '2026-02-04 05:14:58', 0),
(55, '2026-02-18', 39, 100000.00, 'Langganan Netflix Bulanan', 6, '2026-02-04 05:14:58', 1),
(56, '2026-02-19', 78, 50000.00, 'Alat Tulis Tambahan', 7, '2026-02-04 05:14:58', 0),
(57, '2026-02-20', 11, 300000.00, 'Jual Batu Giok bekas', 6, '2026-02-04 05:14:58', 0),
(58, '2026-02-21', 89, 50000.00, 'Top Up Game FF', 7, '2026-02-04 05:14:58', 0),
(59, '2026-02-22', 60, 200000.00, 'Investasi Reksadana', 5, '2026-02-04 05:14:58', 1),
(60, '2026-02-23', 2, 70000.00, 'Belanja Sayur', 6, '2026-02-04 05:14:58', 0),
(61, '2026-02-24', 47, 40000.00, 'Ganti Oli Motor', 5, '2026-02-04 05:14:58', 0),
(62, '2026-02-25', 26, 120000.00, 'beli gas', 6, '2026-02-04 05:14:58', 0),
(64, '2026-02-27', 43, 110000.00, 'Isi Bensin', 5, '2026-02-04 05:14:58', 0),
(65, '2026-02-28', 24, 400000.00, 'Bayar WIFI', 6, '2026-02-04 05:14:58', 1),
(66, '2026-02-04', 46, 200000.00, 'Servis Motor (Salinan)', 5, '2026-02-04 08:21:09', 0),
(67, '2026-02-26', 71, 500000.00, 'Hadiah Juara Kelas', 7, '2026-02-04 13:29:27', 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `role` enum('admin','kepala_keluarga','anggota') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `foto_profil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `role`, `created_at`, `foto_profil`) VALUES
(1, 'admin', 'scrypt:32768:8:1$4MktbNxkfBMzH7nL$4455862d1b44830d1c0eccbbe4c69df24dfea32fa7ea1ed5c09c731ddff2b98473c494c6f56648324f4a355e3b0dd28ae4bab6135a3e1b2dbcb04c1e55eeef48', 'Super Admin', 'admin', '2026-02-04 03:27:48', 'user_1_admin.jpg'),
(5, 'ayah', 'scrypt:32768:8:1$ELOQ9ZSSaKIZteSb$a4132b7fa32572442a60b407af7cc52840cd59bfafd223d04a4dc3a75167bd5870423f4c2d5c56b0784e64a3ba96391a544e92437023b8667a8ca7d2b5b60c3f', 'Bapak Sanjaya', 'kepala_keluarga', '2026-02-04 03:46:25', 'user_5_jayy.jpeg'),
(6, 'ibu', 'scrypt:32768:8:1$ELOQ9ZSSaKIZteSb$a4132b7fa32572442a60b407af7cc52840cd59bfafd223d04a4dc3a75167bd5870423f4c2d5c56b0784e64a3ba96391a544e92437023b8667a8ca7d2b5b60c3f', 'Ibu Dea', 'anggota', '2026-02-04 03:46:25', 'user_6_5.jpg'),
(7, 'anak', 'scrypt:32768:8:1$ELOQ9ZSSaKIZteSb$a4132b7fa32572442a60b407af7cc52840cd59bfafd223d04a4dc3a75167bd5870423f4c2d5c56b0784e64a3ba96391a544e92437023b8667a8ca7d2b5b60c3f', 'Aa Ayunda Putra', 'anggota', '2026-02-04 03:46:25', 'user_7_yuda.jpeg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `aset`
--
ALTER TABLE `aset`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `daftar_belanja`
--
ALTER TABLE `daftar_belanja`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Indexes for table `financial_goals`
--
ALTER TABLE `financial_goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `hutang`
--
ALTER TABLE `hutang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_kategori_users` (`user_id`);

--
-- Indexes for table `riwayat_bayar`
--
ALTER TABLE `riwayat_bayar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hutang_id` (`hutang_id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `aset`
--
ALTER TABLE `aset`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `daftar_belanja`
--
ALTER TABLE `daftar_belanja`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `financial_goals`
--
ALTER TABLE `financial_goals`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `hutang`
--
ALTER TABLE `hutang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `riwayat_bayar`
--
ALTER TABLE `riwayat_bayar`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `aset`
--
ALTER TABLE `aset`
  ADD CONSTRAINT `aset_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `daftar_belanja`
--
ALTER TABLE `daftar_belanja`
  ADD CONSTRAINT `daftar_belanja_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daftar_belanja_ibfk_2` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `financial_goals`
--
ALTER TABLE `financial_goals`
  ADD CONSTRAINT `financial_goals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hutang`
--
ALTER TABLE `hutang`
  ADD CONSTRAINT `hutang_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kategori`
--
ALTER TABLE `kategori`
  ADD CONSTRAINT `fk_kategori_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `riwayat_bayar`
--
ALTER TABLE `riwayat_bayar`
  ADD CONSTRAINT `riwayat_bayar_ibfk_1` FOREIGN KEY (`hutang_id`) REFERENCES `hutang` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
--
-- Database: `mahasiswa_db`
--
CREATE DATABASE IF NOT EXISTS `mahasiswa_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `mahasiswa_db`;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int NOT NULL,
  `nim` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `jurusan` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `semester` int NOT NULL,
  `ipk` decimal(3,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `nim`, `nama`, `jurusan`, `semester`, `ipk`, `created_at`) VALUES
(1, '230511039', 'Sanjaya', 'Teknik Informatika', 5, 3.75, '2025-12-27 01:52:53'),
(2, '230511044', 'Diva Baihaqi', 'Sistem Informasi', 5, 3.50, '2025-12-27 01:52:53'),
(3, '230511053', 'Hafiz Naufal', 'Teknik Elektro', 5, 3.25, '2025-12-27 01:52:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Database: `rs_ciremai_db`
--
CREATE DATABASE IF NOT EXISTS `rs_ciremai_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `rs_ciremai_db`;

-- --------------------------------------------------------

--
-- Table structure for table `detail_resep`
--

CREATE TABLE `detail_resep` (
  `id_detail` int NOT NULL,
  `id_rekam_medis` int DEFAULT NULL,
  `id_obat` int DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `dosis` varchar(50) DEFAULT NULL,
  `subtotal_harga` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id_dokter` int NOT NULL,
  `id_poli` int DEFAULT NULL,
  `nama_dokter` varchar(100) NOT NULL,
  `no_telp` varchar(15) DEFAULT NULL,
  `jadwal_praktek` varchar(100) DEFAULT NULL,
  `tarif_jasa` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id_dokter`, `id_poli`, `nama_dokter`, `no_telp`, `jadwal_praktek`, `tarif_jasa`) VALUES
(1, 1, 'dr. Budi Santoso', NULL, NULL, 150000.00),
(2, 2, 'drg. Siti Aminah', NULL, NULL, 200000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kamar`
--

CREATE TABLE `kamar` (
  `id_kamar` int NOT NULL,
  `nama_kamar` varchar(50) DEFAULT NULL,
  `kelas` enum('VVIP','VIP','Kelas 1','Kelas 2','Kelas 3') DEFAULT NULL,
  `status` enum('Kosong','Terisi') DEFAULT 'Kosong',
  `harga_per_malam` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kamar`
--

INSERT INTO `kamar` (`id_kamar`, `nama_kamar`, `kelas`, `status`, `harga_per_malam`) VALUES
(1, 'Mawar 01', 'Kelas 1', 'Kosong', 500000.00),
(2, 'Melati 02', 'Kelas 3', 'Kosong', 150000.00),
(3, 'Anggrek VIP', 'VIP', 'Kosong', 1000000.00);

-- --------------------------------------------------------

--
-- Table structure for table `layanan_lab`
--

CREATE TABLE `layanan_lab` (
  `id_layanan_lab` int NOT NULL,
  `nama_layanan` varchar(100) DEFAULT NULL,
  `kategori` enum('Patologi','Radiologi','Jantung') DEFAULT NULL,
  `harga` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `layanan_lab`
--

INSERT INTO `layanan_lab` (`id_layanan_lab`, `nama_layanan`, `kategori`, `harga`) VALUES
(1, 'Darah Lengkap (CBC)', 'Patologi', 75000.00),
(2, 'Urine Lengkap', 'Patologi', 45000.00),
(3, 'Rontgen Thorax (Dada)', 'Radiologi', 120000.00),
(4, 'EKG (Jantung)', 'Jantung', 100000.00),
(5, 'Tes Gula Darah', 'Patologi', 25000.00);

-- --------------------------------------------------------

--
-- Table structure for table `obat`
--

CREATE TABLE `obat` (
  `id_obat` int NOT NULL,
  `nama_obat` varchar(100) NOT NULL,
  `jenis_obat` varchar(50) DEFAULT NULL,
  `stok` int DEFAULT '0',
  `harga_satuan` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `obat`
--

INSERT INTO `obat` (`id_obat`, `nama_obat`, `jenis_obat`, `stok`, `harga_satuan`) VALUES
(1, 'Paracetamol 500mg', 'Tablet', 100, 5000.00),
(2, 'Amoxicillin', 'Kapsul', 50, 10000.00),
(3, 'Vitamin C', 'Tablet', 200, 2000.00);

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `id_pasien` int NOT NULL,
  `nama_pasien` varchar(100) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `alamat` text,
  `no_telp` varchar(15) DEFAULT NULL,
  `tgl_daftar` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`id_pasien`, `nama_pasien`, `nik`, `tanggal_lahir`, `jenis_kelamin`, `alamat`, `no_telp`, `tgl_daftar`) VALUES
(1, 'Ahmad Yusuf', '3209123456780001', NULL, 'L', 'Jl. Ciremai No. 10 Cirebon', NULL, '2026-02-03 12:18:21');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int NOT NULL,
  `id_pendaftaran` varchar(20) DEFAULT NULL,
  `tgl_bayar` datetime DEFAULT CURRENT_TIMESTAMP,
  `total_biaya_jasa` decimal(10,2) DEFAULT NULL,
  `total_biaya_obat` decimal(10,2) DEFAULT NULL,
  `total_akhir` decimal(10,2) DEFAULT NULL,
  `metode_bayar` enum('Tunai','Debit','Kredit','Asuransi/BPJS') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pembelian_obat`
--

CREATE TABLE `pembelian_obat` (
  `id_pembelian` int NOT NULL,
  `id_supplier` int DEFAULT NULL,
  `id_obat` int DEFAULT NULL,
  `tgl_beli` date DEFAULT NULL,
  `jumlah_beli` int DEFAULT NULL,
  `harga_beli_satuan` decimal(10,2) DEFAULT NULL,
  `total_beli` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembelian_obat`
--

INSERT INTO `pembelian_obat` (`id_pembelian`, `id_supplier`, `id_obat`, `tgl_beli`, `jumlah_beli`, `harga_beli_satuan`, `total_beli`) VALUES
(1, 1, 1, '2023-12-01', 500, 3000.00, 1500000.00),
(2, 2, 2, '2023-12-05', 100, 8000.00, 800000.00);

-- --------------------------------------------------------

--
-- Table structure for table `pemeriksaan_lab`
--

CREATE TABLE `pemeriksaan_lab` (
  `id_periksa_lab` int NOT NULL,
  `id_pendaftaran` varchar(20) DEFAULT NULL,
  `id_layanan_lab` int DEFAULT NULL,
  `tgl_periksa` datetime DEFAULT CURRENT_TIMESTAMP,
  `hasil_analisa` text,
  `penanggung_jawab` varchar(100) DEFAULT NULL,
  `biaya_lab` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `id_pendaftaran` varchar(20) NOT NULL,
  `id_pasien` int DEFAULT NULL,
  `id_dokter` int DEFAULT NULL,
  `tgl_kunjungan` datetime DEFAULT CURRENT_TIMESTAMP,
  `jenis_layanan` enum('Rawat Jalan','Rawat Inap','IGD') DEFAULT NULL,
  `status_antrian` enum('Menunggu','Diperiksa','Selesai','Batal') DEFAULT 'Menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`id_pendaftaran`, `id_pasien`, `id_dokter`, `tgl_kunjungan`, `jenis_layanan`, `status_antrian`) VALUES
('REG-20240101-001', 1, 1, '2026-02-03 12:18:21', 'Rawat Jalan', 'Menunggu');

-- --------------------------------------------------------

--
-- Table structure for table `poli`
--

CREATE TABLE `poli` (
  `id_poli` int NOT NULL,
  `nama_poli` varchar(50) NOT NULL,
  `lokasi_gedung` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `poli`
--

INSERT INTO `poli` (`id_poli`, `nama_poli`, `lokasi_gedung`) VALUES
(1, 'Poli Umum', 'Gedung A Lt.1'),
(2, 'Poli Gigi', 'Gedung A Lt.2'),
(3, 'Poli Kandungan', 'Gedung B Lt.1');

-- --------------------------------------------------------

--
-- Table structure for table `rawat_inap`
--

CREATE TABLE `rawat_inap` (
  `id_rawat_inap` int NOT NULL,
  `id_pendaftaran` varchar(20) DEFAULT NULL,
  `id_kamar` int DEFAULT NULL,
  `tgl_masuk` datetime DEFAULT NULL,
  `tgl_keluar` datetime DEFAULT NULL,
  `total_hari` int DEFAULT NULL,
  `total_biaya_kamar` decimal(10,2) DEFAULT NULL,
  `status_pulang` enum('Sembuh','Rujuk','Meninggal','Pulang Paksa') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rekam_medis`
--

CREATE TABLE `rekam_medis` (
  `id_rekam_medis` int NOT NULL,
  `id_pendaftaran` varchar(20) DEFAULT NULL,
  `tgl_periksa` datetime DEFAULT CURRENT_TIMESTAMP,
  `keluhan_pasien` text,
  `diagnosa_dokter` text,
  `tindakan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int NOT NULL,
  `nama_supplier` varchar(100) DEFAULT NULL,
  `alamat` text,
  `no_telp` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `nama_supplier`, `alamat`, `no_telp`) VALUES
(1, 'PT. Kimia Farma Trading', 'Jl. Industri No. 5 Jakarta', '021-123456'),
(2, 'CV. Sehat Sentosa', 'Jl. Tuparev Cirebon', '0231-987654');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_resep`
--
ALTER TABLE `detail_resep`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_rekam_medis` (`id_rekam_medis`),
  ADD KEY `id_obat` (`id_obat`);

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id_dokter`),
  ADD KEY `id_poli` (`id_poli`);

--
-- Indexes for table `kamar`
--
ALTER TABLE `kamar`
  ADD PRIMARY KEY (`id_kamar`);

--
-- Indexes for table `layanan_lab`
--
ALTER TABLE `layanan_lab`
  ADD PRIMARY KEY (`id_layanan_lab`);

--
-- Indexes for table `obat`
--
ALTER TABLE `obat`
  ADD PRIMARY KEY (`id_obat`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`id_pasien`),
  ADD UNIQUE KEY `nik` (`nik`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_pendaftaran` (`id_pendaftaran`);

--
-- Indexes for table `pembelian_obat`
--
ALTER TABLE `pembelian_obat`
  ADD PRIMARY KEY (`id_pembelian`),
  ADD KEY `id_supplier` (`id_supplier`),
  ADD KEY `id_obat` (`id_obat`);

--
-- Indexes for table `pemeriksaan_lab`
--
ALTER TABLE `pemeriksaan_lab`
  ADD PRIMARY KEY (`id_periksa_lab`),
  ADD KEY `id_pendaftaran` (`id_pendaftaran`),
  ADD KEY `id_layanan_lab` (`id_layanan_lab`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id_pendaftaran`),
  ADD KEY `id_pasien` (`id_pasien`),
  ADD KEY `id_dokter` (`id_dokter`);

--
-- Indexes for table `poli`
--
ALTER TABLE `poli`
  ADD PRIMARY KEY (`id_poli`);

--
-- Indexes for table `rawat_inap`
--
ALTER TABLE `rawat_inap`
  ADD PRIMARY KEY (`id_rawat_inap`),
  ADD KEY `id_pendaftaran` (`id_pendaftaran`),
  ADD KEY `id_kamar` (`id_kamar`);

--
-- Indexes for table `rekam_medis`
--
ALTER TABLE `rekam_medis`
  ADD PRIMARY KEY (`id_rekam_medis`),
  ADD KEY `id_pendaftaran` (`id_pendaftaran`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_resep`
--
ALTER TABLE `detail_resep`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id_dokter` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `kamar`
--
ALTER TABLE `kamar`
  MODIFY `id_kamar` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `layanan_lab`
--
ALTER TABLE `layanan_lab`
  MODIFY `id_layanan_lab` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `obat`
--
ALTER TABLE `obat`
  MODIFY `id_obat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pasien`
--
ALTER TABLE `pasien`
  MODIFY `id_pasien` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pembelian_obat`
--
ALTER TABLE `pembelian_obat`
  MODIFY `id_pembelian` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pemeriksaan_lab`
--
ALTER TABLE `pemeriksaan_lab`
  MODIFY `id_periksa_lab` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `poli`
--
ALTER TABLE `poli`
  MODIFY `id_poli` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `rawat_inap`
--
ALTER TABLE `rawat_inap`
  MODIFY `id_rawat_inap` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `rekam_medis`
--
ALTER TABLE `rekam_medis`
  MODIFY `id_rekam_medis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_resep`
--
ALTER TABLE `detail_resep`
  ADD CONSTRAINT `detail_resep_ibfk_1` FOREIGN KEY (`id_rekam_medis`) REFERENCES `rekam_medis` (`id_rekam_medis`),
  ADD CONSTRAINT `detail_resep_ibfk_2` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id_obat`);

--
-- Constraints for table `dokter`
--
ALTER TABLE `dokter`
  ADD CONSTRAINT `dokter_ibfk_1` FOREIGN KEY (`id_poli`) REFERENCES `poli` (`id_poli`) ON DELETE SET NULL;

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`);

--
-- Constraints for table `pembelian_obat`
--
ALTER TABLE `pembelian_obat`
  ADD CONSTRAINT `pembelian_obat_ibfk_1` FOREIGN KEY (`id_supplier`) REFERENCES `supplier` (`id_supplier`),
  ADD CONSTRAINT `pembelian_obat_ibfk_2` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id_obat`);

--
-- Constraints for table `pemeriksaan_lab`
--
ALTER TABLE `pemeriksaan_lab`
  ADD CONSTRAINT `pemeriksaan_lab_ibfk_1` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`),
  ADD CONSTRAINT `pemeriksaan_lab_ibfk_2` FOREIGN KEY (`id_layanan_lab`) REFERENCES `layanan_lab` (`id_layanan_lab`);

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `pendaftaran_ibfk_1` FOREIGN KEY (`id_pasien`) REFERENCES `pasien` (`id_pasien`),
  ADD CONSTRAINT `pendaftaran_ibfk_2` FOREIGN KEY (`id_dokter`) REFERENCES `dokter` (`id_dokter`);

--
-- Constraints for table `rawat_inap`
--
ALTER TABLE `rawat_inap`
  ADD CONSTRAINT `rawat_inap_ibfk_1` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`),
  ADD CONSTRAINT `rawat_inap_ibfk_2` FOREIGN KEY (`id_kamar`) REFERENCES `kamar` (`id_kamar`);

--
-- Constraints for table `rekam_medis`
--
ALTER TABLE `rekam_medis`
  ADD CONSTRAINT `rekam_medis_ibfk_1` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`);
--
-- Database: `sman1_kapetakan_db`
--
CREATE DATABASE IF NOT EXISTS `sman1_kapetakan_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `sman1_kapetakan_db`;

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id_absensi` int NOT NULL,
  `id_siswa` int NOT NULL,
  `id_kelas` int NOT NULL,
  `tanggal` date NOT NULL,
  `status_kehadiran` enum('Hadir','Sakit','Izin','Alpha') NOT NULL,
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id_absensi`, `id_siswa`, `id_kelas`, `tanggal`, `status_kehadiran`, `keterangan`) VALUES
(1, 6, 3, '2026-02-01', 'Hadir', NULL),
(2, 6, 3, '2026-02-02', 'Sakit', 'Demam'),
(3, 1, 1, '2026-02-01', 'Alpha', 'Tanpa Keterangan'),
(4, 13, 5, '2026-02-01', 'Izin', 'Lomba Olimpiade');

-- --------------------------------------------------------

--
-- Table structure for table `anggota_ekskul`
--

CREATE TABLE `anggota_ekskul` (
  `id_anggota` int NOT NULL,
  `id_siswa` int DEFAULT NULL,
  `id_ekskul` int DEFAULT NULL,
  `jabatan` enum('Anggota','Ketua','Sekretaris','Bendahara') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `anggota_ekskul`
--

INSERT INTO `anggota_ekskul` (`id_anggota`, `id_siswa`, `id_ekskul`, `jabatan`) VALUES
(13, 6, 5, 'Ketua'),
(14, 6, 2, 'Anggota'),
(15, 13, 1, 'Bendahara'),
(16, 14, 2, 'Ketua');

-- --------------------------------------------------------

--
-- Table structure for table `catatan_bk`
--

CREATE TABLE `catatan_bk` (
  `id_kasus` int NOT NULL,
  `id_siswa` int DEFAULT NULL,
  `id_pelanggaran` int DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `tindakan_diambil` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `catatan_bk`
--

INSERT INTO `catatan_bk` (`id_kasus`, `id_siswa`, `id_pelanggaran`, `tanggal`, `tindakan_diambil`) VALUES
(1, 1, 1, '2026-02-01', 'Ditegur lisan oleh piket'),
(2, 1, 3, '2026-02-05', 'Panggilan Orang Tua I'),
(3, 9, 4, '2026-02-03', 'Skorsing 3 Hari');

-- --------------------------------------------------------

--
-- Table structure for table `ekstrakurikuler`
--

CREATE TABLE `ekstrakurikuler` (
  `id_ekskul` int NOT NULL,
  `nama_ekskul` varchar(50) DEFAULT NULL,
  `id_pembina` int DEFAULT NULL,
  `hari_latihan` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ekstrakurikuler`
--

INSERT INTO `ekstrakurikuler` (`id_ekskul`, `nama_ekskul`, `id_pembina`, `hari_latihan`) VALUES
(1, 'Paskibra', 7, 'Sabtu'),
(2, 'Basket', 7, 'Minggu'),
(3, 'Pramuka', 5, 'Jumat'),
(4, 'Rohis', 1, 'Jumat'),
(5, 'Computer Club', 3, 'Kamis');

-- --------------------------------------------------------

--
-- Table structure for table `guru`
--

CREATE TABLE `guru` (
  `id_guru` int NOT NULL,
  `nip` varchar(18) NOT NULL COMMENT 'Nomor Induk Pegawai',
  `nama_lengkap` varchar(100) NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `alamat` text,
  `no_telepon` varchar(15) DEFAULT NULL,
  `status_aktif` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `guru`
--

INSERT INTO `guru` (`id_guru`, `nip`, `nama_lengkap`, `jenis_kelamin`, `alamat`, `no_telepon`, `status_aktif`) VALUES
(1, '198001012005011001', 'Drs. Budi Santoso, M.Pd', 'L', 'Jl. Raya Kapetakan No. 1', '081234567890', 1),
(2, '198205052008012002', 'Siti Aminah, S.Pd', 'P', 'Jl. Cirebon Raya No. 12', '081234567891', 1),
(3, '198503102010011003', 'Agus Setiawan, S.Kom', 'L', 'Jl. Pegangsaan Timur No. 5', '081234567892', 1),
(4, '199007202015012004', 'Rina Kartika, S.Si', 'P', 'Jl. Melati No. 8', '081234567893', 1),
(5, '198811112012011005', 'Joko Anwar, S.Pd', 'L', 'Jl. Mawar No. 3', '081234567894', 1),
(6, '199201012019012006', 'Dewi Lestari, S.Pd', 'P', 'Jl. Anggrek No. 4', '081234567895', 1),
(7, '197909092000011007', 'Bambang Pamungkas, S.Or', 'L', 'Jl. Stadion No. 10', '081234567896', 1),
(8, '198304042009012008', 'Sri Wahyuni, M.Hum', 'P', 'Jl. Pahlawan No. 45', '081234567897', 1),
(9, '199505052020011009', 'Doni Pratama, S.T', 'L', 'Jl. Teknologi No. 99', '081234567898', 1),
(10, '198606062011012010', 'Ratna Sari, S.Pd', 'P', 'Jl. Pendidikan No. 1', '081234567899', 1);

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_pelajaran`
--

CREATE TABLE `jadwal_pelajaran` (
  `id_jadwal` int NOT NULL,
  `id_ta` int NOT NULL,
  `id_kelas` int NOT NULL,
  `id_mapel` int NOT NULL,
  `id_guru` int NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat') NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jadwal_pelajaran`
--

INSERT INTO `jadwal_pelajaran` (`id_jadwal`, `id_ta`, `id_kelas`, `id_mapel`, `id_guru`, `hari`, `jam_mulai`, `jam_selesai`) VALUES
(1, 2, 1, 1, 1, 'Senin', '07:00:00', '08:30:00'),
(2, 2, 1, 2, 2, 'Senin', '08:30:00', '10:00:00'),
(3, 2, 3, 4, 4, 'Selasa', '07:00:00', '09:00:00'),
(4, 2, 3, 10, 3, 'Rabu', '09:00:00', '11:00:00'),
(5, 2, 6, 7, 8, 'Kamis', '07:00:00', '09:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_pembayaran`
--

CREATE TABLE `jenis_pembayaran` (
  `id_jenis` int NOT NULL,
  `nama_pembayaran` varchar(50) DEFAULT NULL,
  `nominal` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_pembayaran`
--

INSERT INTO `jenis_pembayaran` (`id_jenis`, `nama_pembayaran`, `nominal`) VALUES
(1, 'SPP Bulanan', 150000.00),
(2, 'Uang Gedung', 2500000.00),
(3, 'Seragam Sekolah', 850000.00),
(4, 'Uang Kegiatan OSIS', 100000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int NOT NULL,
  `nama_kelas` varchar(20) NOT NULL COMMENT 'Contoh: X-MIPA-1',
  `tingkat` enum('X','XI','XII') NOT NULL,
  `jurusan` enum('MIPA','IPS','Bahasa') NOT NULL,
  `id_wali_kelas` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`, `tingkat`, `jurusan`, `id_wali_kelas`) VALUES
(1, 'X-MIPA-1', 'X', 'MIPA', 1),
(2, 'X-IPS-1', 'X', 'IPS', 2),
(3, 'XI-MIPA-1', 'XI', 'MIPA', 3),
(4, 'XI-IPS-1', 'XI', 'IPS', 4),
(5, 'XII-MIPA-1', 'XII', 'MIPA', 5),
(6, 'XII-IPS-1', 'XII', 'IPS', 8);

-- --------------------------------------------------------

--
-- Table structure for table `mata_pelajaran`
--

CREATE TABLE `mata_pelajaran` (
  `id_mapel` int NOT NULL,
  `kode_mapel` varchar(10) NOT NULL,
  `nama_mapel` varchar(50) NOT NULL,
  `kk_minimal` int DEFAULT '75' COMMENT 'Kriteria Ketuntasan Minimal',
  `kelompok` enum('Wajib','Peminatan MIPA','Peminatan IPS','Mulok') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mata_pelajaran`
--

INSERT INTO `mata_pelajaran` (`id_mapel`, `kode_mapel`, `nama_mapel`, `kk_minimal`, `kelompok`) VALUES
(1, 'MAT-W', 'Matematika Wajib', 75, 'Wajib'),
(2, 'BIN-W', 'Bahasa Indonesia', 78, 'Wajib'),
(3, 'BIG-W', 'Bahasa Inggris', 75, 'Wajib'),
(4, 'FIS-P', 'Fisika', 70, 'Peminatan MIPA'),
(5, 'BIO-P', 'Biologi', 75, 'Peminatan MIPA'),
(6, 'KIM-P', 'Kimia', 70, 'Peminatan MIPA'),
(7, 'EKO-S', 'Ekonomi', 75, 'Peminatan IPS'),
(8, 'GEO-S', 'Geografi', 75, 'Peminatan IPS'),
(9, 'SOS-S', 'Sosiologi', 78, 'Peminatan IPS'),
(10, 'TIK-M', 'Informatika', 75, 'Mulok');

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` int NOT NULL,
  `id_siswa` int NOT NULL,
  `id_mapel` int NOT NULL,
  `id_ta` int NOT NULL,
  `id_guru` int NOT NULL COMMENT 'Guru yang memberi nilai',
  `jenis_nilai` enum('Tugas','UTS','UAS','Praktikum') NOT NULL,
  `nilai` decimal(5,2) NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id_nilai`, `id_siswa`, `id_mapel`, `id_ta`, `id_guru`, `jenis_nilai`, `nilai`, `keterangan`, `created_at`) VALUES
(1, 6, 4, 2, 4, 'Tugas', 85.50, 'Tugas Hukum Newton', '2026-02-03 04:01:56'),
(2, 6, 4, 2, 4, 'UTS', 90.00, 'Ujian Tengah Semester Fisika', '2026-02-03 04:01:56'),
(3, 6, 10, 2, 3, 'Praktikum', 95.00, 'Praktikum Jaringan Komputer', '2026-02-03 04:01:56'),
(4, 6, 1, 2, 1, 'UAS', 88.00, 'Matematika Wajib', '2026-02-03 04:01:56'),
(5, 1, 1, 2, 1, 'Tugas', 70.00, 'Remedial', '2026-02-03 04:02:16'),
(6, 1, 2, 2, 2, 'UTS', 80.00, 'Puisi', '2026-02-03 04:02:16'),
(7, 13, 1, 2, 1, 'UAS', 98.00, 'Sempurna', '2026-02-03 04:02:16'),
(8, 13, 5, 2, 6, 'Praktikum', 96.00, 'Bedah Kodok', '2026-02-03 04:02:16');

-- --------------------------------------------------------

--
-- Table structure for table `orang_tua`
--

CREATE TABLE `orang_tua` (
  `id_ortu` int NOT NULL,
  `id_siswa` int DEFAULT NULL,
  `nama_ayah` varchar(100) DEFAULT NULL,
  `pekerjaan_ayah` varchar(50) DEFAULT NULL,
  `nama_ibu` varchar(100) DEFAULT NULL,
  `pekerjaan_ibu` varchar(50) DEFAULT NULL,
  `no_hp_ortu` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orang_tua`
--

INSERT INTO `orang_tua` (`id_ortu`, `id_siswa`, `nama_ayah`, `pekerjaan_ayah`, `nama_ibu`, `pekerjaan_ibu`, `no_hp_ortu`) VALUES
(1, 6, 'Bapak Sanjaya', 'Wiraswasta', 'Ibu Sanjaya', 'Ibu Rumah Tangga', '08111111111'),
(2, 1, 'Bapak Dani', 'Nelayan', 'Ibu Dani', 'Pedagang', '08222222222'),
(3, 13, 'Bapak Ayunda', 'Direktur', 'Ibu Ayunda', 'Dosen', '08333333333');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggaran`
--

CREATE TABLE `pelanggaran` (
  `id_pelanggaran` int NOT NULL,
  `nama_pelanggaran` varchar(100) DEFAULT NULL,
  `poin_sanksi` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pelanggaran`
--

INSERT INTO `pelanggaran` (`id_pelanggaran`, `nama_pelanggaran`, `poin_sanksi`) VALUES
(1, 'Terlambat Masuk Sekolah', 5),
(2, 'Tidak Memakai Atribut Lengkap', 5),
(3, 'Membolos Jam Pelajaran', 20),
(4, 'Merokok di Lingkungan Sekolah', 50),
(5, 'Berkelahi', 75);

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int NOT NULL,
  `nisn` varchar(10) NOT NULL,
  `nis` varchar(10) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `alamat` text,
  `id_kelas_aktif` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id_siswa`, `nisn`, `nis`, `nama_lengkap`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `alamat`, `id_kelas_aktif`) VALUES
(1, '0012345678', '1001', 'Ahmad Dani', 'L', 'Cirebon', '2008-01-01', 'Kapetakan', 1),
(2, '0012345679', '1002', 'Bunga Citra', 'P', 'Indramayu', '2008-02-15', 'Karangampel', 1),
(3, '0012345680', '1003', 'Chandra Liow', 'L', 'Cirebon', '2008-03-10', 'Kedawung', 1),
(4, '0012345681', '1004', 'Dedi Corbuzier', 'L', 'Jakarta', '2008-04-20', 'Gunung Jati', 2),
(5, '0012345682', '1005', 'Eka Gustiwana', 'L', 'Cirebon', '2008-05-05', 'Plered', 2),
(6, '0012345683', '1101', 'Sanjaya Putra', 'L', 'Cirebon', '2007-06-12', 'Mundu', 3),
(7, '0012345684', '1102', 'Gita Gutawa', 'P', 'Bandung', '2007-07-07', 'Sumber', 3),
(8, '0012345685', '1103', 'Hesti Purwadinata', 'P', 'Cirebon', '2007-08-17', 'Weru', 3),
(9, '0012345686', '1104', 'Irfan Hakim', 'L', 'Cirebon', '2007-09-09', 'Kapetakan', 4),
(10, '0012345687', '1105', 'Jessica Mila', 'P', 'Aceh', '2007-10-10', 'Krucuk', 4),
(11, '0012345688', '1201', 'Kevin Julio', 'L', 'Jakarta', '2006-11-11', 'Tuparev', 5),
(12, '0012345689', '1202', 'Luna Maya', 'P', 'Bali', '2006-12-12', 'Cipto', 5),
(13, '0012345690', '1203', 'Maudy Ayunda', 'P', 'Jakarta', '2006-01-20', 'Kartini', 5),
(14, '0012345691', '1204', 'Nicholas Saputra', 'L', 'Jakarta', '2006-02-14', 'Siliwangi', 6),
(15, '0012345692', '1205', 'Oki Setiana', 'P', 'Batam', '2006-03-30', 'Pemuda', 6);

-- --------------------------------------------------------

--
-- Table structure for table `tahun_ajaran`
--

CREATE TABLE `tahun_ajaran` (
  `id_ta` int NOT NULL,
  `tahun` varchar(9) NOT NULL COMMENT 'Contoh: 2025/2026',
  `semester` enum('Ganjil','Genap') NOT NULL,
  `status_aktif` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tahun_ajaran`
--

INSERT INTO `tahun_ajaran` (`id_ta`, `tahun`, `semester`, `status_aktif`) VALUES
(1, '2024/2025', 'Ganjil', 0),
(2, '2024/2025', 'Genap', 1);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_pembayaran`
--

CREATE TABLE `transaksi_pembayaran` (
  `id_transaksi` int NOT NULL,
  `id_siswa` int DEFAULT NULL,
  `id_jenis` int DEFAULT NULL,
  `tanggal_bayar` date DEFAULT NULL,
  `jumlah_bayar` decimal(10,2) DEFAULT NULL,
  `petugas_penerima` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi_pembayaran`
--

INSERT INTO `transaksi_pembayaran` (`id_transaksi`, `id_siswa`, `id_jenis`, `tanggal_bayar`, `jumlah_bayar`, `petugas_penerima`) VALUES
(1, 6, 1, '2026-01-10', 150000.00, 'Bu Ani (TU)'),
(2, 6, 4, '2026-01-10', 100000.00, 'Bu Ani (TU)'),
(3, 1, 2, '2026-01-15', 1000000.00, 'Pak Budi (TU)');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` enum('Admin','Guru','Siswa','TU') NOT NULL,
  `id_terkait` int DEFAULT NULL COMMENT 'Bisa diisi ID_Guru atau ID_Siswa',
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password_hash`, `role`, `id_terkait`, `last_login`) VALUES
(1, 'admin', 'admin123_hash', 'Admin', NULL, '2026-02-03 11:15:32'),
(2, 'guru_budi', 'guru123_hash', 'Guru', 1, '2026-02-03 11:15:32'),
(3, 'guru_agus', 'guru123_hash', 'Guru', 3, '2026-02-03 11:15:32'),
(4, 'siswa_sanjaya', 'siswa123_hash', 'Siswa', 6, '2026-02-03 11:15:32'),
(5, 'siswa_maudy', 'siswa123_hash', 'Siswa', 13, '2026-02-03 11:15:32'),
(6, 'tu_sekolah', 'tu123_hash', 'TU', NULL, '2026-02-03 11:15:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_siswa` (`id_siswa`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `anggota_ekskul`
--
ALTER TABLE `anggota_ekskul`
  ADD PRIMARY KEY (`id_anggota`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `catatan_bk`
--
ALTER TABLE `catatan_bk`
  ADD PRIMARY KEY (`id_kasus`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `ekstrakurikuler`
--
ALTER TABLE `ekstrakurikuler`
  ADD PRIMARY KEY (`id_ekskul`);

--
-- Indexes for table `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`id_guru`),
  ADD UNIQUE KEY `nip` (`nip`);

--
-- Indexes for table `jadwal_pelajaran`
--
ALTER TABLE `jadwal_pelajaran`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD KEY `id_ta` (`id_ta`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `id_mapel` (`id_mapel`),
  ADD KEY `id_guru` (`id_guru`);

--
-- Indexes for table `jenis_pembayaran`
--
ALTER TABLE `jenis_pembayaran`
  ADD PRIMARY KEY (`id_jenis`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `id_wali_kelas` (`id_wali_kelas`);

--
-- Indexes for table `mata_pelajaran`
--
ALTER TABLE `mata_pelajaran`
  ADD PRIMARY KEY (`id_mapel`),
  ADD UNIQUE KEY `kode_mapel` (`kode_mapel`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `id_siswa` (`id_siswa`),
  ADD KEY `id_mapel` (`id_mapel`),
  ADD KEY `id_ta` (`id_ta`),
  ADD KEY `id_guru` (`id_guru`);

--
-- Indexes for table `orang_tua`
--
ALTER TABLE `orang_tua`
  ADD PRIMARY KEY (`id_ortu`),
  ADD UNIQUE KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `pelanggaran`
--
ALTER TABLE `pelanggaran`
  ADD PRIMARY KEY (`id_pelanggaran`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `nisn` (`nisn`),
  ADD UNIQUE KEY `nis` (`nis`),
  ADD KEY `id_kelas_aktif` (`id_kelas_aktif`);

--
-- Indexes for table `tahun_ajaran`
--
ALTER TABLE `tahun_ajaran`
  ADD PRIMARY KEY (`id_ta`);

--
-- Indexes for table `transaksi_pembayaran`
--
ALTER TABLE `transaksi_pembayaran`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id_absensi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `anggota_ekskul`
--
ALTER TABLE `anggota_ekskul`
  MODIFY `id_anggota` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `catatan_bk`
--
ALTER TABLE `catatan_bk`
  MODIFY `id_kasus` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ekstrakurikuler`
--
ALTER TABLE `ekstrakurikuler`
  MODIFY `id_ekskul` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `guru`
--
ALTER TABLE `guru`
  MODIFY `id_guru` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jadwal_pelajaran`
--
ALTER TABLE `jadwal_pelajaran`
  MODIFY `id_jadwal` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jenis_pembayaran`
--
ALTER TABLE `jenis_pembayaran`
  MODIFY `id_jenis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `mata_pelajaran`
--
ALTER TABLE `mata_pelajaran`
  MODIFY `id_mapel` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id_nilai` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orang_tua`
--
ALTER TABLE `orang_tua`
  MODIFY `id_ortu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pelanggaran`
--
ALTER TABLE `pelanggaran`
  MODIFY `id_pelanggaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tahun_ajaran`
--
ALTER TABLE `tahun_ajaran`
  MODIFY `id_ta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transaksi_pembayaran`
--
ALTER TABLE `transaksi_pembayaran`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE,
  ADD CONSTRAINT `absensi_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`);

--
-- Constraints for table `anggota_ekskul`
--
ALTER TABLE `anggota_ekskul`
  ADD CONSTRAINT `anggota_ekskul_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `catatan_bk`
--
ALTER TABLE `catatan_bk`
  ADD CONSTRAINT `catatan_bk_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `jadwal_pelajaran`
--
ALTER TABLE `jadwal_pelajaran`
  ADD CONSTRAINT `jadwal_pelajaran_ibfk_1` FOREIGN KEY (`id_ta`) REFERENCES `tahun_ajaran` (`id_ta`),
  ADD CONSTRAINT `jadwal_pelajaran_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE,
  ADD CONSTRAINT `jadwal_pelajaran_ibfk_3` FOREIGN KEY (`id_mapel`) REFERENCES `mata_pelajaran` (`id_mapel`),
  ADD CONSTRAINT `jadwal_pelajaran_ibfk_4` FOREIGN KEY (`id_guru`) REFERENCES `guru` (`id_guru`);

--
-- Constraints for table `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_ibfk_1` FOREIGN KEY (`id_wali_kelas`) REFERENCES `guru` (`id_guru`) ON DELETE SET NULL;

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE,
  ADD CONSTRAINT `nilai_ibfk_2` FOREIGN KEY (`id_mapel`) REFERENCES `mata_pelajaran` (`id_mapel`),
  ADD CONSTRAINT `nilai_ibfk_3` FOREIGN KEY (`id_ta`) REFERENCES `tahun_ajaran` (`id_ta`),
  ADD CONSTRAINT `nilai_ibfk_4` FOREIGN KEY (`id_guru`) REFERENCES `guru` (`id_guru`);

--
-- Constraints for table `orang_tua`
--
ALTER TABLE `orang_tua`
  ADD CONSTRAINT `orang_tua_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `siswa_ibfk_1` FOREIGN KEY (`id_kelas_aktif`) REFERENCES `kelas` (`id_kelas`) ON DELETE SET NULL;

--
-- Constraints for table `transaksi_pembayaran`
--
ALTER TABLE `transaksi_pembayaran`
  ADD CONSTRAINT `transaksi_pembayaran_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);
--
-- Database: `spk_cabai_db`
--
CREATE DATABASE IF NOT EXISTS `spk_cabai_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `spk_cabai_db`;

-- --------------------------------------------------------

--
-- Table structure for table `diagnosa`
--

CREATE TABLE `diagnosa` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `gejala_input` text,
  `hasil` text,
  `penyakit_id` int DEFAULT NULL,
  `probabilitas` float DEFAULT NULL,
  `keyakinan` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `diagnosa`
--

INSERT INTO `diagnosa` (`id`, `user_id`, `gejala_input`, `hasil`, `penyakit_id`, `probabilitas`, `keyakinan`, `created_at`, `updated_at`) VALUES
(5, 2, '[1, 7, 11, 13]', '[{\"penyakit_id\": 3, \"nama_penyakit\": \"Bercak Daun Cercospora\", \"kode_penyakit\": \"P003\", \"prior\": 0.2, \"likelihood\": 9.000000000000001e-07, \"posterior\": 1.8000000000000002e-07, \"deskripsi\": \"Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.\", \"solusi\": \"1. Semprot fungisida kontak\\n2. Kurangi kelembapan kebun\\n3. Buang daun terinfeksi\\n4. Jarak tanam optimal\", \"probabilitas\": 95.74468085106382, \"probabilitas_persen\": \"95.7%\", \"keyakinan\": \"tinggi\", \"warna_keyakinan\": \"success\"}, {\"penyakit_id\": 1, \"nama_penyakit\": \"Antraknosa\", \"kode_penyakit\": \"P001\", \"prior\": 0.35, \"likelihood\": 1.0000000000000002e-08, \"posterior\": 3.5000000000000003e-09, \"deskripsi\": \"Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.\", \"solusi\": \"1. Gunakan fungisida sistemik\\r\\n2. Buang buah terinfeksi\\r\\n3. Tingkatkan drainase tanah\\r\\n4. Rotasi tanaman\", \"probabilitas\": 1.8617021276595744, \"probabilitas_persen\": \"1.9%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 2, \"nama_penyakit\": \"Layu Fusarium\", \"kode_penyakit\": \"P002\", \"prior\": 0.3, \"likelihood\": 1.0000000000000002e-08, \"posterior\": 3.0000000000000004e-09, \"deskripsi\": \"Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.\", \"solusi\": \"1. Cabut dan bakar tanaman sakit\\n2. Gunakan fungisida tanah\\n3. Tambahkan kapur pertanian\\n4. Gunakan varietas tahan\", \"probabilitas\": 1.5957446808510638, \"probabilitas_persen\": \"1.6%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 4, \"nama_penyakit\": \"Virus Kuning\", \"kode_penyakit\": \"P004\", \"prior\": 0.15, \"likelihood\": 1.0000000000000002e-08, \"posterior\": 1.5000000000000002e-09, \"deskripsi\": \"Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.\", \"solusi\": \"1. Kendalikan vektor kutu kebul\\n2. Cabut tanaman terinfeksi\\n3. Gunakan mulsa plastik perak\\n4. Tanaman perangkap\", \"probabilitas\": 0.7978723404255319, \"probabilitas_persen\": \"0.8%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}]', 3, 95.7447, 'tinggi', '2026-01-28 21:55:42', '2026-01-29 04:55:41'),
(6, 2, '[13, 17, 28, 37, 46]', '[{\"penyakit_id\": 2, \"nama_penyakit\": \"Layu Fusarium\", \"kode_penyakit\": \"P002\", \"prior\": 0.3, \"likelihood\": 2.7299999999999996e-05, \"posterior\": 8.189999999999998e-06, \"deskripsi\": \"Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.\", \"solusi\": \"1. Cabut dan bakar tanaman sakit\\n2. Gunakan fungisida tanah\\n3. Tambahkan kapur pertanian\\n4. Gunakan varietas tahan\", \"probabilitas\": 99.93563364255621, \"probabilitas_persen\": \"99.9%\", \"keyakinan\": \"tinggi\", \"warna_keyakinan\": \"success\"}, {\"penyakit_id\": 1, \"nama_penyakit\": \"Antraknosa\", \"kode_penyakit\": \"P001\", \"prior\": 0.35, \"likelihood\": 9.000000000000001e-09, \"posterior\": 3.15e-09, \"deskripsi\": \"Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.\", \"solusi\": \"1. Gunakan fungisida sistemik\\r\\n2. Buang buah terinfeksi\\r\\n3. Tingkatkan drainase tanah\\r\\n4. Rotasi tanaman\", \"probabilitas\": 0.038436782170213936, \"probabilitas_persen\": \"0.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 4, \"nama_penyakit\": \"Virus Kuning\", \"kode_penyakit\": \"P004\", \"prior\": 0.15, \"likelihood\": 7.500000000000001e-09, \"posterior\": 1.1250000000000001e-09, \"deskripsi\": \"Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.\", \"solusi\": \"1. Kendalikan vektor kutu kebul\\n2. Cabut tanaman terinfeksi\\n3. Gunakan mulsa plastik perak\\n4. Tanaman perangkap\", \"probabilitas\": 0.013727422203647838, \"probabilitas_persen\": \"0.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 3, \"nama_penyakit\": \"Bercak Daun Cercospora\", \"kode_penyakit\": \"P003\", \"prior\": 0.2, \"likelihood\": 5.000000000000001e-09, \"posterior\": 1.0000000000000003e-09, \"deskripsi\": \"Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.\", \"solusi\": \"1. Semprot fungisida kontak\\n2. Kurangi kelembapan kebun\\n3. Buang daun terinfeksi\\n4. Jarak tanam optimal\", \"probabilitas\": 0.01220215306990919, \"probabilitas_persen\": \"0.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}]', 2, 99.9356, 'tinggi', '2026-01-28 21:56:10', '2026-01-29 04:56:10'),
(7, 3, '[9, 25, 33]', '[{\"penyakit_id\": 1, \"nama_penyakit\": \"Antraknosa\", \"kode_penyakit\": \"P001\", \"prior\": 0.35, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 3.5000000000000004e-07, \"deskripsi\": \"Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.\", \"solusi\": \"1. Gunakan fungisida sistemik\\r\\n2. Buang buah terinfeksi\\r\\n3. Tingkatkan drainase tanah\\r\\n4. Rotasi tanaman\", \"probabilitas\": 35.0, \"probabilitas_persen\": \"35.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 2, \"nama_penyakit\": \"Layu Fusarium\", \"kode_penyakit\": \"P002\", \"prior\": 0.3, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 3.0000000000000004e-07, \"deskripsi\": \"Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.\", \"solusi\": \"1. Cabut dan bakar tanaman sakit\\n2. Gunakan fungisida tanah\\n3. Tambahkan kapur pertanian\\n4. Gunakan varietas tahan\", \"probabilitas\": 30.0, \"probabilitas_persen\": \"30.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 3, \"nama_penyakit\": \"Bercak Daun Cercospora\", \"kode_penyakit\": \"P003\", \"prior\": 0.2, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 2.0000000000000004e-07, \"deskripsi\": \"Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.\", \"solusi\": \"1. Semprot fungisida kontak\\n2. Kurangi kelembapan kebun\\n3. Buang daun terinfeksi\\n4. Jarak tanam optimal\", \"probabilitas\": 20.0, \"probabilitas_persen\": \"20.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 4, \"nama_penyakit\": \"Virus Kuning\", \"kode_penyakit\": \"P004\", \"prior\": 0.15, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 1.5000000000000002e-07, \"deskripsi\": \"Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.\", \"solusi\": \"1. Kendalikan vektor kutu kebul\\n2. Cabut tanaman terinfeksi\\n3. Gunakan mulsa plastik perak\\n4. Tanaman perangkap\", \"probabilitas\": 15.0, \"probabilitas_persen\": \"15.0%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}]', 1, 35, 'rendah', '2026-01-28 22:01:03', '2026-01-29 05:01:03'),
(8, 3, '[9, 24, 47]', '[{\"penyakit_id\": 2, \"nama_penyakit\": \"Layu Fusarium\", \"kode_penyakit\": \"P002\", \"prior\": 0.3, \"likelihood\": 8e-05, \"posterior\": 2.4e-05, \"deskripsi\": \"Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.\", \"solusi\": \"1. Cabut dan bakar tanaman sakit\\n2. Gunakan fungisida tanah\\n3. Tambahkan kapur pertanian\\n4. Gunakan varietas tahan\", \"probabilitas\": 76.6773162939297, \"probabilitas_persen\": \"76.7%\", \"keyakinan\": \"tinggi\", \"warna_keyakinan\": \"success\"}, {\"penyakit_id\": 4, \"nama_penyakit\": \"Virus Kuning\", \"kode_penyakit\": \"P004\", \"prior\": 0.15, \"likelihood\": 4.5e-05, \"posterior\": 6.750000000000001e-06, \"deskripsi\": \"Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.\", \"solusi\": \"1. Kendalikan vektor kutu kebul\\n2. Cabut tanaman terinfeksi\\n3. Gunakan mulsa plastik perak\\n4. Tanaman perangkap\", \"probabilitas\": 21.56549520766773, \"probabilitas_persen\": \"21.6%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 1, \"nama_penyakit\": \"Antraknosa\", \"kode_penyakit\": \"P001\", \"prior\": 0.35, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 3.5000000000000004e-07, \"deskripsi\": \"Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.\", \"solusi\": \"1. Gunakan fungisida sistemik\\r\\n2. Buang buah terinfeksi\\r\\n3. Tingkatkan drainase tanah\\r\\n4. Rotasi tanaman\", \"probabilitas\": 1.1182108626198084, \"probabilitas_persen\": \"1.1%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 3, \"nama_penyakit\": \"Bercak Daun Cercospora\", \"kode_penyakit\": \"P003\", \"prior\": 0.2, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 2.0000000000000004e-07, \"deskripsi\": \"Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.\", \"solusi\": \"1. Semprot fungisida kontak\\n2. Kurangi kelembapan kebun\\n3. Buang daun terinfeksi\\n4. Jarak tanam optimal\", \"probabilitas\": 0.6389776357827477, \"probabilitas_persen\": \"0.6%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}]', 2, 76.6773, 'tinggi', '2026-01-28 22:01:39', '2026-01-29 05:01:38'),
(9, 2, '[1, 17, 27]', '[{\"penyakit_id\": 1, \"nama_penyakit\": \"Antraknosa\", \"kode_penyakit\": \"P001\", \"prior\": 0.35, \"likelihood\": 7.500000000000001e-05, \"posterior\": 2.625e-05, \"deskripsi\": \"Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.\", \"solusi\": \"1. Gunakan fungisida sistemik\\r\\n2. Buang buah terinfeksi\\r\\n3. Tingkatkan drainase tanah\\r\\n4. Rotasi tanaman\", \"probabilitas\": 42.07, \"probabilitas_persen\": \"42.1%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 2, \"nama_penyakit\": \"Layu Fusarium\", \"kode_penyakit\": \"P002\", \"prior\": 0.3, \"likelihood\": 6e-05, \"posterior\": 1.8e-05, \"deskripsi\": \"Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.\", \"solusi\": \"1. Cabut dan bakar tanaman sakit\\n2. Gunakan fungisida tanah\\n3. Tambahkan kapur pertanian\\n4. Gunakan varietas tahan\", \"probabilitas\": 28.85, \"probabilitas_persen\": \"28.9%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 3, \"nama_penyakit\": \"Bercak Daun Cercospora\", \"kode_penyakit\": \"P003\", \"prior\": 0.2, \"likelihood\": 9e-05, \"posterior\": 1.8e-05, \"deskripsi\": \"Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.\", \"solusi\": \"1. Semprot fungisida kontak\\n2. Kurangi kelembapan kebun\\n3. Buang daun terinfeksi\\n4. Jarak tanam optimal\", \"probabilitas\": 28.85, \"probabilitas_persen\": \"28.9%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 4, \"nama_penyakit\": \"Virus Kuning\", \"kode_penyakit\": \"P004\", \"prior\": 0.15, \"likelihood\": 1.0000000000000002e-06, \"posterior\": 1.5000000000000002e-07, \"deskripsi\": \"Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.\", \"solusi\": \"1. Kendalikan vektor kutu kebul\\n2. Cabut tanaman terinfeksi\\n3. Gunakan mulsa plastik perak\\n4. Tanaman perangkap\", \"probabilitas\": 0.24, \"probabilitas_persen\": \"0.2%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}]', 1, 42.07, 'rendah', '2026-02-04 18:40:01', '2026-02-05 01:40:00'),
(10, 2, '[1]', '[{\"penyakit_id\": 3, \"nama_penyakit\": \"Bercak Daun Cercospora\", \"kode_penyakit\": \"P003\", \"prior\": 0.2, \"likelihood\": 0.9, \"posterior\": 0.18000000000000002, \"deskripsi\": \"Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.\", \"solusi\": \"1. Semprot fungisida kontak\\n2. Kurangi kelembapan kebun\\n3. Buang daun terinfeksi\\n4. Jarak tanam optimal\", \"probabilitas\": 95.74, \"probabilitas_persen\": \"95.7%\", \"keyakinan\": \"tinggi\", \"warna_keyakinan\": \"success\"}, {\"penyakit_id\": 1, \"nama_penyakit\": \"Antraknosa\", \"kode_penyakit\": \"P001\", \"prior\": 0.35, \"likelihood\": 0.01, \"posterior\": 0.0034999999999999996, \"deskripsi\": \"Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.\", \"solusi\": \"1. Gunakan fungisida sistemik\\r\\n2. Buang buah terinfeksi\\r\\n3. Tingkatkan drainase tanah\\r\\n4. Rotasi tanaman\", \"probabilitas\": 1.86, \"probabilitas_persen\": \"1.9%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 2, \"nama_penyakit\": \"Layu Fusarium\", \"kode_penyakit\": \"P002\", \"prior\": 0.3, \"likelihood\": 0.01, \"posterior\": 0.003, \"deskripsi\": \"Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.\", \"solusi\": \"1. Cabut dan bakar tanaman sakit\\n2. Gunakan fungisida tanah\\n3. Tambahkan kapur pertanian\\n4. Gunakan varietas tahan\", \"probabilitas\": 1.6, \"probabilitas_persen\": \"1.6%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}, {\"penyakit_id\": 4, \"nama_penyakit\": \"Virus Kuning\", \"kode_penyakit\": \"P004\", \"prior\": 0.15, \"likelihood\": 0.01, \"posterior\": 0.0015, \"deskripsi\": \"Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.\", \"solusi\": \"1. Kendalikan vektor kutu kebul\\n2. Cabut tanaman terinfeksi\\n3. Gunakan mulsa plastik perak\\n4. Tanaman perangkap\", \"probabilitas\": 0.8, \"probabilitas_persen\": \"0.8%\", \"keyakinan\": \"rendah\", \"warna_keyakinan\": \"secondary\"}]', 3, 95.74, 'tinggi', '2026-02-11 18:57:23', '2026-02-12 01:57:22');

-- --------------------------------------------------------

--
-- Table structure for table `gejala`
--

CREATE TABLE `gejala` (
  `id` int NOT NULL,
  `kode` varchar(10) NOT NULL,
  `nama` varchar(200) NOT NULL,
  `deskripsi` text,
  `kategori` enum('daun','batang','buah','akar','umum') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gejala`
--

INSERT INTO `gejala` (`id`, `kode`, `nama`, `deskripsi`, `kategori`, `created_at`, `updated_at`) VALUES
(1, 'G001', 'Bercak coklat pada daun', 'Muncul bercak coklat dengan tepi kekuningan pada daun', 'daun', '2026-01-29 03:11:36', '2026-01-29 04:15:29'),
(2, 'G002', 'Daun menguning', 'Daun berubah warna menjadi kuning cerah', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(3, 'G003', 'Daun keriting', 'Daun menggulung dan melengkung tidak normal', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(4, 'G004', 'Bercak konsentris', 'Bercak berbentuk lingkaran konsentris pada daun', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(5, 'G005', 'Daun rontok', 'Daun mudah gugur sebelum waktunya', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(6, 'G006', 'Daun layu', 'Daun terlihat layu dan tidak segar', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(7, 'G007', 'Daun berlubang', 'Terdapat lubang-lubang kecil pada daun', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(8, 'G008', 'Daun mengering', 'Daun kering mulai dari tepi menuju tengah', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(9, 'G009', 'Daun berjamur putih', 'Permukaan daun ditutupi jamur berwarna putih', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(10, 'G010', 'Daun menggulung ke atas', 'Daun melengkung ke arah atas', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(11, 'G011', 'Daun menggulung ke bawah', 'Daun melengkung ke arah bawah', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(12, 'G012', 'Daun berwarna ungu', 'Daun berubah warna menjadi keunguan', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(13, 'G013', 'Daun pucat', 'Warna daun tampak pudar dan tidak hijau segar', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(14, 'G014', 'Tepi daun keriting', 'Hanya bagian tepi daun yang keriting', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(15, 'G015', 'Daun berbulu putih', 'Muncul bulu-bulu halus berwarna putih pada daun', 'daun', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(16, 'G016', 'Batang layu', 'Batang tampak layu meskipun tanah dalam kondisi lembab', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(17, 'G017', 'Batang busuk', 'Batang membusuk dan berwarna coklat kehitaman', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(18, 'G018', 'Pembengkakan batang', 'Batang mengalami pembengkakan abnormal', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(19, 'G019', 'Batang retak', 'Muncul retakan vertikal pada batang', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(20, 'G020', 'Batang lunak', 'Tekstur batang menjadi lunak dan lembek', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(21, 'G021', 'Batang berwarna hitam', 'Batang berubah warna menjadi hitam terutama di pangkal', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(22, 'G022', 'Batang kerdil', 'Pertumbuhan batang terhambat, ukuran pendek', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(23, 'G023', 'Batang berlendir', 'Permukaan batang mengeluarkan lendir', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(24, 'G024', 'Batang patah', 'Batang mudah patah tanpa sebab yang jelas', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(25, 'G025', 'Batang berubah warna', 'Perubahan warna batang menjadi coklat atau hitam', 'batang', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(26, 'G026', 'Buah bintik hitam', 'Muncul bintik-bintik hitam pada buah', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(27, 'G027', 'Buah busuk', 'Buah membusuk dan teksturnya menjadi lunak', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(28, 'G028', 'Bercak sirkuler pada buah', 'Bercak berbentuk bulat pada permukaan buah', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(29, 'G029', 'Buah keriput', 'Buah mengkerut dan ukurannya mengecil', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(30, 'G030', 'Buah berlubang', 'Terdapat lubang pada buah', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(31, 'G031', 'Buah berubah warna', 'Warna buah berubah tidak sesuai matangnya', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(32, 'G032', 'Buah jatuh prematur', 'Buah gugur sebelum mencapai kematangan', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(33, 'G033', 'Buah berbentuk tidak normal', 'Bentuk buah tidak sempurna atau cacat', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(34, 'G034', 'Buah keras', 'Tekstur buah menjadi keras tidak wajar', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(35, 'G035', 'Buah berjamur', 'Tumbuh jamur pada permukaan buah', 'buah', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(36, 'G036', 'Akar busuk', 'Akar membusuk dan berwarna coklat kehitaman', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(37, 'G037', 'Akar berwarna hitam', 'Warna akar berubah menjadi hitam', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(38, 'G038', 'Akar pendek', 'Pertumbuhan akar terhambat, akar pendek', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(39, 'G039', 'Akar bengkak', 'Akar mengalami pembengkakan abnormal', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(40, 'G040', 'Akar mudah patah', 'Akar rapuh dan mudah patah', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(41, 'G041', 'Akar berbau busuk', 'Akar mengeluarkan bau tidak sedap', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(42, 'G042', 'Akar berbulu hitam', 'Muncul bulu-bulu halus berwarna hitam pada akar', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(43, 'G043', 'Akar mengering', 'Akar kering dan rapuh', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(44, 'G044', 'Akar berlendir', 'Permukaan akar berlendir', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(45, 'G045', 'Akar tidak berkembang', 'Sistem perakaran tidak tumbuh optimal', 'akar', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(46, 'G046', 'Pertumbuhan terhambat', 'Tanaman kerdil dan pertumbuhannya lambat', 'umum', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(47, 'G047', 'Tanaman mati mendadak', 'Tanaman mati secara tiba-tiba tanpa gejala sebelumnya', 'umum', '2026-01-29 03:11:36', '2026-01-29 03:11:36');

-- --------------------------------------------------------

--
-- Table structure for table `penyakit`
--

CREATE TABLE `penyakit` (
  `id` int NOT NULL,
  `kode` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nama_latin` varchar(100) DEFAULT NULL,
  `deskripsi` text,
  `solusi` text,
  `prior_probability` float DEFAULT '0.3',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penyakit`
--

INSERT INTO `penyakit` (`id`, `kode`, `nama`, `nama_latin`, `deskripsi`, `solusi`, `prior_probability`, `created_at`, `updated_at`) VALUES
(1, 'P001', 'Antraknosa', 'Colletotrichum capsici', 'Penyakit jamur yang menyerang buah cabai dengan bercak coklat kehitaman.', '1. Gunakan fungisida sistemik\r\n2. Buang buah terinfeksi\r\n3. Tingkatkan drainase tanah\r\n4. Rotasi tanaman', 0.35, '2026-01-29 03:11:36', '2026-01-29 03:54:50'),
(2, 'P002', 'Layu Fusarium', 'Fusarium oxysporum', 'Penyakit jamur tanah yang menyebabkan tanaman layu secara mendadak.', '1. Cabut dan bakar tanaman sakit\n2. Gunakan fungisida tanah\n3. Tambahkan kapur pertanian\n4. Gunakan varietas tahan', 0.3, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(3, 'P003', 'Bercak Daun Cercospora', 'Cercospora capsici', 'Penyakit jamur yang menyerang daun dengan bercak coklat berbentuk bulat.', '1. Semprot fungisida kontak\n2. Kurangi kelembapan kebun\n3. Buang daun terinfeksi\n4. Jarak tanam optimal', 0.2, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(4, 'P004', 'Virus Kuning', 'Chili yellow leaf curl virus', 'Penyakit virus yang menyebabkan daun menguning, keriting, dan pertumbuhan terhambat.', '1. Kendalikan vektor kutu kebul\n2. Cabut tanaman terinfeksi\n3. Gunakan mulsa plastik perak\n4. Tanaman perangkap', 0.15, '2026-01-29 03:11:36', '2026-01-29 03:11:36');

-- --------------------------------------------------------

--
-- Table structure for table `penyakit_gejala`
--

CREATE TABLE `penyakit_gejala` (
  `id` int NOT NULL,
  `penyakit_id` int NOT NULL,
  `gejala_id` int NOT NULL,
  `likelihood` float DEFAULT '0.5',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penyakit_gejala`
--

INSERT INTO `penyakit_gejala` (`id`, `penyakit_id`, `gejala_id`, `likelihood`, `created_at`, `updated_at`) VALUES
(1, 1, 26, 0.85, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(2, 1, 28, 0.9, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(3, 1, 27, 0.75, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(4, 1, 29, 0.65, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(5, 1, 30, 0.6, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(6, 1, 35, 0.55, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(7, 2, 16, 0.95, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(8, 2, 47, 0.8, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(9, 2, 46, 0.7, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(10, 2, 17, 0.6, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(11, 2, 36, 0.75, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(12, 2, 37, 0.65, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(13, 3, 1, 0.9, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(14, 3, 4, 0.85, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(15, 3, 5, 0.6, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(16, 3, 46, 0.5, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(17, 3, 6, 0.55, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(18, 3, 8, 0.45, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(19, 4, 2, 0.95, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(20, 4, 3, 0.9, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(21, 4, 46, 0.75, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(22, 4, 29, 0.65, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(23, 4, 22, 0.5, '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(24, 4, 47, 0.45, '2026-01-29 03:11:36', '2026-01-29 03:11:36');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(200) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `lokasi` varchar(100) DEFAULT NULL,
  `role` varchar(20) DEFAULT 'petani',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `email`, `lokasi`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin123', 'Administrator SPK', 'admin@spkcabai.umc.ac.id', 'Cirebon', 'admin', '2026-01-29 03:11:36', '2026-01-29 03:11:36'),
(2, 'petani1', 'petani123', 'Budi Santoso', 'Budi@yahoo.com', 'Sumber, Jawabarat', 'petani', '2026-01-29 03:11:36', '2026-01-29 03:34:23'),
(3, 'petani2', 'petani123', 'Siti Maesaroh', 'siti@email.com', 'Watubelah, Cirebon', 'petani', '2026-01-29 03:11:36', '2026-01-29 03:11:36');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `diagnosa`
--
ALTER TABLE `diagnosa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penyakit_id` (`penyakit_id`),
  ADD KEY `idx_diagnosa_user` (`user_id`),
  ADD KEY `idx_diagnosa_created` (`created_at`);

--
-- Indexes for table `gejala`
--
ALTER TABLE `gejala`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`),
  ADD KEY `idx_gejala_kategori` (`kategori`),
  ADD KEY `idx_gejala_kode` (`kode`);

--
-- Indexes for table `penyakit`
--
ALTER TABLE `penyakit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`),
  ADD KEY `idx_penyakit_kode` (`kode`);

--
-- Indexes for table `penyakit_gejala`
--
ALTER TABLE `penyakit_gejala`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_penyakit_gejala` (`penyakit_id`,`gejala_id`),
  ADD KEY `gejala_id` (`gejala_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `diagnosa`
--
ALTER TABLE `diagnosa`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `gejala`
--
ALTER TABLE `gejala`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `penyakit`
--
ALTER TABLE `penyakit`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `penyakit_gejala`
--
ALTER TABLE `penyakit_gejala`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `diagnosa`
--
ALTER TABLE `diagnosa`
  ADD CONSTRAINT `diagnosa_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `diagnosa_ibfk_2` FOREIGN KEY (`penyakit_id`) REFERENCES `penyakit` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `penyakit_gejala`
--
ALTER TABLE `penyakit_gejala`
  ADD CONSTRAINT `penyakit_gejala_ibfk_1` FOREIGN KEY (`penyakit_id`) REFERENCES `penyakit` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penyakit_gejala_ibfk_2` FOREIGN KEY (`gejala_id`) REFERENCES `gejala` (`id`) ON DELETE CASCADE;
--
-- Database: `sumatra`
--
CREATE DATABASE IF NOT EXISTS `sumatra` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `sumatra`;

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id` int NOT NULL,
  `kode_barang` varchar(10) NOT NULL,
  `nama_barang` varchar(50) NOT NULL,
  `harga` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id`, `kode_barang`, `nama_barang`, `harga`) VALUES
(1, 'BRG001', 'Buku Tulis', 5000),
(2, 'BRG002', 'Pensil 2B', 2000),
(3, 'BRG003', 'Penghapus', 1500),
(4, 'BRG004', 'Penggaris 30cm', 3000),
(5, 'BRG005', 'Pulpen Hitam', 4000),
(6, 'BRG006', 'Staples Mini', 12000),
(7, 'BRG007', 'Lem Kertas', 7000),
(8, 'BRG008', 'Map Plastik', 2500),
(9, 'BRG009', 'Kertas HVS A4', 55000),
(10, 'BRG010', 'Spidol Hitam', 8000),
(11, 'BRG011', 'Highlighter Kuning', 6000),
(12, 'BRG012', 'Gunting Kecil', 10000),
(13, 'BRG013', 'Corrector Cair', 9000),
(14, 'BRG014', 'Pita Koreksi', 5500),
(15, 'BRG015', 'Klip Kertas', 3000),
(16, 'BRG016', 'Buku Gambar', 12000),
(17, 'BRG017', 'Pensil Warna (12 warna)', 18000),
(18, 'BRG018', 'Kotak Pensil', 15000),
(19, 'BRG019', 'Binder Kecil', 20000),
(20, 'BRG020', 'Sticky Notes', 6500),
(21, 'BRG021', 'Penggaris Segitiga', 4000),
(22, 'BRG022', 'Pena Gel Biru', 5000),
(23, 'BRG023', 'Amplop Coklat', 2000),
(24, 'BRG024', 'Kertas Karton', 3500),
(25, 'BRG025', 'Lem UHU', 14000),
(26, 'BRG026', 'Penggaris Fleksibel', 7500),
(27, 'BRG027', 'Stempel Karet', 25000),
(28, 'BRG028', 'Tinta Stempel', 10000),
(29, 'BRG029', 'Buku Catatan', 8000),
(30, 'BRG030', 'Stiker Label', 4500);

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int NOT NULL,
  `kode_buku` int NOT NULL,
  `judul_buku` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pengarang` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `penerbit` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tahun_terbit` year DEFAULT NULL,
  `kategori` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_buku` enum('Tersedia','Dipinjam','Hilang','Rusak') COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `kode_buku`, `judul_buku`, `pengarang`, `penerbit`, `tahun_terbit`, `kategori`, `status_buku`) VALUES
(1, 1001, 'Pemrograman Web dengan PHP', 'Andi Setiawan', 'Informatika', '2022', 'Teknologi', 'Tersedia'),
(2, 1002, 'Dasar-Dasar Python', 'Budi Santoso', 'Graha Ilmu', '2021', 'Teknologi', 'Dipinjam'),
(3, 1003, 'Pengantar Basis Data', 'Citra Dewi', 'Andi Offset', '2020', 'Teknologi', 'Tersedia'),
(4, 1004, 'Algoritma dan Struktur Data', 'Dewi Lestari', 'Informatika', '2019', 'Teknologi', 'Rusak'),
(5, 1005, 'Sistem Operasi Modern', 'Eko Prasetyo', 'Graha Ilmu', '2023', 'Teknologi', 'Hilang'),
(6, 1006, 'Jaringan Komputer', 'Fajar Nugroho', 'Informatika', '2022', 'Teknologi', 'Tersedia'),
(7, 1007, 'Keamanan Siber', 'Gilang Ramadhan', 'Andi Offset', '2021', 'Teknologi', 'Dipinjam'),
(8, 1008, 'Pengembangan Aplikasi Android', 'Hana Fitriani', 'Informatika', '2020', 'Teknologi', 'Tersedia'),
(9, 1009, 'Machine Learning untuk Pemula', 'Irfan Maulana', 'Graha Ilmu', '2023', 'Teknologi', 'Tersedia'),
(10, 1010, 'Pemrograman Java Komprehensif', 'Joko Widodo', 'Andi Offset', '2019', 'Teknologi', 'Dipinjam'),
(11, 1011, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', '2005', 'Fiksi', 'Tersedia'),
(12, 1012, 'Bumi Manusia', 'Pramoedya Ananta Toer', 'Hasta Mitra', '1980', 'Fiksi', 'Tersedia'),
(13, 1013, 'Cinta dalam Gelas', 'Dewi Lestari', 'Truedee Books', '2003', 'Fiksi', 'Hilang'),
(14, 1014, 'Negeri 5 Menara', 'Ahmad Fuadi', 'Gramedia', '2009', 'Fiksi', 'Dipinjam'),
(15, 1015, 'Sang Pemimpi', 'Andrea Hirata', 'Bentang Pustaka', '2006', 'Fiksi', 'Tersedia'),
(16, 1016, 'Atomic Habits', 'James Clear', 'Gramedia', '2018', 'Pengembangan Diri', 'Tersedia'),
(17, 1017, 'Think and Grow Rich', 'Napoleon Hill', 'Gramedia', '1937', 'Pengembangan Diri', 'Dipinjam'),
(18, 1018, 'The 7 Habits of Highly Effective People', 'Stephen R. Covey', 'Free Press', '1989', 'Pengembangan Diri', 'Tersedia'),
(19, 1019, 'Rich Dad Poor Dad', 'Robert T. Kiyosaki', 'Warner Books', '1997', 'Keuangan', 'Rusak'),
(20, 1020, 'Psikologi Investasi', 'Lutfi Arisandi', 'Bhuana Ilmu Populer', '2020', 'Keuangan', 'Tersedia'),
(21, 1021, 'Sejarah Indonesia Modern', 'M.C. Ricklefs', 'Serambi Ilmu Semesta', '2001', 'Sejarah', 'Dipinjam'),
(22, 1022, 'Revolusi Mental', 'Rhenald Kasali', 'Gramedia', '2014', 'Sosial', 'Tersedia'),
(23, 1023, 'Filosofi Teras', 'Henry Manampiring', 'Kompas Books', '2018', 'Filsafat', 'Tersedia'),
(24, 1024, 'Manusia Setengah Salmon', 'Raditya Dika', 'GagasMedia', '2011', 'Humor', 'Hilang'),
(25, 1025, 'Koala Kumal', 'Raditya Dika', 'GagasMedia', '2015', 'Humor', 'Tersedia'),
(27, 1027, 'Harry Potter dan Batu Bertuah', 'J.K. Rowling', 'Gramedia', '1997', 'Fiksi', 'Tersedia'),
(28, 1028, 'Bumi', 'Tere Liye', 'Gramedia', '2014', 'Fiksi', 'Rusak'),
(29, 1029, 'Hujan', 'Tere Liye', 'Gramedia', '2016', 'Fiksi', 'Tersedia'),
(30, 1030, 'Matahari', 'Tere Liye', 'Gramedia', '2018', 'Fiksi', 'Dipinjam'),
(31, 7822, 'Record Of Ragnarok', 'Sanjaya', 'Gramedia', '2025', 'Anime', 'Tersedia'),
(33, 2181, 'Waduk Dharma Punya Cerita', 'Hasanudin Bin Jaelani', 'Gramedia', '2025', 'Fiksi', 'Dipinjam'),
(34, 6278, 'Jagara Eco Park: Cerita Kita Bersama Dia', 'Sanjaya', 'Gramedia', '2025', 'Fiksi', 'Tersedia'),
(35, 2992, 'Kertasura Zaman Dinasti:  Suara Rakyat', 'Sanjaya', 'Gramedia', '2025', 'Rakyat', 'Dipinjam'),
(36, 2638, 'Kerajaan Kertasura', 'Sanjaya', 'Alfamart', '2025', 'Dongeng', 'Tersedia'),
(37, 2718, 'Hanacaraka', 'Sanjaya', 'Indomart', '2025', 'Puisi', 'Hilang');

-- --------------------------------------------------------

--
-- Table structure for table `matakuliah`
--

CREATE TABLE `matakuliah` (
  `id` int NOT NULL,
  `kodemk` int NOT NULL,
  `namamk` varchar(255) NOT NULL,
  `sks` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `matakuliah`
--

INSERT INTO `matakuliah` (`id`, `kodemk`, `namamk`, `sks`) VALUES
(2, 4466, 'Java Expert', 3),
(3, 2277, 'Algoritma', 3),
(4, 5577, 'PBO 2', 3);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2a$12$J9CAgd6ZVsGONEMYdooI0egApFFqAZ0fs57n2aPtEY.0M91yjJKri', 'admin', '2025-12-22 21:00:27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kodebrg` (`kode_barang`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_buku` (`kode_buku`);

--
-- Indexes for table `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kodemk` (`kodemk`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `matakuliah`
--
ALTER TABLE `matakuliah`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `sumberjaya`
--
CREATE DATABASE IF NOT EXISTS `sumberjaya` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `sumberjaya`;

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id` int NOT NULL,
  `kode_barang` varchar(10) NOT NULL,
  `nama_barang` varchar(50) NOT NULL,
  `kategori_id` int NOT NULL,
  `supplier_id` int DEFAULT NULL,
  `harga` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id`, `kode_barang`, `nama_barang`, `kategori_id`, `supplier_id`, `harga`) VALUES
(1, 'BRG001', 'Buku Tulis', 1, NULL, 5000),
(2, 'BRG002', 'Pensil 2B', 1, NULL, 2000),
(3, 'BRG003', 'Penghapus', 1, NULL, 1500),
(4, 'BRG004', 'Penggaris 30cm', 1, NULL, 3000),
(5, 'BRG005', 'Pulpen Hitam', 1, NULL, 4000),
(6, 'BRG006', 'Staples Mini', 1, NULL, 12000),
(7, 'BRG007', 'Lem Kertas', 1, NULL, 7000),
(8, 'BRG008', 'Map Plastik', 1, NULL, 2500),
(9, 'BRG009', 'Kertas HVS A4', 1, NULL, 55000),
(10, 'BRG010', 'Spidol Hitam', 1, NULL, 8000),
(11, 'BRG011', 'Highlighter Kuning', 1, NULL, 6000),
(12, 'BRG012', 'Gunting Kecil', 1, NULL, 10000),
(13, 'BRG013', 'Corrector Cair', 1, NULL, 9000),
(14, 'BRG014', 'Pita Koreksi', 1, NULL, 5500),
(15, 'BRG015', 'Klip Kertas', 1, NULL, 3000),
(16, 'BRG016', 'Buku Gambar', 1, NULL, 12000),
(17, 'BRG017', 'Pensil Warna (12 warna)', 1, NULL, 18000),
(18, 'BRG018', 'Kotak Pensil', 1, NULL, 15000),
(19, 'BRG019', 'Binder Kecil', 1, NULL, 20000),
(20, 'BRG020', 'Sticky Notes', 1, NULL, 6500),
(21, 'BRG021', 'Penggaris Segitiga', 1, NULL, 4000),
(22, 'BRG022', 'Pena Gel Biru', 1, NULL, 5000),
(23, 'BRG023', 'Amplop Coklat', 1, NULL, 2000),
(24, 'BRG024', 'Kertas Karton', 1, NULL, 3500),
(25, 'BRG025', 'Lem UHU', 1, NULL, 14000),
(26, 'BRG026', 'Penggaris Fleksibel', 1, NULL, 7500),
(27, 'BRG027', 'Stempel Karet', 1, NULL, 25000),
(28, 'BRG028', 'Tinta Stempel', 1, NULL, 10000),
(29, 'BRG029', 'Buku Catatan', 1, NULL, 8000),
(30, 'BRG030', 'Stiker Label', 1, NULL, 4500),
(31, 'MKR-CHP-00', 'Chitato Sapi Panggang 75g', 2, NULL, 12000),
(32, 'MKR-LAY-00', 'Lays Rumput Laut 70g', 2, NULL, 11500),
(33, 'MKR-TAR-00', 'Taro Net Seaweed 68g', 2, NULL, 10000),
(34, 'MKR-PIL-00', 'Pilus Garuda Extra Pedas 90g', 2, NULL, 8000),
(35, 'MKR-CHE-00', 'Cheetos Beef 75g', 2, NULL, 11000),
(36, 'MKR-QUE-00', 'Qtela Singkong BBQ 75g', 2, NULL, 9000),
(37, 'MKR-CHO-00', 'Chochochos Pedas 80g', 2, NULL, 7500),
(38, 'MKR-NOB-00', 'Nobel Keju 90g', 2, NULL, 8500),
(39, 'MKR-KUS-01', 'Kusuka Crunch Seaweed 80g', 2, NULL, 9500),
(40, 'MKR-MRN-00', 'Mister Potato BBQ 85g', 2, NULL, 10500),
(41, 'MNR-COK-00', 'Coca-Cola Kaleng 330ml', 3, NULL, 8000),
(42, 'MNR-PEP-00', 'Pepsi Kaleng 330ml', 3, NULL, 7500),
(43, 'MNR-SPR-00', 'Sprite Kaleng 330ml', 3, NULL, 7500),
(44, 'MNR-FAN-00', 'Fanta Orange Kaleng 330ml', 3, NULL, 7500),
(45, 'MNR-AQU-00', 'Aqua Botol 600ml', 3, NULL, 5000),
(46, 'MNR-TEH-00', 'Teh Botol Sosro 500ml', 3, NULL, 6000),
(47, 'MNR-FRT-00', 'Frestea Lemon 450ml', 3, NULL, 6500),
(48, 'MNR-LEM-00', 'Le Minerale 600ml', 3, NULL, 4000),
(49, 'MNR-MZN-00', 'Mizone Citrus 500ml', 3, NULL, 8000),
(50, 'MNR-VIT-01', 'Vitamin Water 500ml', 3, NULL, 12000),
(51, '35467', 'Benang Sutra', 2, NULL, 250000);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'keras'),
(2, 'lunak'),
(3, 'adem');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `alamat` text,
  `no_telp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `id` int NOT NULL,
  `nomor_faktur` varchar(50) NOT NULL,
  `tanggal` date NOT NULL,
  `supplier_id` int NOT NULL,
  `total_bayar` decimal(15,2) DEFAULT '0.00',
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembelian`
--

INSERT INTO `pembelian` (`id`, `nomor_faktur`, `tanggal`, `supplier_id`, `total_bayar`, `keterangan`, `created_at`) VALUES
(1, 'TRE-2026-001', '2026-01-06', 2, 36000.00, NULL, '2026-01-06 15:28:26');

-- --------------------------------------------------------

--
-- Table structure for table `pembelian_detail`
--

CREATE TABLE `pembelian_detail` (
  `id` int NOT NULL,
  `pembelian_id` int NOT NULL,
  `barang_id` int NOT NULL,
  `harga_beli` decimal(15,2) NOT NULL,
  `jumlah` int NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembelian_detail`
--

INSERT INTO `pembelian_detail` (`id`, `pembelian_id`, `barang_id`, `harga_beli`, `jumlah`, `subtotal`) VALUES
(1, 1, 23, 6000.00, 1, 6000.00),
(2, 1, 45, 5000.00, 6, 30000.00);

-- --------------------------------------------------------

--
-- Table structure for table `penjualan`
--

CREATE TABLE `penjualan` (
  `id` int NOT NULL,
  `nomor_bukti` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `tanggal` date NOT NULL,
  `pelanggan_id` int DEFAULT NULL,
  `total_bayar` double NOT NULL DEFAULT '0',
  `status_bayar` enum('LUNAS','TAGIHAN') NOT NULL DEFAULT 'TAGIHAN'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `penjualan`
--

INSERT INTO `penjualan` (`id`, `nomor_bukti`, `tanggal`, `pelanggan_id`, `total_bayar`, `status_bayar`) VALUES
(1, '695c8b02a04cc', '2026-01-06', NULL, 775000, 'LUNAS');

-- --------------------------------------------------------

--
-- Table structure for table `penjualan_detail`
--

CREATE TABLE `penjualan_detail` (
  `id` int NOT NULL,
  `penjualan_id` int NOT NULL,
  `barang_id` int NOT NULL,
  `qty` int NOT NULL DEFAULT '1',
  `harga` double NOT NULL,
  `subtotal` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `penjualan_detail`
--

INSERT INTO `penjualan_detail` (`id`, `penjualan_id`, `barang_id`, `qty`, `harga`, `subtotal`) VALUES
(1, 1, 1, 5, 5000, 25000),
(2, 1, 51, 3, 250000, 750000);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int NOT NULL,
  `nama_supplier` varchar(100) NOT NULL,
  `alamat` text,
  `no_telp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `nama_supplier`, `alamat`, `no_telp`) VALUES
(1, 'PT. Nopal Sejati', 'ds. Muara kec.gunungjati kab.cirebon', '089781761545'),
(2, 'PT. Bajif Sonoan', 'Karang Reja', '089657256425');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2b$12$XSwXmrzWN66HL8wkGtX2VO.W4wjgIcaHf39q/T1yDLGBAM9qhSy.S', 'admin', '2026-01-06 03:53:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kodebrg` (`kode_barang`),
  ADD KEY `fk_barang_kategori` (`kategori_id`),
  ADD KEY `fk_barang_supplier` (`supplier_id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `pembelian_detail`
--
ALTER TABLE `pembelian_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pembelian_id` (`pembelian_id`),
  ADD KEY `barang_id` (`barang_id`);

--
-- Indexes for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_bukti` (`nomor_bukti`),
  ADD KEY `fk_penjualan_pelanggan` (`pelanggan_id`);

--
-- Indexes for table `penjualan_detail`
--
ALTER TABLE `penjualan_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_penjualan_detail_master` (`penjualan_id`),
  ADD KEY `fk_penjualan_detail_barang` (`barang_id`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pembelian_detail`
--
ALTER TABLE `pembelian_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `penjualan_detail`
--
ALTER TABLE `penjualan_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `fk_barang_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id_kategori`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_barang_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id_supplier`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id_supplier`);

--
-- Constraints for table `pembelian_detail`
--
ALTER TABLE `pembelian_detail`
  ADD CONSTRAINT `pembelian_detail_ibfk_1` FOREIGN KEY (`pembelian_id`) REFERENCES `pembelian` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pembelian_detail_ibfk_2` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`);

--
-- Constraints for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD CONSTRAINT `fk_penjualan_pelanggan` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `penjualan_detail`
--
ALTER TABLE `penjualan_detail`
  ADD CONSTRAINT `fk_penjualan_detail_barang` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_penjualan_detail_master` FOREIGN KEY (`penjualan_id`) REFERENCES `penjualan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `tis_lab`
--
CREATE DATABASE IF NOT EXISTS `tis_lab` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `tis_lab`;

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id` int NOT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `deskripsi` text,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id`, `nama_barang`, `harga`, `deskripsi`, `gambar`) VALUES
(1, 'Laptop Gaming ROG', 15000000, 'Laptop kencang untuk main game dan tugas TIS.', 'https://placehold.co/300x200?text=Laptop+Gaming'),
(2, 'Mouse Wireless', 150000, 'Mouse tanpa kabel anti ribet.', 'https://placehold.co/300x200?text=Mouse+Wireless'),
(3, 'Keyboard Mekanikal', 500000, 'Keyboard bunyi tek tek tek enak buat coding.', 'https://placehold.co/300x200?text=Keyboard+Mekanikal');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'admin', 'rahasia123'),
(2, 'dosen', 'tis2026');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- Database: `workshop_db`
--
CREATE DATABASE IF NOT EXISTS `workshop_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `workshop_db`;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`) VALUES
(1, 'Administrator', 'admin@socialmedia.com', 'admin123'),
(2, 'Sanjaya', 'sanjaya@mahasiswa.com', 'sanjaya2026'),
(3, 'Diva', 'diva@gmail.com', 'divacantik'),
(4, 'Nopal', 'nopal@yahoo.com', 'nopal123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
