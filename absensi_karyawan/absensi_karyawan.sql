-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 04:09 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `absensi_karyawan`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id` int(11) NOT NULL,
  `karyawan_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `foto_masuk` varchar(255) DEFAULT NULL,
  `latitude_masuk` decimal(10,7) DEFAULT NULL,
  `longitude_masuk` decimal(10,7) DEFAULT NULL,
  `jam_pulang` time DEFAULT NULL,
  `foto_pulang` varchar(255) DEFAULT NULL,
  `latitude_pulang` decimal(10,7) DEFAULT NULL,
  `longitude_pulang` decimal(10,7) DEFAULT NULL,
  `status` enum('Hadir','Terlambat','Izin','Sakit') NOT NULL DEFAULT 'Hadir',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id`, `karyawan_id`, `tanggal`, `jam_masuk`, `foto_masuk`, `latitude_masuk`, `longitude_masuk`, `jam_pulang`, `foto_pulang`, `latitude_pulang`, `longitude_pulang`, `status`, `created_at`) VALUES
(1, 1, '2026-10-19', '22:51:11', NULL, NULL, NULL, '22:51:13', NULL, NULL, NULL, 'Terlambat', '2026-10-19 15:51:11'),
(3, 2, '2026-10-19', '23:12:26', 'uploads/absensi/selfie_ad0c26fec76d7c7f22868a1b35094f3b.jpg', -6.2169253, 106.8844862, NULL, NULL, NULL, NULL, 'Terlambat', '2026-10-19 16:12:26'),
(4, 3, '2026-10-19', '23:45:17', 'uploads/absensi/selfie_737e56e36195100fb94ca7c678a9aea9.jpg', -6.2169697, 106.8844624, '23:47:20', 'uploads/absensi/selfie_2bb02e4e6bb7561c81489f5eae4a8531.jpg', -6.2168890, 106.8844215, 'Terlambat', '2026-10-19 16:45:17'),
(5, 1, '2026-10-20', '19:56:26', 'uploads/absensi/selfie_91cdee5112cbc43ca12597a607a2c856.jpg', -6.2169253, 106.8844862, NULL, NULL, NULL, NULL, 'Terlambat', '2026-10-20 12:56:26'),
(6, 3, '2026-11-12', '19:46:26', 'uploads/absensi/selfie_373193746a39786717d49090abdcf093.jpg', -6.2169433, 106.8844973, '19:47:04', 'uploads/absensi/selfie_188c9d3848c0d0eca4a70ebf3079774b.jpg', -6.2168109, 106.8844635, 'Terlambat', '2026-11-12 12:46:26'),
(7, 4, '2026-11-12', '23:29:45', 'uploads/absensi/selfie_e70f967fa2947d35dc3292b390b02f20.jpg', -6.2167471, 106.8844465, '23:31:28', 'uploads/absensi/selfie_7ca46e6d233a9902ce2f897a723f59d5.jpg', -6.2167471, 106.8844465, 'Terlambat', '2026-11-12 16:29:45'),
(9, 2, '2026-11-12', '23:36:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Terlambat', '2026-11-12 16:36:34'),
(10, 5, '2026-11-12', '23:51:52', 'uploads/absensi/selfie_5038c8124e150d6a7bd8ac058e269816.jpg', -6.2166690, 106.8844369, '23:52:52', 'uploads/absensi/selfie_e2f6012cbf43942b4602bcb5056987ef.jpg', -6.2167442, 106.8844482, 'Terlambat', '2026-11-12 16:51:52'),
(11, 1, '2026-11-12', '23:57:34', NULL, NULL, NULL, '23:57:47', NULL, NULL, NULL, 'Terlambat', '2026-11-12 16:57:34'),
(12, 1, '2026-12-07', '21:29:46', 'uploads/absensi/selfie_a923ca6f4ca280c9cfa2d74bcf6b3928.jpg', -6.2165186, 106.8844724, '21:30:25', 'uploads/absensi/selfie_1e91d1e14f6656c6db36261131eeb815.jpg', -6.2165186, 106.8844724, 'Terlambat', '2026-12-07 14:29:46');

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `id` int(11) NOT NULL,
  `nip` varchar(30) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL DEFAULT 'Laki-laki',
  `departemen` varchar(100) NOT NULL,
  `jabatan` varchar(100) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` enum('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `foto_profil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id`, `nip`, `nama`, `jenis_kelamin`, `departemen`, `jabatan`, `no_hp`, `email`, `status`, `created_at`, `foto_profil`) VALUES
(1, 'N001', 'rizki', 'Laki-laki', 'marketing', 'sales', '082231437835', 'maul@gmail.com', 'Aktif', '2026-10-19 15:19:18', NULL),
(2, 'N002', 'ijot', 'Laki-laki', 'marketing', 'sales', '0822371469723', 'ijot@gmail.com', 'Aktif', '2026-10-19 16:10:33', NULL),
(3, 'N003', 'Dani', 'Laki-laki', 'Marketing', 'sales', '08331232134712', 'dani@gmail.com', 'Aktif', '2026-10-19 16:44:14', 'uploads/foto_karyawan/profil_3_0d0c0d8f9c17820936fcecd53b7bda5b.png'),
(4, 'N007', 'wulan', 'Perempuan', 'ketua kasir', 'kasir', '082236154728', 'wulan@gmail.com', 'Aktif', '2026-11-12 16:27:10', 'uploads/foto_karyawan/profil_4_0ff2863b8c3d8345ab5547b167afcc93.png'),
(5, 'N008', 'jajat', 'Laki-laki', 'ketua kasir', 'kasir', '0882232442764', 'jajat@gmail.com', 'Aktif', '2026-11-12 16:49:41', 'uploads/foto_karyawan/profil_5_96c4694ee8b24cbc7ea8b46404d9b3b1.png');

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan`
--

CREATE TABLE `pengajuan` (
  `id` int(11) NOT NULL,
  `karyawan_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `jenis` enum('Izin','Sakit') NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `status` enum('Menunggu','Disetujui','Ditolak') DEFAULT 'Menunggu',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_izin`
--

CREATE TABLE `pengajuan_izin` (
  `id` int(11) NOT NULL,
  `karyawan_id` int(11) NOT NULL,
  `jenis` enum('Izin','Cuti','Sakit') NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `alasan` text NOT NULL,
  `status` enum('Menunggu','Disetujui','Ditolak') NOT NULL DEFAULT 'Menunggu',
  `catatan_admin` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengajuan_izin`
--

INSERT INTO `pengajuan_izin` (`id`, `karyawan_id`, `jenis`, `tanggal_mulai`, `tanggal_selesai`, `alasan`, `status`, `catatan_admin`, `created_at`) VALUES
(1, 3, 'Izin', '2026-11-12', '2026-11-12', 'urusan keluarga', 'Disetujui', 'baik', '2026-11-12 12:54:57'),
(2, 4, 'Izin', '2026-11-12', '2026-11-13', 'ada keperluan keluarga', 'Disetujui', 'baik jaga kesehatan', '2026-11-12 16:32:26'),
(3, 5, 'Sakit', '2026-11-12', '2026-11-13', 'sakit', 'Disetujui', 'segerah sehat', '2026-11-12 16:53:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `karyawan_id` int(11) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','karyawan') DEFAULT 'karyawan',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `karyawan_id`, `nama`, `username`, `password`, `role`, `created_at`) VALUES
(1, NULL, 'Administrator', 'admin', '$2y$10$eaqylgu3WfXW9GBqzdciQuMPW7i.KytDEF.fiz25Easf3wytLVgmq', 'admin', '2026-10-19 14:51:21'),
(3, 1, '', 'rizki', '$2y$10$GA/ULwkKarMJJwEYDelQlOO1MVvQOaUP37q7uIQwVTnVRQolDdiHm', 'karyawan', '2026-10-19 15:32:01'),
(4, 2, '', 'ijoot', '$2y$10$JLXYRHb9g0tcJ108Dg5aC..nSBPnsMfs4fXcK/59n0EqhPpXYA3qS', 'karyawan', '2026-10-19 16:11:30'),
(5, 3, '', 'dani', '$2y$10$TLoDYDK48IWQtCIl/u0NeONC.2auqYARMyFpaILArdFkQKTosNWgW', 'karyawan', '2026-10-19 16:44:47'),
(6, 4, '', 'wulan', '$2y$10$.QJCOap4xvG.Lx8Gyb3fBeAmUn9xBVMfRwOb.THS1oh1Y2rLhhtqG', 'karyawan', '2026-11-12 16:27:57'),
(7, 5, '', 'jajat', '$2y$10$KfTw2MOm1mWqINffaqnnEeyd0kGaidEGejVFMUq8CeanX.5kbtdBm', 'karyawan', '2026-11-12 16:50:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unik_absensi_harian` (`karyawan_id`,`tanggal`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nip` (`nip`);

--
-- Indexes for table `pengajuan`
--
ALTER TABLE `pengajuan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `karyawan_id` (`karyawan_id`);

--
-- Indexes for table `pengajuan_izin`
--
ALTER TABLE `pengajuan_izin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `karyawan_id` (`karyawan_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengajuan`
--
ALTER TABLE `pengajuan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengajuan_izin`
--
ALTER TABLE `pengajuan_izin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `fk_absensi_karyawan` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pengajuan`
--
ALTER TABLE `pengajuan`
  ADD CONSTRAINT `pengajuan_ibfk_1` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
