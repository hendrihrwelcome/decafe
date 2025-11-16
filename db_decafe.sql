-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 15 Jun 2025 pada 15.58
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_decafe`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `reset_password`
--

CREATE TABLE `reset_password` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `reset_password`
--

INSERT INTO `reset_password` (`id`, `username`, `token`, `expires_at`, `created_at`) VALUES
(1, 'hibban.insani60@gmail.com', '1b9cbdeffecde7325eaec0e5b33fff938e9b88a808efca4c33a3a0619efdf184', '2025-06-06 18:22:52', '2025-06-06 15:22:52'),
(2, 'hibban.insani60@gmail.com', '47c30e87c2b796faa9a145e7e48daefc4eacabf1ec30606f067bc1b6db339af2', '2025-06-06 18:24:21', '2025-06-06 15:24:21'),
(3, 'hibban.insani60@gmail.com', 'f6ea6115acf9edef2a359044d839ccc8d9f74bbce398338bbfc33fff289d0f70', '2025-06-06 18:25:01', '2025-06-06 15:25:01'),
(4, 'hibban.insani60@gmail.com', 'a9aaaf215b5725e9f3d7653187eaa807d87bfbd5f3bd64e36327e4c30048d8e7', '2025-06-06 18:26:27', '2025-06-06 15:26:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_bayar`
--

