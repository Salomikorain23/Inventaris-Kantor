-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Agu 2025 pada 07.22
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
-- Database: `inventaris_barang`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `kondisi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id`, `nama_barang`, `kategori`, `jumlah`, `kondisi`) VALUES
(3, 'Proyektor', 'Elektronik', 2, 'Rusak'),
(8, 'Pulpen', 'ATK', 30, 'Baik'),
(9, 'Komputer', 'Elektronik', 2, 'Baik'),
(10, 'Meja Kerja', 'Benda', 1, 'Rusak'),
(11, 'Printer', 'Elektronik', 4, 'Baik'),
(12, 'Kursi Kantor', 'Benda', 3, 'Baik'),
(13, 'Mesin fotokopi', 'Elektronik', 1, 'Baik'),
(14, 'Scanner', 'Elektronik', 1, 'Rusak'),
(15, 'Telepon kantor ', 'Elektronik', 1, 'Rusak'),
(16, 'Lemari arsip', 'Benda', 12, 'Baik'),
(17, 'Televisi ', 'Elektronik', 2, 'Baik'),
(18, 'Hp Iphone', 'Elektronik', 1, 'Baik'),
(19, 'laptop asus', 'Elektronik', 12, 'Rusak');

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan`
--

CREATE TABLE `laporan` (
  `id` int(11) NOT NULL,
  `total_barang` int(11) DEFAULT NULL,
  `barang_masuk` int(11) DEFAULT NULL,
  `barang_keluar` int(11) DEFAULT NULL,
  `total_peminjaman` int(11) DEFAULT NULL,
  `total_pengembalian` int(11) DEFAULT NULL,
  `status_verifikasi` varchar(50) DEFAULT NULL,
  `tanggal_verifikasi` date DEFAULT NULL,
  `diverifikasi_oleh` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `laporan`
--

INSERT INTO `laporan` (`id`, `total_barang`, `barang_masuk`, `barang_keluar`, `total_peminjaman`, `total_pengembalian`, `status_verifikasi`, `tanggal_verifikasi`, `diverifikasi_oleh`) VALUES
(1, 180, 35, 30, 15, 10, 'sudah', '2025-08-02', 'ojit');

-- --------------------------------------------------------

--
-- Struktur dari tabel `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `aktivitas` text DEFAULT NULL,
  `waktu` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id`, `username`, `role`, `aktivitas`, `waktu`) VALUES
(1, 'admin', 'admin', 'Login berhasil', '2025-07-23 17:27:25'),
(2, 'admin', 'admin', 'Menambahkan barang baru: Leptop Acer', '2025-07-23 17:28:22'),
(3, 'admin', 'admin', 'Menambahkan barang baru: Hp Iphone', '2025-07-23 17:28:44'),
(4, 'admin', 'admin', 'Menambahkan barang baru: Hp Iphone', '2025-07-23 17:29:16'),
(5, 'admin', 'admin', 'Logout', '2025-07-23 17:30:38'),
(6, 'admin', 'admin', 'Login berhasil', '2025-07-23 17:33:34'),
(7, 'admin', 'admin', 'Logout', '2025-07-23 17:34:15'),
(8, 'admin', 'admin', 'Login berhasil', '2025-07-23 17:45:56'),
(9, 'admin', 'admin', 'Logout', '2025-07-23 17:46:03'),
(10, 'admin', 'admin', 'Login berhasil', '2025-07-23 17:58:31'),
(11, 'admin', 'admin', 'Logout', '2025-07-23 17:59:20'),
(12, 'manajer', 'manajer', 'Login berhasil', '2025-07-23 18:05:35'),
(13, 'manajer', 'manajer', 'Logout', '2025-07-23 18:06:01'),
(14, 'admin', 'admin', 'Login berhasil', '2025-07-23 19:06:04'),
(15, 'admin', 'admin', 'Logout', '2025-07-23 19:24:14'),
(16, 'admin', 'admin', 'Login berhasil', '2025-07-23 19:24:17'),
(17, 'admin', 'admin', 'Logout', '2025-07-23 19:27:21'),
(18, 'manajer', 'manajer', 'Login berhasil', '2025-07-23 19:27:30'),
(19, 'manajer', 'manajer', 'Logout', '2025-07-23 19:27:43'),
(20, 'admin', 'admin', 'Login berhasil', '2025-07-23 19:27:48'),
(21, 'admin', 'admin', 'Logout', '2025-07-23 19:28:41'),
(22, 'admin', 'admin', 'Login berhasil', '2025-07-23 19:43:09'),
(23, 'admin', 'admin', 'Logout', '2025-07-23 19:43:16'),
(24, 'manajer', 'manajer', 'Login berhasil', '2025-07-23 20:02:46'),
(25, 'manajer', 'manajer', 'Logout', '2025-07-23 20:03:06'),
(26, 'manajer', 'manajer', 'Login berhasil', '2025-07-23 20:07:44'),
(27, 'manajer', 'manajer', 'Logout', '2025-07-23 20:08:01'),
(28, 'admin', 'admin', 'Login berhasil', '2025-07-23 20:08:39'),
(29, 'admin', 'admin', 'Logout', '2025-07-23 20:09:13'),
(30, 'admin', 'admin', 'Login berhasil', '2025-07-23 20:17:18'),
(31, 'admin', 'admin', 'Logout', '2025-07-23 20:17:23'),
(32, 'admin', 'admin', 'Login berhasil', '2025-07-23 21:13:26'),
(33, 'admin', 'admin', 'Logout', '2025-07-23 21:13:36'),
(34, 'manajer', 'manajer', 'Login berhasil', '2025-07-23 21:47:47'),
(35, 'manajer', 'manajer', 'Logout', '2025-07-23 21:48:45'),
(36, 'admin', 'admin', 'Login berhasil', '2025-07-23 21:49:00'),
(37, 'admin', 'admin', 'Logout', '2025-07-23 22:05:15'),
(38, 'admin', 'admin', 'Login berhasil', '2025-07-23 22:05:59'),
(39, 'admin', 'admin', 'Logout', '2025-07-23 22:06:04'),
(40, 'admin', 'admin', 'Login berhasil', '2025-07-23 22:12:21'),
(41, 'admin', 'admin', 'Logout', '2025-07-23 23:39:25'),
(42, 'admin', 'admin', 'Login berhasil', '2025-07-23 23:53:16'),
(43, 'admin', 'admin', 'Logout', '2025-07-23 23:53:24'),
(44, 'manajer', 'manajer', 'Login berhasil', '2025-07-24 00:00:27'),
(45, 'manajer', 'manajer', 'Logout', '2025-07-24 00:01:03'),
(46, 'admin', 'admin', 'Login berhasil', '2025-07-24 00:17:42'),
(47, 'admin', 'admin', 'Logout', '2025-07-24 00:17:47'),
(48, 'admin', 'admin', 'Login berhasil', '2025-07-24 00:29:54'),
(49, 'admin', 'admin', 'Logout', '2025-07-24 00:30:01'),
(50, 'admin', 'admin', 'Login berhasil', '2025-07-24 01:28:29'),
(51, 'admin', 'admin', 'Logout', '2025-07-24 01:28:35'),
(52, 'manajer', 'manajer', 'Login berhasil', '2025-07-24 01:29:02'),
(53, 'manajer', 'manajer', 'Logout', '2025-07-24 01:29:07'),
(54, 'admin', 'admin', 'Login berhasil', '2025-07-24 01:45:50'),
(55, 'admin', 'admin', 'Logout', '2025-07-24 01:45:58'),
(56, 'admin', 'admin', 'Login berhasil', '2025-07-24 02:09:26'),
(57, 'admin', 'admin', 'Logout', '2025-07-24 02:25:10'),
(58, 'manajer', 'manajer', 'Login berhasil', '2025-07-24 02:25:52'),
(59, 'manajer', 'manajer', 'Logout', '2025-07-24 02:26:07'),
(60, 'admin', 'admin', 'Login berhasil', '2025-07-24 02:28:31'),
(61, 'admin', 'admin', 'Logout', '2025-07-24 02:28:37'),
(62, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 10:09:37'),
(63, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 10:09:37'),
(64, 'Salomi Korain', 'admin', 'Logout', '2025-07-24 10:34:45'),
(65, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 10:35:31'),
(66, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 12:11:34'),
(67, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 12:22:46'),
(68, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 12:29:16'),
(69, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 12:40:59'),
(70, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 12:47:57'),
(71, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 12:47:57'),
(72, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 13:02:37'),
(73, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 13:10:53'),
(74, 'Salomi Korain', 'admin', 'Logout', '2025-07-24 13:32:58'),
(75, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-24 15:18:17'),
(76, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 12:52:56'),
(77, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 12:54:36'),
(78, 'Salomi Korain', 'admin', 'Logout', '2025-07-25 12:56:02'),
(79, 'Anita Korain', 'manajer', 'Login berhasil', '2025-07-25 12:57:43'),
(80, 'Anita Korain', 'manajer', 'Logout', '2025-07-25 12:59:54'),
(81, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 13:08:03'),
(82, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 14:44:13'),
(83, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 14:55:38'),
(84, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 14:57:45'),
(85, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 15:00:17'),
(86, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 15:16:06'),
(87, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 15:28:16'),
(88, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-25 15:34:37'),
(89, 'Anita Korain', 'manajer', 'Login berhasil', '2025-07-25 16:07:18'),
(90, 'Anita Korain', 'manajer', 'Login berhasil', '2025-07-25 16:17:45'),
(91, 'Anita Korain', 'manajer', 'Logout', '2025-07-25 16:18:09'),
(92, 'Salomi Korain', 'admin', 'Login berhasil', '2025-07-26 13:56:39'),
(93, 'Raint', 'admin', 'Login berhasil', '2025-07-29 09:25:55'),
(94, 'Raint', 'admin', 'Logout', '2025-07-29 09:30:29'),
(95, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 09:31:24'),
(96, 'Korain', 'manajer', 'Logout', '2025-07-29 09:37:37'),
(97, 'Raint', 'admin', 'Login berhasil', '2025-07-29 09:40:14'),
(98, 'Raint', 'admin', 'Logout', '2025-07-29 09:46:50'),
(99, 'Raint', 'admin', 'Login berhasil', '2025-07-29 09:47:19'),
(100, 'Raint', 'admin', 'Logout', '2025-07-29 09:47:54'),
(101, 'Raint', 'admin', 'Login berhasil', '2025-07-29 09:50:31'),
(102, 'Raint', 'admin', 'Logout', '2025-07-29 10:01:37'),
(103, 'yayan', 'manajer', 'Login berhasil', '2025-07-29 10:02:39'),
(104, 'yayan', 'manajer', 'Logout', '2025-07-29 10:10:30'),
(105, 'Raint', 'admin', 'Login berhasil', '2025-07-29 10:10:45'),
(106, 'Raint', 'admin', 'Logout', '2025-07-29 10:15:29'),
(107, 'Raint', 'admin', 'Login berhasil', '2025-07-29 10:16:03'),
(108, 'Raint', 'admin', 'Logout', '2025-07-29 10:16:12'),
(109, 'Raint', 'admin', 'Login berhasil', '2025-07-29 10:16:52'),
(110, 'Raint', 'admin', 'Logout', '2025-07-29 10:17:03'),
(111, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 10:17:33'),
(112, 'Korain', 'manajer', 'Logout', '2025-07-29 10:18:25'),
(113, 'user', 'admin', 'Login berhasil', '2025-07-29 10:22:07'),
(114, 'user', 'admin', 'Logout', '2025-07-29 10:45:35'),
(115, 'abc', 'admin', 'Login berhasil', '2025-07-29 10:47:40'),
(116, 'abc', 'admin', 'Logout', '2025-07-29 10:51:15'),
(117, 'abc', 'admin', 'Login berhasil', '2025-07-29 10:53:33'),
(118, 'abc', 'admin', 'Logout', '2025-07-29 11:03:42'),
(119, 'jaak', 'admin', 'Login berhasil', '2025-07-29 11:14:15'),
(120, 'jaak', 'admin', 'Logout', '2025-07-29 11:25:39'),
(121, 'sai', 'manajer', 'Login berhasil', '2025-07-29 11:26:09'),
(122, 'sai', 'manajer', 'Logout', '2025-07-29 11:28:23'),
(123, 'Raint', 'admin', 'Login berhasil', '2025-07-29 15:01:17'),
(124, 'Raint', 'admin', 'Login berhasil', '2025-07-29 15:44:05'),
(125, 'Raint', 'admin', 'Login berhasil', '2025-07-29 16:15:48'),
(126, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 16:51:25'),
(127, 'Raint', 'admin', 'Login berhasil', '2025-07-29 16:51:41'),
(128, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 17:00:07'),
(129, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:00:20'),
(130, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:01:58'),
(131, 'Raint', 'admin', 'Logout', '2025-07-29 17:02:02'),
(132, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 17:02:41'),
(133, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:03:16'),
(134, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:03:26'),
(135, 'Raint', 'admin', 'Logout', '2025-07-29 17:03:30'),
(136, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:04:04'),
(137, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:04:12'),
(138, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:05:17'),
(139, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:05:53'),
(140, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:05:56'),
(141, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:06:21'),
(142, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:07:16'),
(143, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:07:24'),
(144, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:32:48'),
(145, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:32:57'),
(146, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:33:02'),
(147, 'Raint', 'admin', 'Logout', '2025-07-29 17:34:00'),
(148, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:34:10'),
(149, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:37:31'),
(150, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:37:36'),
(151, 'Raint', 'admin', 'Login berhasil', '2025-07-29 17:37:40'),
(152, 'Raint', 'admin', 'Logout', '2025-07-29 17:37:43'),
(153, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:38:12'),
(154, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:44:48'),
(155, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 17:46:48'),
(156, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:19:59'),
(157, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:20:05'),
(158, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:20:49'),
(159, 'Raint', 'admin', 'Login berhasil', '2025-07-29 18:20:52'),
(160, 'Raint', 'admin', 'Logout', '2025-07-29 18:20:57'),
(161, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:21:10'),
(162, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 18:23:43'),
(163, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:43:48'),
(164, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:44:35'),
(165, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:45:33'),
(166, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:57:13'),
(167, 'Onha', 'manajer', 'Login berhasil', '2025-07-29 18:57:20'),
(168, 'Raint', 'admin', 'Login berhasil', '2025-07-29 18:57:30'),
(169, 'Raint', 'admin', 'Logout', '2025-07-29 18:58:49'),
(170, 'Nojit', 'manajer', 'Login berhasil', '2025-07-29 19:00:35'),
(171, 'Raint', 'admin', 'Login berhasil', '2025-07-29 19:06:48'),
(172, 'Raint', 'admin', 'Logout', '2025-07-29 19:07:11'),
(173, 'Nojit', 'manajer', 'Login berhasil', '2025-07-29 19:09:55'),
(174, 'Raint', 'admin', 'Login berhasil', '2025-07-29 19:14:07'),
(175, 'Raint', 'admin', 'Logout', '2025-07-29 19:14:37'),
(176, 'Raint', 'admin', 'Login berhasil', '2025-07-29 19:16:55'),
(177, 'Raint', 'admin', 'Logout', '2025-07-29 19:16:58'),
(178, 'Raint21', 'manajer', 'Login berhasil', '2025-07-29 19:17:31'),
(179, 'user2', 'manajer', 'Login berhasil', '2025-07-29 19:19:16'),
(180, 'user2', 'manajer', 'Login berhasil', '2025-07-29 19:19:38'),
(181, 'Raint', 'admin', 'Login berhasil', '2025-07-29 19:24:40'),
(182, 'Raint', 'admin', 'Logout', '2025-07-29 19:24:48'),
(183, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 19:25:30'),
(184, 'Raint', 'admin', 'Login berhasil', '2025-07-29 19:46:17'),
(185, 'Raint', 'admin', 'Logout', '2025-07-29 19:47:11'),
(186, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 19:49:34'),
(187, 'Raint', 'admin', 'Login berhasil', '2025-07-29 19:50:24'),
(188, 'Raint', 'admin', 'Logout', '2025-07-29 19:50:29'),
(189, 'Raintina', 'manajer', 'Login berhasil', '2025-07-29 19:50:57'),
(190, 'Natex', 'manajer', 'Login berhasil', '2025-07-29 20:16:47'),
(191, 'Natex', 'manajer', 'Login berhasil', '2025-07-29 20:19:18'),
(192, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 20:20:13'),
(193, 'Raint', 'admin', 'Login berhasil', '2025-07-29 20:55:08'),
(194, 'Raint', 'admin', 'Logout', '2025-07-29 20:55:15'),
(195, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 20:55:51'),
(196, 'Raint', 'admin', 'Login berhasil', '2025-07-29 21:07:28'),
(197, 'Raint', 'admin', 'Logout', '2025-07-29 21:12:30'),
(198, 'manajer2', 'manajer', 'Login berhasil', '2025-07-29 21:14:24'),
(199, 'manajer2', 'manajer', 'Login berhasil', '2025-07-29 21:18:27'),
(200, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 22:23:01'),
(201, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 22:23:12'),
(202, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 22:23:18'),
(203, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 22:59:47'),
(204, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 23:00:14'),
(205, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 23:03:14'),
(206, 'Raint', 'manajer', 'Login berhasil', '2025-07-29 23:03:27'),
(207, 'Raint', 'manajer', 'Login berhasil', '2025-07-29 23:03:34'),
(208, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 23:04:32'),
(209, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 23:25:09'),
(210, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 23:25:17'),
(211, 'Korain', 'manajer', 'Login berhasil', '2025-07-29 23:49:18'),
(212, 'Raint', 'manajer', 'Login berhasil', '2025-07-29 23:49:42'),
(213, 'Korain', 'manajer', 'Login berhasil', '2025-08-02 12:03:05'),
(214, 'korain', 'manajer', 'Login berhasil', '2025-08-02 12:10:53'),
(215, 'afrida', 'admin', 'Login berhasil', '2025-08-02 12:23:33'),
(216, 'afrida', 'admin', 'Logout', '2025-08-02 12:25:30'),
(217, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:27:55'),
(218, 'afrida', 'admin', 'Login berhasil', '2025-08-02 12:39:13'),
(219, 'afrida', 'admin', 'Logout', '2025-08-02 12:39:26'),
(220, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:39:45'),
(221, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:42:25'),
(222, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:45:22'),
(223, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:49:47'),
(224, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:50:46'),
(225, 'afrida', 'admin', 'Login berhasil', '2025-08-02 12:55:50'),
(226, 'afrida', 'admin', 'Logout', '2025-08-02 12:55:56'),
(227, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 12:56:02'),
(228, 'afrida', 'admin', 'Login berhasil', '2025-08-02 13:04:17'),
(229, 'afrida', 'admin', 'Logout', '2025-08-02 13:04:21'),
(230, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 13:04:25'),
(231, 'ojit', 'manajer', 'Logout', '2025-08-02 13:05:26'),
(232, 'afrida', 'admin', 'Login berhasil', '2025-08-02 13:05:30'),
(233, 'afrida', 'admin', 'Login berhasil', '2025-08-02 13:41:13'),
(234, 'afrida', 'admin', 'Logout', '2025-08-02 14:04:01'),
(235, 'ojit', 'manajer', 'Login berhasil', '2025-08-02 14:04:05'),
(236, 'ojit', 'manajer', 'Memverifikasi laporan ID: 1', '2025-08-02 14:22:51'),
(237, 'ojit', 'manajer', 'Logout', '2025-08-02 14:34:59'),
(238, 'afrida', 'admin', 'Login berhasil', '2025-08-02 14:35:04'),
(239, 'afrida', 'admin', 'Logout', '2025-08-02 14:35:57'),
(240, 'afrida', 'admin', 'Login berhasil', '2025-08-03 16:50:46'),
(241, 'afrida', 'admin', 'Login berhasil', '2025-08-03 16:58:44'),
(242, 'afrida', 'admin', 'Login berhasil', '2025-08-03 17:09:59'),
(243, 'afrida', 'admin', 'Logout', '2025-08-03 17:16:18'),
(244, 'ojit', 'manajer', 'Login berhasil', '2025-08-03 17:16:22'),
(245, 'ojit', 'manajer', 'Logout', '2025-08-03 17:16:50'),
(246, 'afrida', 'admin', 'Login berhasil', '2025-08-04 12:36:32'),
(247, 'afrida', 'admin', 'Logout', '2025-08-04 12:38:04'),
(248, 'ojit', 'manajer', 'Login berhasil', '2025-08-04 12:38:11'),
(249, 'ojit', 'manajer', 'Login berhasil', '2025-08-04 18:10:25'),
(250, 'ojit', 'manajer', 'Logout', '2025-08-04 18:10:43'),
(251, 'afrida', 'admin', 'Login berhasil', '2025-08-04 18:10:48'),
(252, 'afrida', 'admin', 'Logout', '2025-08-04 18:12:12'),
(253, 'afrida', 'admin', 'Login berhasil', '2025-08-05 09:33:52'),
(254, 'afrida', 'admin', 'Logout', '2025-08-05 09:34:16'),
(255, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 09:34:22'),
(256, 'ojit', 'manajer', 'Logout', '2025-08-05 09:59:33'),
(257, 'afrida', 'admin', 'Login berhasil', '2025-08-05 09:59:38'),
(258, 'afrida', 'admin', 'Login berhasil', '2025-08-05 10:00:49'),
(259, 'afrida', 'admin', 'Login berhasil', '2025-08-05 10:10:57'),
(260, 'afrida', 'admin', 'Logout', '2025-08-05 10:11:32'),
(261, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 10:11:37'),
(262, 'ojit', 'manajer', 'Logout', '2025-08-05 10:14:33'),
(263, 'afrida', 'admin', 'Login berhasil', '2025-08-05 10:38:39'),
(264, 'afrida', 'admin', 'Login berhasil', '2025-08-05 10:39:11'),
(265, 'afrida', 'admin', 'Logout', '2025-08-05 10:42:59'),
(266, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 10:43:04'),
(267, 'ojit', 'manajer', 'Logout', '2025-08-05 10:43:19'),
(268, 'afrida', 'admin', 'Login berhasil', '2025-08-05 10:43:27'),
(269, 'afrida', 'admin', 'Logout', '2025-08-05 10:44:50'),
(270, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 10:44:54'),
(271, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 10:50:47'),
(272, 'afrida', 'admin', 'Login berhasil', '2025-08-05 11:00:08'),
(273, 'afrida', 'admin', 'Logout', '2025-08-05 11:05:09'),
(274, 'aa', 'manajer', 'Login berhasil', '2025-08-05 11:05:46'),
(275, 'aa', 'manajer', 'Logout', '2025-08-05 11:09:13'),
(276, 'afrida', 'admin', 'Login berhasil', '2025-08-05 11:09:19'),
(277, 'afrida', 'admin', 'Logout', '2025-08-05 11:13:41'),
(278, 'aa', 'manajer', 'Login berhasil', '2025-08-05 11:13:51'),
(279, 'aa', 'manajer', 'Logout', '2025-08-05 11:19:09'),
(280, 'afrida', 'admin', 'Login berhasil', '2025-08-05 11:19:16'),
(281, 'afrida', 'admin', 'Logout', '2025-08-05 11:19:43'),
(282, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 11:19:47'),
(283, 'afrida', 'admin', 'Login berhasil', '2025-08-05 11:26:37'),
(284, 'afrida', 'admin', 'Logout', '2025-08-05 11:26:46'),
(285, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 11:26:50'),
(286, 'ojit', 'manajer', 'Logout', '2025-08-05 11:41:57'),
(287, 'afrida', 'admin', 'Login berhasil', '2025-08-05 11:42:28'),
(288, 'afrida', 'admin', 'Login berhasil', '2025-08-05 11:47:26'),
(289, 'afrida', 'admin', 'Logout', '2025-08-05 11:49:30'),
(290, 'ojit', 'manajer', 'Login berhasil', '2025-08-05 11:49:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` int(11) NOT NULL,
  `nama_peminjam` varchar(100) DEFAULT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `tanggal_pinjam` date DEFAULT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `peminjaman`
