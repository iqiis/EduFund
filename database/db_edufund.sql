-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 28, 2026 at 04:49 PM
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
-- Database: `db_edufund`
--

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_dana`
--

CREATE TABLE `pengajuan_dana` (
  `id` int(11) NOT NULL,
  `kode_pengajuan` varchar(25) NOT NULL,
  `user_nim` varchar(20) NOT NULL,
  `jenis_pendanaan` varchar(80) NOT NULL,
  `nominal` bigint(20) NOT NULL,
  `tenor_bulan` int(11) DEFAULT 1,
  `semester_tujuan` varchar(30) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `evidence` varchar(255) DEFAULT '-',
  `status` enum('DISETUJUI','MENUNGGU VERIFIKASI','CAIR','DITOLAK') DEFAULT 'MENUNGGU VERIFIKASI',
  `tanggal_pengajuan` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengajuan_dana`
--

INSERT INTO `pengajuan_dana` (`id`, `kode_pengajuan`, `user_nim`, `jenis_pendanaan`, `nominal`, `tenor_bulan`, `semester_tujuan`, `keterangan`, `evidence`, `status`, `tanggal_pengajuan`) VALUES
(1, 'EDF-2026-137', '103132430011', 'Beasiswa Prestasi Akademik', 3500000, 1, 'Semester 5 (2026/2027)', 'blablabla', '-', 'DITOLAK', '2026-12-15'),
(2, 'EDF-2026-993', '103132430004', 'Bantuan Biaya UKT / SPP', 2500000, 1, 'Semester 5 (2026/2027)', 'blablabla', '-', 'CAIR', '2026-12-15');

-- --------------------------------------------------------

--
-- Table structure for table `program_beasiswa`
--

CREATE TABLE `program_beasiswa` (
  `id_program` int(11) NOT NULL,
  `nama_program` varchar(150) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `nominal_dana` decimal(15,2) NOT NULL,
  `kuota_total` int(11) NOT NULL,
  `kuota_tersisa` int(11) NOT NULL,
  `minimal_semester` int(11) NOT NULL DEFAULT 1,
  `minimal_ipk` decimal(3,2) NOT NULL DEFAULT 0.00,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 1,
  `tanggal_buka` date DEFAULT NULL,
  `tanggal_tutup` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `username` varchar(50) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `institusi` varchar(120) NOT NULL,
  `program_studi` varchar(100) NOT NULL,
  `semester` int(11) DEFAULT 5,
  `plafon_maksimal` bigint(20) DEFAULT 15000000,
  `role` enum('MAHASISWA','ADMIN') DEFAULT 'MAHASISWA',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nim`, `username`, `nama_lengkap`, `email`, `password`, `institusi`, `program_studi`, `semester`, `plafon_maksimal`, `role`, `created_at`) VALUES
(1, 'ADM-001', 'admin', 'Administrator EduFund', 'admin@edufund.id', 'admin123', 'Telkom University Purwokerto', 'Manajemen Pendanaan', 0, 0, 'ADMIN', '2026-12-15 08:06:28'),
(2, '103132430011', 'balqis', 'Balqis Awaluna Rahmah', 'balqisawaluna@gmail.com', 'balqis123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA', '2026-12-15 08:06:28'),
(3, '103132430004', 'isna', 'Isna Farhah Umami', 'isnaumami24@gmail.com', 'isna123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA', '2026-12-15 08:06:28'),
(4, '103132400006', 'indy', 'Anindya Sukma Dwiyanda', 'anindyasd@gmail.com', 'indy123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA', '2026-12-15 08:06:28'),
(5, '103132400020', 'calya', 'Calya Alesita Putri Irawan', 'calyaalesita@gmail.com', 'calya123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA', '2026-12-15 08:06:28'),
(6, '103132400025', 'abid', 'Andi Abid', 'abid@gmail.com', 'abid123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA', '2026-12-15 08:06:28'),
(7, '2300123465', 'arif', 'Arif Mulya Putra', 'arif@student.telkomuniversity.ac.id', 'arif123', 'Telkom  University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA', '2026-12-15 10:27:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pengajuan_dana`
--
ALTER TABLE `pengajuan_dana`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pengajuan` (`kode_pengajuan`),
  ADD KEY `fk_pengajuan_user` (`user_nim`);

--
-- Indexes for table `program_beasiswa`
--
ALTER TABLE `program_beasiswa`
  ADD PRIMARY KEY (`id_program`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pengajuan_dana`
--
ALTER TABLE `pengajuan_dana`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `program_beasiswa`
--
ALTER TABLE `program_beasiswa`
  MODIFY `id_program` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pengajuan_dana`
--
ALTER TABLE `pengajuan_dana`
  ADD CONSTRAINT `fk_pengajuan_user` FOREIGN KEY (`user_nim`) REFERENCES `users` (`nim`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
