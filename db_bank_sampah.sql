-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 05, 2026 at 04:45 PM
-- Server version: 8.0.30
-- PHP Version: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_bank_sampah`
--

-- --------------------------------------------------------

--
-- Table structure for table `setor`
--

CREATE TABLE `setor` (
  `id` int NOT NULL,
  `nama_nasabah` varchar(50) NOT NULL,
  `nama_petugas` varchar(50) DEFAULT NULL,
  `jenis_sampah` varchar(100) NOT NULL,
  `kategori_sampah` enum('anorganik','organik') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `berat_sampah` float NOT NULL,
  `tanggal_setor` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `setor`
--

INSERT INTO `setor` (`id`, `nama_nasabah`, `nama_petugas`, `jenis_sampah`, `kategori_sampah`, `berat_sampah`, `tanggal_setor`, `created_at`, `updated_at`) VALUES
(1, 'Budi Santoso', 'Andi Petugas', 'Botol Plastik', 'anorganik', 2.5, '2026-01-01', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(2, 'Siti Aminah', 'Andi Petugas', 'Kardus', 'anorganik', 4.2, '2026-01-02', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(3, 'Ahmad Fauzi', 'Rina Petugas', 'Kaleng Aluminium', 'anorganik', 1.8, '2026-01-02', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(4, 'Dewi Lestari', 'Rina Petugas', 'Sisa Makanan', 'organik', 3.6, '2026-01-03', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(5, 'Rizki Pratama', 'Andi Petugas', 'Daun Kering', 'organik', 5, '2026-01-03', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(6, 'Ani Wijaya', 'Rina Petugas', 'Botol Kaca', 'anorganik', 2.1, '2026-01-04', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(7, 'Hendra Saputra', 'Andi Petugas', 'Kertas HVS', 'anorganik', 3.3, '2026-01-04', '2026-01-05 14:04:32', '2026-01-05 14:04:32'),
(8, 'Nurul Hidayah', 'Rina Petugas', 'Kulit Buah', 'organik', 1.9, '2026-01-05', '2026-01-05 14:04:32', '2026-01-05 14:04:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `setor`
--
ALTER TABLE `setor`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `setor`
--
ALTER TABLE `setor`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