--

INSERT INTO `peminjaman` (`id`, `nama_peminjam`, `nama_barang`, `tanggal_pinjam`, `tanggal_kembali`, `status`) VALUES
(1, 'Omhy Raint', 'Proyektor', '2025-07-23', '2025-07-29', 'Dipinjam'),
(2, 'Raina', 'Leptop Acer', '2025-07-22', '2025-07-30', 'Dipinjam'),
(3, 'Rudi', 'Scanner', '2025-07-27', '2025-07-29', 'Dipinjam'),
(4, 'Rani Hara', 'Komputer', '2025-07-29', '2025-07-30', 'Dipinjam'),
(5, 'fais', 'Lemari arsip', '2025-07-20', '2025-07-29', 'Dipinjam'),
(6, 'Korain', 'Komputer', '2025-08-04', '2025-08-05', 'Dipinjam'),
(7, 'Yanti', 'Scanner', '2025-08-05', '2025-08-06', 'Dipinjam'),
(8, 'Hani', 'Komputer', '2025-08-07', '2025-08-09', 'Dipinjam'),
(9, 'Fani', 'Pulpen', '2025-09-01', '2025-09-02', 'Dipinjam'),
(10, 'Natex', 'Lemari arsip', '2025-09-03', '2025-09-04', 'Dipinjam'),
(11, 'Rudi', 'Komputer', '2025-08-12', '2025-08-19', 'Dipinjam');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id` int(11) NOT NULL,
  `nama_peminjam` varchar(100) DEFAULT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `tanggal_pinjam` date DEFAULT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `kondisi_barang` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengembalian`