CREATE TABLE `tb_bayar` (
  `id_bayar` bigint(19) NOT NULL,
  `nominal_uang` bigint(19) DEFAULT NULL,
  `total_bayar` bigint(19) DEFAULT NULL,
  `waktu_bayar` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `companycode` varchar(20) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `isdeleted` tinyint(4) DEFAULT NULL,
  `createdby` varchar(32) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `lastupdatedby` varchar(32) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tb_bayar`
--

INSERT INTO `tb_bayar` (`id_bayar`, `nominal_uang`, `total_bayar`, `waktu_bayar`, `companycode`, `status`, `isdeleted`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`) VALUES
(2412250146355, 1000000, 917000, '2024-12-26 06:31:08', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412250149725, 100000, 50000, '2024-12-26 06:36:03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412250158671, 2999998, 2813000, '2024-12-26 11:20:32', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412251441936, 150000, 125000, '2024-12-26 06:37:19', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412260231621, 200000, 150000, '2024-12-26 11:22:01', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412261418653, 200000, 175000, '2024-12-26 07:21:22', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412261734723, 50000, 30000, '2024-12-26 10:59:38', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412261805815, 50000, 30000, '2024-12-26 11:06:52', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412262220388, 200000, 160000, '2024-12-28 04:58:47', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412262306857, 400000, 399000, '2024-12-26 16:37:53', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412281337596, 350000, 340000, '2024-12-29 06:49:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412291635315, 100000, 50000, '2025-04-28 03:30:53', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2412291641851, 50000, 25000, '2025-06-08 10:36:57', NULL, 3, 0, 'hendrirahman040517@gmail.com', '2025-04-28 06:22:33', 'hendrirahman040517@gmail.com', '2025-04-28 06:22:33'),
(2412291705795, 100000, 66000, '2025-04-20 14:45:59', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2501042048786, 50000, 30000, '2025-01-04 13:50:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2501062029313, 150000, 125000, '2025-01-06 13:32:26', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2503091618512, 80000, 70000, '2025-04-20 14:44:59', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2504262348211, 50000, 15000, '2025-06-08 10:34:18', 'decafe', 3, 0, 'hendrirahman040517@gmail.com', '2025-04-28 11:28:49', 'hendrirahman040517@gmail.com', '2025-04-28 11:28:49'),
(2504270009567, 50000, 35000, '2025-06-08 10:37:01', 'companycode', 3, 0, 'hendrirahman040517@gmail.com', '2025-04-28 06:24:06', 'hendrirahman040517@gmail.com', '2025-04-28 06:24:06'),
(2504282301352, 400000, 300000, '2025-06-08 10:37:35', 'decafe', 3, 0, 'Hibban@gmail.com', '2025-06-08 16:18:00', 'Hibban@gmail.com', '2025-06-08 16:18:00'),
(2504282310549, 100000, 50000, '2025-06-08 10:37:05', 'decafe', 3, 0, 'vmddtm05@gmail.com', '2025-04-28 23:11:02', 'vmddtm05@gmail.com', '2025-04-28 23:11:02'),
(2504282314640, 1000000, 280000, '2025-06-08 10:37:15', 'decafe', 3, 0, 'hibbaninsani84@gmail.com', '2025-04-28 23:15:31', 'hibbaninsani84@gmail.com', '2025-04-28 23:15:31'),
(2504282320438, 600000, 550000, '2025-06-08 10:37:27', 'decafe', 3, 0, 'vmddtm05@gmail.com', '2025-04-28 23:22:31', 'vmddtm05@gmail.com', '2025-04-28 23:22:31'),
(2506080921797, 20000, 16000, '2025-06-08 10:37:39', 'decafe', 3, 0, 'Hibban@gmail.com', '2025-06-08 17:19:11', 'hibban.insani60@gmail.com', '2025-06-08 12:21:39'),
(2506080940304, 50000, 50000, '2025-06-08 10:37:43', 'decafe', 3, 0, 'Hibban@gmail.com', '2025-06-08 16:16:58', 'Hibban@gmail.com', '2025-06-08 16:16:58'),
(2506081013848, 200000, 120000, '2025-06-08 10:37:47', 'decafe', 3, 0, 'Hibban@gmail.com', '2025-06-08 16:00:55', 'Hibban@gmail.com', '2025-06-08 16:00:55'),
(2506081031751, NULL, 55000, '2025-06-15 13:55:14', NULL, 3, NULL, '36', '2025-06-15 20:55:14', NULL, NULL),
(2506081041831, 430000, 420000, '2025-06-08 10:38:54', 'decafe', 3, 0, 'Hibban@gmail.com', '2025-06-08 17:38:40', 'Hibban@gmail.com', '2025-06-08 17:38:40'),
(2506081041866, 1000000, 990000, '2025-06-14 16:40:45', 'decafe', 2, 0, 'hibban.insani60@gmail.com', '2025-06-11 00:32:01', 'hibban.insani60@gmail.com', '2025-06-11 00:32:01'),
(2506081042133, 800000, 770000, '2025-06-08 10:36:54', 'decafe', 3, 0, 'Hibban@gmail.com', '2025-06-08 15:51:41', 'Hibban@gmail.com', '2025-06-08 15:51:41'),
(2506081154287, 20000000, 18180000, '2025-06-08 10:34:40', 'decafe', 3, 0, 'hibban.insani60@gmail.com', '2025-06-08 16:57:56', 'hibban.insani60@gmail.com', '2025-06-08 12:01:24'),
(2506141818683, NULL, 10000, '2025-06-15 13:54:25', NULL, 3, NULL, '36', '2025-06-15 20:54:25', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_daftar_menu`
--

CREATE TABLE `tb_daftar_menu` (
  `id` int(10) NOT NULL,
  `foto` varchar(200) DEFAULT NULL,
  `nama_menu` varchar(200) DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `kategori` int(10) DEFAULT NULL,
  `harga` varchar(50) DEFAULT NULL,
  `stock` varchar(50) DEFAULT NULL,
  `companycode` varchar(20) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `isdeleted` tinyint(4) DEFAULT NULL,
  `createdby` varchar(32) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `lastupdatedby` varchar(32) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL,
  `action` enum('Tambah','Edit','Hapus') NOT NULL,
  `jenis_menu` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_daftar_menu`
--

INSERT INTO `tb_daftar_menu` (`id`, `foto`, `nama_menu`, `keterangan`, `kategori`, `harga`, `stock`, `companycode`, `status`, `isdeleted`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`, `action`, `jenis_menu`) VALUES
(19, '91077-14.png', 'Kepiting Saus Tiram', 'Seafood dari Laut Nusantara', 1, '45000', '50', NULL, NULL, 1, NULL, NULL, 'hibban.insani60@gmail.com', '2025-05-21 22:58:48', '', NULL),
(20, '25211-5.png', 'Es Timun Serut + Jelly', 'Timun dari Papua Nugini', 3, '10000', '23', NULL, NULL, 1, NULL, NULL, 'hibban.insani60@gmail.com', '2025-05-21 22:59:16', 'Hapus', NULL),
(21, '77994-2.png', 'Burger', 'Keju dengan tambahan daging sapi dari Afrika', 2, '25000', '42', NULL, NULL, 1, NULL, NULL, '', '2025-05-10 15:41:35', 'Hapus', NULL),
(22, '66472-3.png', 'Kari Kambing', 'Kambing dari Gunung Himalayaa', 1, '35000', '25', NULL, NULL, 0, NULL, NULL, NULL, '2025-05-10 15:49:57', 'Edit', NULL),
(23, '77510-12.png', 'Jus Mangga', 'Jus Mangga Thailand', 3, '15000', '35', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah', NULL),
(24, '68582-7.png', 'Bakso', 'Bakso Urat Special', 2, '25000', '150', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah', NULL),
(25, '74311-8.png', 'Nasi Uduk Khas Sunda', 'Asli Sunda', 1, '15000', '50', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah', NULL),
(27, '59470-6.png', 'Nasi Goreng', 'Nasi Goreng Seafood Special', 1, '35000', '50', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah', NULL),
(32, '14103-11.png', 'ice cream + Boba', 'ice cream', 8, '10000', '40', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah', NULL),
(34, '17813-4.png', 'Ice latte coffe', 'Italia', 13, '8000', '11', NULL, NULL, 0, NULL, NULL, 'hibban.insani60@gmail.com', '2025-05-21 23:31:25', 'Tambah', NULL),
(35, '51902-9.png', 'Lontong Sayur', 'Lontong Sayur Betawi', 14, '12000', '30', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah', NULL),
(37, '55371-1.png', 'Mie Goreng', 'Mie Goreng Seafood complete', 15, '20000', '53', NULL, NULL, 0, NULL, NULL, 'Admin', '2025-05-10 10:40:20', 'Edit', NULL),
(39, '81863-13.png', 'Jus Jeruk', 'Jeruk California', 3, '10000', '35', NULL, NULL, 1, NULL, NULL, '', '2025-05-10 15:46:32', 'Hapus', NULL),
(40, '17841-10.png', 'Teh hijau', 'Teh dengan Aroma Melatiaaaaaaadd', 6, '5007', '83', NULL, NULL, 0, NULL, NULL, NULL, '2025-05-10 15:49:23', 'Edit', NULL),
(44, '43797-13380092_15.png', 'Sate ayam', 'Ayam Kampung', 2, '55000', '100', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-27 01:37:22', '', '2025-05-10 15:28:36', '', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_kategori_menu`
--

CREATE TABLE `tb_kategori_menu` (
  `id_kat_menu` int(10) NOT NULL,
  `jenis_menu` int(10) DEFAULT NULL,
  `kategori_menu` varchar(50) DEFAULT NULL,
  `companycode` varchar(20) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `isdeleted` tinyint(1) DEFAULT NULL,
  `createdby` varchar(32) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `lastupdatedby` varchar(32) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL,
  `action` enum('Tambah','Edit','Hapus') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tb_kategori_menu`
--

INSERT INTO `tb_kategori_menu` (`id_kat_menu`, `jenis_menu`, `kategori_menu`, `companycode`, `status`, `isdeleted`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`, `action`) VALUES
(1, 1, 'Nasi', NULL, 1, 0, NULL, NULL, 'hibban.insani60@gmail.com', '2025-05-21 22:11:16', 'Edit'),
(2, 1, 'Snack', NULL, 1, 0, NULL, NULL, 'hibban.insani60@gmail.com', '2025-05-21 16:50:47', 'Edit'),
(3, 2, 'Jus', NULL, 1, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(4, 2, 'Kopi', NULL, 1, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(6, 2, 'Teh', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(7, 1, 'Nasi Padang', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(8, 2, 'Ice Cream', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(13, 2, 'Susu', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(14, 1, 'Lontong', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(15, 1, 'Mie', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(20, 2, 'Air Mineral', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-27 01:01:48', 'admin', '2025-05-10 10:11:02', 'Hapus'),
(36, 2, 'ES CAMPUR', 'your_company_code', 0, 1, 'admin', '2025-05-12 16:55:52', 'admin', '2025-05-12 16:56:01', 'Hapus');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_list_order`
--

CREATE TABLE `tb_list_order` (
  `id_list_order` int(10) NOT NULL,
  `menu` int(10) DEFAULT NULL,
  `kode_order` bigint(19) DEFAULT NULL,
  `jumlah` int(10) DEFAULT NULL,
  `catatan` varchar(300) DEFAULT NULL,
  `status` int(10) DEFAULT NULL,
  `companycode` varchar(20) DEFAULT NULL,
  `isdeleted` tinyint(4) DEFAULT NULL,
  `createdby` varchar(32) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `lastupdatedby` varchar(32) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tb_list_order`
--

INSERT INTO `tb_list_order` (`id_list_order`, `menu`, `kode_order`, `jumlah`, `catatan`, `status`, `companycode`, `isdeleted`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`) VALUES
(32, 39, 2412281337596, 7, 'Segera', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(33, 19, 2412281337596, 6, 'Pedas Asam manis', 2, NULL, NULL, NULL, NULL, NULL, NULL),
(34, 37, 2412291627307, 2, 'Mie Goreng Seafood', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(35, 34, 2412291627307, 1, 'jangan Terlalu Manis', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(36, 39, 2412291627307, 1, 'Gulanya jangan terlalu banyak', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(37, 22, 2412291632108, 1, '-', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(38, 25, 2412291641851, 1, 'Tambah Perkedel sama Jengkol', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, 39, 2412291641851, 1, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(40, 21, 2412291635315, 2, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(41, 24, 2412291705795, 2, 'Bakso Urat Special + Telur', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(42, 34, 2412291705795, 2, '-', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(43, 25, 2501042048786, 2, 'tidak pakai sambal', 2, NULL, NULL, NULL, NULL, NULL, NULL),
(44, 24, 2501062029313, 5, 'tambahannya pakai bakso urat dan telur', 2, NULL, NULL, NULL, NULL, NULL, NULL),
(45, 24, 2503091618512, 2, 'Bakso Komplit', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(46, 39, 2503091618512, 2, 'Mangga Thailand', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(47, 25, 2504262348211, 1, 'Pakai Jengkol + Perkedel', 1, 'decafe', 0, 'hendrirahman040517@gmail.com', '2025-04-26 19:06:50', 'hendrirahman040517@gmail.com', '2025-04-26 19:06:50'),
(48, 27, 2504270009567, 1, 'spesial', 1, 'decafe', 0, 'hendrirahman040517@gmail.com', '2025-04-26 19:11:05', 'hendrirahman040517@gmail.com', '2025-04-26 19:11:05'),
(49, 24, 2504270024485, 2, 'Bakso Spesial', 1, 'decafe', 0, 'hendrirahman040517@gmail.com', '2025-04-26 19:26:32', 'hendrirahman040517@gmail.com', '2025-04-26 19:26:32'),
(50, 21, 2504282310549, 2, '', 1, 'decafe', 0, 'vmddtm05@gmail.com', '2025-04-28 18:10:47', 'vmddtm05@gmail.com', '2025-04-28 18:10:47'),
(51, 22, 2504282314640, 8, '', 2, 'decafe', 0, 'hibbaninsani84@gmail.com', '2025-04-28 18:15:17', 'hibbaninsani84@gmail.com', '2025-04-28 18:15:17'),
(52, 21, 2504282320438, 22, '', 2, 'decafe', 0, 'vmddtm05@gmail.com', '2025-04-28 18:20:47', 'vmddtm05@gmail.com', '2025-04-28 18:20:47'),
(53, 20, 2505051953639, 65, 'Pedas', 1, 'decafe', 0, 'hibbaninsani84@gmail.com', '2025-05-05 14:54:57', 'hibbaninsani84@gmail.com', '2025-05-05 14:54:57'),
(54, 20, 2505092009887, 12, '', 1, 'decafe', 0, 'vmddtm05@gmail.com', '2025-05-09 15:09:59', 'vmddtm05@gmail.com', '2025-05-09 15:09:59'),
(55, 19, 2506080904203, 2, '222', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 09:17:09', 'Hibban@gmail.com', '2025-06-08 09:17:09'),
(56, 21, 2506080920196, 2, 'qw', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 09:21:08', 'Hibban@gmail.com', '2025-06-08 09:21:08'),
(57, 20, 2506080934634, 1, '', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 09:35:43', 'Hibban@gmail.com', '2025-06-08 09:35:43'),
(58, 39, 2506081013848, 12, 'qw', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 10:14:36', 'Hibban@gmail.com', '2025-06-08 10:14:36'),
(59, 22, 2506081042133, 22, '', 2, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 10:45:48', 'Hibban@gmail.com', '2025-06-08 10:45:48'),
(60, 24, 2506080940304, 2, 'awd', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 11:16:45', 'Hibban@gmail.com', '2025-06-08 11:16:45'),
(61, 21, 2504282301352, 12, 'aw', 2, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 11:17:50', 'Hibban@gmail.com', '2025-06-08 11:17:50'),
(62, 25, 2506081154287, 1212, 'wdadw', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 11:54:40', 'Hibban@gmail.com', '2025-06-08 11:54:40'),
(63, 34, 2506080921797, 2, '', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 12:18:42', 'Hibban@gmail.com', '2025-06-08 12:18:42'),
(64, 22, 2506081041831, 12, 'ad', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 12:38:08', 'Hibban@gmail.com', '2025-06-08 12:38:08'),
(65, 19, 2506081041866, 22, '', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-08 12:44:38', 'Hibban@gmail.com', '2025-06-08 12:44:38'),
(66, 44, 2506081031751, 1, '', 1, 'decafe', 0, 'hibban.insani60@gmail.com', '2025-06-12 06:51:49', 'hibban.insani60@gmail.com', '2025-06-12 06:51:49'),
(67, 20, 2506081018987, 1, '', 1, 'decafe', 0, 'hibban.insani60@gmail.com', '2025-06-13 20:28:38', 'hibban.insani60@gmail.com', '2025-06-13 20:28:38'),
(68, 20, 2506141818683, 1, '', 1, 'decafe', 0, 'Hibban@gmail.com', '2025-06-14 18:18:48', 'Hibban@gmail.com', '2025-06-14 18:18:48');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_order`
--

CREATE TABLE `tb_order` (
  `id_order` bigint(19) NOT NULL DEFAULT 0,
  `pelanggan` varchar(200) DEFAULT NULL,
  `meja` int(10) DEFAULT NULL,
  `pelayan` int(10) DEFAULT NULL,
  `waktu_order` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `companycode` varchar(20) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `isdeleted` tinyint(4) DEFAULT NULL,
  `createdby` varchar(32) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `lastupdateby` varchar(32) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `snap_token` varchar(255) DEFAULT NULL,
  `payment_status` varchar(50) DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_order`
--

INSERT INTO `tb_order` (`id_order`, `pelanggan`, `meja`, `pelayan`, `waktu_order`, `companycode`, `status`, `isdeleted`, `createdby`, `createddate`, `lastupdateby`, `lastupdateddate`, `id_user`, `snap_token`, `payment_status`) VALUES
(2412281337596, 'Afrizal', 10, 5, '2024-12-29 09:35:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2412291627307, 'mukti', 12, 5, '2024-12-29 09:35:19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2412291632108, 'Arif', 15, 5, '2024-12-29 09:35:22', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2412291635315, 'ojan', 20, 5, '2024-12-29 09:51:11', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2412291641851, 'Faiz', 16, 5, '2024-12-29 09:42:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2412291705795, 'Saepul', 7, 5, '2024-12-29 10:05:59', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2501042048786, 'sena', 51, 1, '2025-01-04 13:48:26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2501062029313, 'Radika basam', 12, 1, '2025-01-06 13:30:28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2503091618512, 'agus', 14, 1, '2025-03-09 09:19:40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 'pending'),
(2504262348211, 'H. Budi', 13, 1, '2025-04-26 16:48:56', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-26 18:48:56', 'hendrirahman040517@gmail.com', '2025-04-26 18:48:56', 0, NULL, 'pending'),
(2504270009567, 'Burhan', 4, 1, '2025-04-26 17:10:07', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-26 19:10:07', 'hendrirahman040517@gmail.com', '2025-04-26 19:10:07', 0, NULL, 'pending'),
(2504270024485, 'Mira', 17, 1, '2025-04-26 17:24:34', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-26 19:24:34', 'hendrirahman040517@gmail.com', '2025-04-26 19:24:34', 0, NULL, 'pending'),
(2504282259561, 'hibban', 1, 37, '2025-04-28 15:59:42', 'decafe', 1, 0, 'hibbaninsani84@gmail.com', '2025-04-28 17:59:42', 'hibbaninsani84@gmail.com', '2025-04-28 17:59:42', 0, NULL, 'pending'),
(2504282301352, 'hibban', 2, 37, '2025-06-08 07:03:31', 'decafe', 1, 0, 'hibbaninsani84@gmail.com', '2025-04-28 18:01:14', 'hibbaninsani84@gmail.com', '2025-04-28 18:01:14', 36, NULL, 'pending'),
(2504282301779, 'hibban', 2, 38, '2025-04-28 16:01:46', 'decafe', 1, 0, 'vmddtm05@gmail.com', '2025-04-28 18:01:46', 'vmddtm05@gmail.com', '2025-04-28 18:01:46', 0, NULL, 'pending'),
(2504282303439, 'hibban', 3, 38, '2025-04-28 16:03:40', 'decafe', 1, 0, 'vmddtm05@gmail.com', '2025-04-28 18:03:40', 'vmddtm05@gmail.com', '2025-04-28 18:03:40', 0, NULL, 'pending'),
(2504282305169, 'hibban', 2, 38, '2025-04-28 16:05:52', 'decafe', 1, 0, 'vmddtm05@gmail.com', '2025-04-28 18:05:52', 'vmddtm05@gmail.com', '2025-04-28 18:05:52', 0, NULL, 'pending'),
(2504282310549, 'w', 1, 38, '2025-04-28 16:10:39', 'decafe', 1, 0, 'vmddtm05@gmail.com', '2025-04-28 18:10:39', 'vmddtm05@gmail.com', '2025-04-28 18:10:39', 0, NULL, 'pending'),
(2504282314640, 'hibban', 9, 37, '2025-04-28 16:15:06', 'decafe', 1, 0, 'hibbaninsani84@gmail.com', '2025-04-28 18:15:06', 'hibbaninsani84@gmail.com', '2025-04-28 18:15:06', 0, NULL, 'pending'),
(2504282320438, 'hibban', 12, 38, '2025-04-28 16:20:39', 'decafe', 1, 0, 'vmddtm05@gmail.com', '2025-04-28 18:20:39', 'vmddtm05@gmail.com', '2025-04-28 18:20:39', 0, NULL, 'pending'),
(2505051953639, 'jjjj', 87, 37, '2025-05-05 12:53:47', 'decafe', 1, 0, 'hibbaninsani84@gmail.com', '2025-05-05 14:53:47', 'hibbaninsani84@gmail.com', '2025-05-05 14:53:47', 0, NULL, 'pending'),
(2505092009887, 'hibban', 3, 38, '2025-05-09 13:09:50', 'decafe', 1, 0, 'vmddtm05@gmail.com', '2025-05-09 15:09:50', 'vmddtm05@gmail.com', '2025-05-09 15:09:50', 0, NULL, 'pending'),
(2506080903558, 'g', 12, 36, '2025-06-08 07:03:48', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 09:03:48', 'Hibban@gmail.com', '2025-06-08 09:03:48', 0, NULL, 'pending'),
(2506080904203, 'g', 122, 36, '2025-06-08 07:04:38', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 09:04:38', 'Hibban@gmail.com', '2025-06-08 09:04:38', 0, NULL, 'pending'),
(2506080920196, 'g', 12, 36, '2025-06-08 07:20:58', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 09:20:58', 'Hibban@gmail.com', '2025-06-08 09:20:58', 0, NULL, 'pending'),
(2506080921797, 'sha', 100, 36, '2025-06-08 07:29:39', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 09:29:39', 'Hibban@gmail.com', '2025-06-08 09:29:39', 36, NULL, 'pending'),
(2506080934634, '2212', 22, 36, '2025-06-14 16:33:20', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 09:35:36', 'Hibban@gmail.com', '2025-06-08 09:35:36', 0, 'fdea77b2-4acf-4f6e-997e-5a892ea368f5', 'pending'),
(2506080940304, 'ttyt', 90, 36, '2025-06-08 07:45:30', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 09:45:30', 'Hibban@gmail.com', '2025-06-08 09:45:30', 36, NULL, 'pending'),
(2506081013848, 'stand', 1231, 36, '2025-06-08 08:14:21', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 10:14:21', 'Hibban@gmail.com', '2025-06-08 10:14:21', 36, NULL, 'pending'),
(2506081018987, 'ttyfff', 222, 36, '2025-06-14 05:16:01', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 10:26:19', 'Hibban@gmail.com', '2025-06-08 10:26:19', 36, '89f58416-4819-40c1-a0b7-9c0d1d782158', 'pending'),
(2506081031751, '231321', 123, 36, '2025-06-15 13:55:14', 'decafe', 0, 0, 'Hibban@gmail.com', '2025-06-08 10:32:13', 'Hibban@gmail.com', '2025-06-08 10:32:13', 36, '135a5491-917b-442a-87b8-c9a8da9ad6a2', 'pending'),
(2506081041831, '231321', 12231, 36, '2025-06-08 08:42:21', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 10:42:21', 'Hibban@gmail.com', '2025-06-08 10:42:21', 36, NULL, 'pending'),
(2506081041866, '231321', 123, 36, '2025-06-08 08:41:09', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 10:41:09', 'Hibban@gmail.com', '2025-06-08 10:41:09', 36, NULL, 'pending'),
(2506081042133, '33', 123, 36, '2025-06-08 09:29:15', 'decafe', 2, 0, 'Hibban@gmail.com', '2025-06-08 10:45:41', 'Hibban@gmail.com', '2025-06-08 10:45:41', 36, NULL, 'pending'),
(2506081154287, 'aadaw', 122, 36, '2025-06-08 09:54:32', 'decafe', 1, 0, 'Hibban@gmail.com', '2025-06-08 11:54:32', 'Hibban@gmail.com', '2025-06-08 11:54:32', 36, NULL, 'pending'),
(2506141818683, 'banins', 2, 36, '2025-06-15 13:54:25', 'decafe', 0, 0, 'Hibban@gmail.com', '2025-06-14 18:18:38', 'Hibban@gmail.com', '2025-06-14 18:18:38', 36, 'be754477-7a9d-43e8-87c8-56785f625a06', 'pending');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_riwayat_menu`
--

CREATE TABLE `tb_riwayat_menu` (
  `id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `action` varchar(50) NOT NULL,
  `createdby` varchar(100) NOT NULL,
  `createddate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_user`
--

CREATE TABLE `tb_user` (
  `id` int(10) NOT NULL,
  `nama` varchar(200) DEFAULT NULL,
  `username` varchar(200) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `level` int(10) DEFAULT NULL,
  `nohp` varchar(15) DEFAULT NULL,
  `alamat` varchar(300) DEFAULT NULL,
  `companycode` varchar(20) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `isdeleted` tinyint(4) DEFAULT NULL,
  `createdby` varchar(32) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `lastupdatedby` varchar(32) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL,
  `action` enum('Tambah','Edit','Hapus') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tb_user`
--

INSERT INTO `tb_user` (`id`, `nama`, `username`, `password`, `level`, `nohp`, `alamat`, `companycode`, `status`, `isdeleted`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`, `action`) VALUES
(1, 'Owner_Hendri Rahman', 'hendrirahman040517@gmail.com', '64149e15b097ffc2f67f000c6c459a27', 1, '085219383335', 'JL.Raya Sukses Rt/rw 002/001 Desa. Barokah Kec. Silih Asih Kab. Bekasi Prov. Jawa Barat', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(4, 'Ramdanu', 'ramdanu@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 1, '087870885518', 'Cibarusah, Bekasi Jawa Barat', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Tambah'),
(5, 'Zhuply Fajar Pamungkas', 'zhuplypamungkas@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 3, '082242463296', 'Engga Tau Kumaha Dewek beh lah', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Tambah'),
(19, 'A. Fauzi Ridlo', 'Fauziridlo@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 3, '089525801550', 'jl. cihampelas', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Tambah'),
(20, 'Tio Johan', 'Tiojohan@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 4, '085780533158', 'jl. karawang', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Tambah'),
(21, 'Sena', 'sena@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 4, '089514367767', 'jl. cikedokan', NULL, NULL, 0, NULL, NULL, NULL, NULL, 'Tambah'),
(22, 'Afrizal', 'Afrizal@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 2, '089525420312', 'kp. karang rahayu kec. karang bahagia', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Tambah'),
(34, 'ibnu', 'ibnu@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 3, '089645467890', 'jl. Kumaha maneh weh', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-26 23:33:31', 'hendrirahman040517@gmail.com', '2025-04-26 23:33:31', 'Tambah'),
(35, 'Regen', 'Regen@gmail.com', '5f4dcc3b5aa765d61d8327deb882cf99', 5, '085219383333', 'serangbarus', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-27 00:20:42', 'Hibban@gmail.com', '2025-06-08 12:59:49', 'Tambah'),
(36, 'hibban', 'Hibban@gmail.com', '202cb962ac59075b964b07152d234b70', 5, '083899938335', 'JL. jababeka vi cikarang timur', 'decafe', 1, 0, 'hendrirahman040517@gmail.com', '2025-04-28 19:23:49', 'Hibban@gmail.com', '2025-06-08 13:01:38', 'Edit'),
(37, 'hibban insani', 'hibbaninsani84@gmail.com', NULL, 1, NULL, NULL, NULL, 1, 0, 'Google OAuth', '2025-04-28 17:59:15', NULL, NULL, 'Tambah'),
(38, 'VMD DELTAMAS', 'vmddtm05@gmail.com', NULL, 2, NULL, NULL, NULL, 1, 1, 'Google OAuth', '2025-04-28 18:01:39', '', '2025-05-09 17:38:26', ''),
(45, 'Hibban Insani', 'hibban.insani60@gmail.com', '9f2fbb59dbbd2071d5da117db4e9a8e1', 1, NULL, NULL, NULL, 1, 0, 'Google OAuth', '2025-05-05 17:59:12', 'admin', '2025-05-10 01:41:04', 'Edit');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `reset_password`
--
ALTER TABLE `reset_password`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_bayar`
--
ALTER TABLE `tb_bayar`
  ADD PRIMARY KEY (`id_bayar`);

--
-- Indeks untuk tabel `tb_daftar_menu`
--
ALTER TABLE `tb_daftar_menu`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD KEY `FK_tb_daftar_menu_tb_kategori_menu` (`kategori`),
  ADD KEY `idx_jenis_menu` (`jenis_menu`);

--
-- Indeks untuk tabel `tb_kategori_menu`
--
ALTER TABLE `tb_kategori_menu`
  ADD PRIMARY KEY (`id_kat_menu`) USING BTREE,
  ADD KEY `idx_jenis_menu` (`jenis_menu`);

--
-- Indeks untuk tabel `tb_list_order`
--
ALTER TABLE `tb_list_order`
  ADD PRIMARY KEY (`id_list_order`),
  ADD KEY `menu` (`menu`),
  ADD KEY `order` (`kode_order`) USING BTREE;

--
-- Indeks untuk tabel `tb_order`
--
ALTER TABLE `tb_order`
  ADD PRIMARY KEY (`id_order`) USING BTREE,
  ADD KEY `pelayan` (`pelayan`),
  ADD KEY `companycode` (`companycode`);

--
-- Indeks untuk tabel `tb_riwayat_menu`
--
ALTER TABLE `tb_riwayat_menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_id` (`menu_id`);

--
-- Indeks untuk tabel `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `companycode` (`companycode`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `reset_password`
--
ALTER TABLE `reset_password`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tb_daftar_menu`
--
ALTER TABLE `tb_daftar_menu`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT untuk tabel `tb_kategori_menu`
--
ALTER TABLE `tb_kategori_menu`
  MODIFY `id_kat_menu` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT untuk tabel `tb_list_order`
--
ALTER TABLE `tb_list_order`
  MODIFY `id_list_order` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT untuk tabel `tb_riwayat_menu`
--
ALTER TABLE `tb_riwayat_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tb_daftar_menu`
--
ALTER TABLE `tb_daftar_menu`
  ADD CONSTRAINT `FK_tb_daftar_menu_tb_kategori_menu` FOREIGN KEY (`kategori`) REFERENCES `tb_kategori_menu` (`id_kat_menu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_list_order`
--
ALTER TABLE `tb_list_order`
  ADD CONSTRAINT `FK_tb_list_order_tb_daftar_menu` FOREIGN KEY (`menu`) REFERENCES `tb_daftar_menu` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_tb_list_order_tb_order` FOREIGN KEY (`kode_order`) REFERENCES `tb_order` (`id_order`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_order`
--
ALTER TABLE `tb_order`
  ADD CONSTRAINT `FK_tb_order_tb_user` FOREIGN KEY (`pelayan`) REFERENCES `tb_user` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tb_riwayat_menu`
--
ALTER TABLE `tb_riwayat_menu`
  ADD CONSTRAINT `tb_riwayat_menu_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `tb_daftar_menu` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