--

INSERT INTO `pengembalian` (`id`, `nama_peminjam`, `nama_barang`, `tanggal_pinjam`, `tanggal_kembali`, `kondisi_barang`) VALUES
(1, 'Omhy Raint', 'Proyektor', '2025-07-23', '2025-07-29', 'Baik'),
(2, 'Rani Hara', 'Komputer', '2025-07-29', '2025-07-30', 'Baik'),
(3, 'Korain', 'Komputer', '2025-08-04', '2025-08-05', 'Rusak'),
(4, 'Rani Hara', 'Komputer', '2025-07-27', '2025-07-29', 'Baik'),
(5, 'Rudi', 'Scanner', '2025-07-27', '2025-07-29', 'Rusak'),
(6, 'fais', 'Lemari arsip', '2025-07-20', '2025-07-29', 'Rusak'),
(7, 'Hani', 'Komputer', '2025-08-07', '2025-08-09', 'Rusak'),
(8, 'Fani', 'Pulpen', '2025-09-01', '2025-09-02', 'Rusak'),
(9, 'Natex', 'Lemari arsip', '2025-09-03', '2025-09-04', 'Baik');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT 'user.png',
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `nama`, `foto`, `password`, `role`, `created_at`, `updated_at`) VALUES
(65, 'afrida', 'Afrida', '1754114752_3b6cae1fa5a950c2dd5f.jpg', '$2y$10$IRuDKlDyh9wRLn3Mrej8DOqAS0VNvPvFFtU0nfdtZwskgkGJtwl5i', 'admin', '2025-08-02 05:22:17', '2025-08-02 06:05:52'),
(66, 'ojit', 'Ojit', '1754114716_c41c44df2f5bf680fe47.jpg', '$2y$10$UVuRx5Ry1j0KvC4gR3doCO8r92RYIsxfLiT/KmoJ.x7kDeHeP/tEO', 'manajer', '2025-08-02 05:26:32', '2025-08-02 06:05:17'),
(67, 'aa', NULL, 'user.png', '$2y$10$bleZbC8V.Kpxkp9Cb3Q60eH.kZ.Np2jlk/GF.JMTT/xLB2vz5ZfYC', 'manajer', '2025-08-05 04:05:41', '2025-08-05 04:05:41');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=291;

--
-- AUTO_INCREMENT untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
