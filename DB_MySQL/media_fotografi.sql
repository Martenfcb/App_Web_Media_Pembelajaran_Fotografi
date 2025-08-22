-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Agu 2025 pada 10.42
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
-- Database: `media_fotografi`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `log_name` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_type` varchar(255) DEFAULT NULL,
  `event` varchar(255) DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `causer_type` varchar(255) DEFAULT NULL,
  `causer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `batch_uuid` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `capaian`
--

CREATE TABLE `capaian` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `materi_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `capaians`
--

CREATE TABLE `capaians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `materi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `video_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `materi_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content` text NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `comments`
--

INSERT INTO `comments` (`id`, `materi_id`, `user_id`, `content`, `parent_id`, `created_at`, `updated_at`) VALUES
(31, 5, 2, 'dasda', NULL, '2025-07-21 04:05:01', '2025-07-21 04:05:01'),
(32, 4, 2, 'dsadasd', NULL, '2025-07-21 12:52:56', '2025-07-21 12:52:56'),
(33, 14, 2, 'hhh', NULL, '2025-07-25 04:11:10', '2025-07-25 04:11:10'),
(35, 14, 3, 'DADDASDAD', NULL, '2025-07-31 09:04:23', '2025-07-31 09:04:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `diskusi`
--

CREATE TABLE `diskusi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `isi` text NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'Siswa',
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `galeri`
--

CREATE TABLE `galeri` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `galeri`
--

INSERT INTO `galeri` (`id`, `user_id`, `judul`, `deskripsi`, `file`, `created_at`, `updated_at`) VALUES
(64, 3, 'Fotografi Jalanan', 'Momen candid di pusat kota.', 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(66, 3, 'Petualangan Kamera', 'Travel photography di pegunungan.', 'https://images.unsplash.com/photo-1483721310020-03333e577078?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(72, 3, 'Lensa Close-up', 'Detail lensa fotografi dari dekat.', 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(74, 3, 'Peralatan Studio', 'Pencahayaan dan reflektor profesional.', 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(80, 3, 'Landscape Sunrise', 'Pemandangan pagi hari berkabut.', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(81, 3, 'Kamera di Hutan', 'Menangkap alam liar.', 'https://images.unsplash.com/photo-1549921296-3ec9298eaa4b?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(83, 3, 'Kamera Fujifilm X-T', 'Gaya retro, hasil modern.', 'https://images.unsplash.com/photo-1592194996308-7b43878e84a6?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(84, 3, 'Pemotretan Keluarga', 'Momennya tak ternilai.', 'https://images.pexels.com/photos/1648396/pexels-photo-1648396.jpeg', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(85, 3, 'Hitam Putih Artistik', 'BW tone dengan kedalaman makna.', 'https://images.pexels.com/photos/736716/pexels-photo-736716.jpeg', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(88, 3, 'Kamera GoPro', 'Tahan air, ekstrem, kecil.', 'https://images.unsplash.com/photo-1599566150163-29194dcaad36?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(89, 3, 'Pemotretan Fashion', 'High key lighting dan wardrobe lengkap.', 'https://images.pexels.com/photos/2065200/pexels-photo-2065200.jpeg', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(90, 3, 'Kamera di Pantai', 'Outdoor shoot saat senja.', 'https://images.unsplash.com/photo-1593642634315-48f5414c3ad9?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(91, 3, 'Komunitas Fotografer', 'Diskusi dan workshop.', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(92, 3, 'Kamera Action', 'Cocok untuk vlog atau dokumentasi.', 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(93, 3, 'Siluet Fotografer', 'Golden hour dan bayangan manusia.', 'https://images.unsplash.com/photo-1508672019048-805c876b67e2?auto=format&fit=crop&w=800&q=80', '2025-06-30 22:15:50', '2025-06-30 22:15:50'),
(94, 2, 'ddddddddddddddddddddkkkkkkkkkkkkkk', 'ddddddddddddddddddddddddddd', 'galeri/oEmhKnclOG9fz32lunWoLwUnO9nh8AChhiKW66Vp.jpg', '2025-06-30 15:30:26', '2025-06-30 15:30:52'),
(95, 2, 'dasda', 'dsadasda', 'galeri/KK8zi9qH7ASeek73jvNXv7H447vqy213KF5gQFMg.jpg', '2025-06-30 15:34:15', '2025-06-30 15:34:15'),
(100, 2, 'siswa', 'ini adalah karya siswa', 'galeri/7JRqykXyGOZp9nSZGWdpwSObDuzz7OTmja4SnhlD.jpg', '2025-07-31 09:41:30', '2025-07-31 09:41:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `hasil_kuis`
--

CREATE TABLE `hasil_kuis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `kuis_id` bigint(20) UNSIGNED NOT NULL,
  `nilai` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `skor` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `hasil_kuis`
--

INSERT INTO `hasil_kuis` (`id`, `user_id`, `kuis_id`, `nilai`, `created_at`, `updated_at`, `skor`) VALUES
(28, 7, 197, 40, '2025-07-31 23:43:50', '2025-07-31 23:43:50', NULL),
(30, 8, 182, 20, '2025-08-01 01:07:11', '2025-08-01 01:07:11', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `jawaban_kuis`
--

CREATE TABLE `jawaban_kuis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kuis_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nilai_kuis_id` bigint(20) UNSIGNED NOT NULL,
  `soal_id` bigint(20) UNSIGNED NOT NULL,
  `jawaban_siswa` varchar(255) NOT NULL,
  `benar` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jawaban_siswa`
--

CREATE TABLE `jawaban_siswa` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `kuis_id` bigint(20) UNSIGNED NOT NULL,
  `jawaban` varchar(255) NOT NULL,
  `benar` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jawaban_siswa`
--

INSERT INTO `jawaban_siswa` (`id`, `user_id`, `kuis_id`, `jawaban`, `benar`, `created_at`, `updated_at`) VALUES
(19, 7, 197, 'A', 0, '2025-07-31 23:43:50', '2025-07-31 23:43:50'),
(20, 7, 198, 'A', 0, '2025-07-31 23:43:50', '2025-07-31 23:43:50'),
(21, 7, 199, 'B', 1, '2025-07-31 23:43:50', '2025-07-31 23:43:50'),
(22, 7, 200, 'B', 1, '2025-07-31 23:43:50', '2025-07-31 23:43:50'),
(23, 7, 201, 'B', 0, '2025-07-31 23:43:50', '2025-07-31 23:43:50'),
(24, 7, 182, 'A', 0, '2025-08-01 00:55:41', '2025-08-01 00:55:41'),
(25, 7, 183, 'A', 0, '2025-08-01 00:55:41', '2025-08-01 00:55:41'),
(26, 7, 184, 'B', 1, '2025-08-01 00:55:41', '2025-08-01 00:55:41'),
(27, 7, 185, 'C', 1, '2025-08-01 00:55:41', '2025-08-01 00:55:41'),
(28, 7, 186, 'B', 1, '2025-08-01 00:55:41', '2025-08-01 00:55:41'),
(29, 8, 182, 'A', 0, '2025-08-01 01:07:11', '2025-08-01 01:07:11'),
(30, 8, 183, 'B', 0, '2025-08-01 01:07:11', '2025-08-01 01:07:11'),
(31, 8, 184, 'B', 1, '2025-08-01 01:07:11', '2025-08-01 01:07:11'),
(32, 8, 185, 'A', 0, '2025-08-01 01:07:11', '2025-08-01 01:07:11'),
(33, 8, 186, 'A', 0, '2025-08-01 01:07:11', '2025-08-01 01:07:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kamera3ds`
--

CREATE TABLE `kamera3ds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `file_model` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `karya_siswa`
--

CREATE TABLE `karya_siswa` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `file` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kuis`
--

CREATE TABLE `kuis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `materi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pertanyaan` varchar(255) NOT NULL,
  `opsi_a` varchar(255) NOT NULL,
  `opsi_b` varchar(255) NOT NULL,
  `opsi_c` varchar(255) NOT NULL,
  `opsi_d` varchar(255) NOT NULL,
  `jawaban_benar` varchar(255) NOT NULL,
  `limit_soal` int(11) DEFAULT 10,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kuis`
--

INSERT INTO `kuis` (`id`, `judul`, `user_id`, `materi_id`, `pertanyaan`, `opsi_a`, `opsi_b`, `opsi_c`, `opsi_d`, `jawaban_benar`, `limit_soal`, `created_at`, `updated_at`) VALUES
(182, 'Mengenal Bagian-Bagian Kamera DSLR', 3, NULL, 'Apa fungsi dari tombol AE-L / AF-L pada kamera DSLR?', 'Menyalakan kamera', 'Mengunci fokus dan exposure', 'Mengganti mode lensa', 'Membuka flash', 'B', 10, '2025-07-31 01:00:24', '2025-07-31 01:00:24'),
(183, 'Mengenal Bagian-Bagian Kamera DSLR', 3, NULL, 'Fungsi dari tombol Zoom In pada kamera DSLR adalah...', 'Memutar shutter', 'Menyalakan kamera', 'Melihat info pengaturan', 'Memperbesar tampilan hasil foto', 'D', 10, '2025-07-31 01:00:57', '2025-07-31 01:00:57'),
(184, 'Mengenal Bagian-Bagian Kamera DSLR', 3, NULL, 'Apa nama komponen kamera yang digunakan untuk membidik gambar secara langsung?', 'Flash', 'Viewfinder', 'LCD Monitor', 'Focus Lock', 'B', 10, '2025-07-31 01:01:29', '2025-07-31 01:01:29'),
(185, 'Mengenal Bagian-Bagian Kamera DSLR', 3, NULL, 'Mode Dial digunakan untuk...', 'Membuka lensa', 'Memutar Kamera', 'Memilih mode pemotretan', 'Mengganti baterai', 'C', 10, '2025-07-31 01:02:02', '2025-07-31 01:02:02'),
(186, 'Mengenal Bagian-Bagian Kamera DSLR', 3, NULL, 'Bagian Cincin Fokus pada lensa berguna untuk...', 'Menutup kamera', 'Mengatur fokus secara manual', 'Membuka flash', 'Menentukan ISO', 'B', 10, '2025-07-31 01:02:31', '2025-07-31 01:02:31'),
(187, 'Pengenalan Dasar Fotografi', 3, NULL, 'Istilah “fotografi” berasal dari bahasa Yunani yang berarti...', 'Menulis dengan bayangan', 'Merekam suara', 'Melukis dengan cahaya', 'Menggambar dengan tinta', 'C', 10, '2025-07-31 01:03:23', '2025-07-31 01:03:23'),
(188, 'Pengenalan Dasar Fotografi', 3, NULL, 'Kamera obscura pertama kali ditemukan oleh...', 'Isaac Newton', 'Ansel Adams', 'Ibnu al-Haitam', 'Joseph Niepce', 'C', 10, '2025-07-31 01:03:56', '2025-07-31 01:03:56'),
(189, 'Pengenalan Dasar Fotografi', 3, NULL, 'Siapa yang memperkenalkan proses daguerreotype?', 'Leonardo Da Vinci', 'Louis Daguerre', 'Joseph Kepler', 'James Maxwell', 'B', 10, '2025-07-31 01:04:25', '2025-07-31 01:04:25'),
(190, 'Pengenalan Dasar Fotografi', 3, NULL, 'Fotografer adalah...', 'Editor video', 'Pengatur suara', 'Pengambil gambar menggunakan kamera', 'Pelukis', 'C', 10, '2025-07-31 01:04:57', '2025-07-31 01:04:57'),
(191, 'Pengenalan Dasar Fotografi', 3, NULL, 'Apa yang menjadi alat utama dalam fotografi?', 'Tripod', 'Kamera', 'Laptop', 'Printer', 'B', 10, '2025-07-31 01:05:25', '2025-07-31 01:05:25'),
(192, 'Prinsip Kerja Fotografi dan Exposure', 3, NULL, 'Apa yang dimaksud dengan exposure?', 'Jumlah warna pada gambar', 'Kombinasi ISO, aperture, dan shutter speed', 'Ukuran lensa', 'Format penyimpanan', 'B', 10, '2025-07-31 01:34:15', '2025-07-31 01:34:15'),
(193, 'Prinsip Kerja Fotografi dan Exposure', 3, NULL, 'ISO menunjukkan...', 'Kecepatan lensa', 'Warna foto', 'Sensitivitas sensor terhadap cahaya', 'Ukuran aperture', 'C', 10, '2025-07-31 01:34:59', '2025-07-31 01:34:59'),
(194, 'Prinsip Kerja Fotografi dan Exposure', 3, NULL, 'Fungsi shutter speed adalah...', 'Mengatur warna', 'Menentukan bukaan lensa', 'Mengatur lama terbukanya rana kamera', 'Mengatur ukuran file foto', 'C', 10, '2025-07-31 01:35:35', '2025-07-31 01:35:35'),
(195, 'Prinsip Kerja Fotografi dan Exposure', 3, NULL, 'Makin kecil angka f pada aperture artinya...', 'Bukaan lensa kecil', 'ISO tinggi', 'Bukaan lensa besar', 'Shutter speed lambat', 'C', 10, '2025-07-31 01:36:08', '2025-07-31 01:36:08'),
(196, 'Prinsip Kerja Fotografi dan Exposure', 3, NULL, 'Alat bantu untuk mengukur pencahayaan disebut...', 'Speedmeter', 'Lightmeter', 'Flashmeter', 'Lensmeter', 'B', 10, '2025-07-31 01:36:10', '2025-07-31 01:44:52'),
(197, 'Teknik Pengambilan Gambar', 3, NULL, 'Sudut pengambilan gambar frog eye mengacu pada...', 'Normal angle', 'Low camera angle', 'High camera angle', 'Close up', 'B', 10, '2025-07-31 01:39:49', '2025-07-31 01:39:49'),
(198, 'Teknik Pengambilan Gambar', 3, NULL, 'Teknik pengambilan gambar dari posisi kamera sangat tinggi disebut...', 'Long shot', 'High camera angle', 'Extreme long shot', 'Medium shot', 'B', 10, '2025-07-31 01:41:46', '2025-07-31 01:41:46'),
(199, 'Teknik Pengambilan Gambar', 3, NULL, 'Medium shot memperlihatkan area tubuh...', 'Kepala hingga lutut', 'Pinggang hingga kepala', 'Dada hingga kepala', 'Seluruh tubuh', 'B', 10, '2025-07-31 01:42:18', '2025-07-31 01:42:18'),
(200, 'Teknik Pengambilan Gambar', 3, NULL, 'Apa arti komposisi rule of thirds?', 'Menyusun warna primer', 'Membagi gambar menjadi sembilan bagian untuk keseimbangan visual', 'Memotret tiga kali berturut-turut', 'Membuat garis tepi', 'B', 10, '2025-07-31 01:42:50', '2025-07-31 01:42:50'),
(201, 'Teknik Pengambilan Gambar', 3, NULL, 'Komposisi berdasarkan unsur garis diagonal memberi kesan...', 'Tenang dan lembut', 'Diam dan statis', 'Gerakan dan kedalaman', 'Transparan', 'C', 10, '2025-07-31 01:42:52', '2025-07-31 01:45:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kuis_judul`
--

CREATE TABLE `kuis_judul` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kuis_soal`
--

CREATE TABLE `kuis_soal` (
  `id` int(11) NOT NULL,
  `kuis_judul_id` int(11) NOT NULL,
  `pertanyaan` text DEFAULT NULL,
  `opsi_a` varchar(255) DEFAULT NULL,
  `opsi_b` varchar(255) DEFAULT NULL,
  `opsi_c` varchar(255) DEFAULT NULL,
  `opsi_d` varchar(255) DEFAULT NULL,
  `jawaban_benar` varchar(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `materi`
--

CREATE TABLE `materi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ringkasan` text DEFAULT NULL,
  `poin_penting` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`poin_penting`)),
  `video_url` varchar(255) DEFAULT NULL,
  `video_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `materi`
--

INSERT INTO `materi` (`id`, `judul`, `deskripsi`, `file_path`, `created_at`, `updated_at`, `ringkasan`, `poin_penting`, `video_url`, `video_path`) VALUES
(4, 'Dasar-Dasar Fotografi – Kelas X DKV SMKN 1 Pasaman', 'Modul ini disusun untuk membantu siswa memahami konsep dasar dalam dunia fotografi. Materi mencakup definisi fotografi, sejarah singkat perkembangannya, cara kerja kamera, serta pengenalan terhadap jenis-jenis kamera dan evolusi teknologi fotografi. Dengan modul ini, siswa diharapkan mampu mengembangkan kemampuan teknis dan estetis dalam mengambil gambar.', 'materi/4PTk983EhWCPeWbgP6f0MNSQy7iXI6UTFuWoEPQp.pdf', '2025-07-20 21:22:46', '2025-07-22 07:49:04', 'Modul ini menjelaskan bahwa fotografi merupakan seni merekam gambar menggunakan cahaya sebagai media utama. Dalam praktiknya, fotografi tidak hanya membutuhkan alat berupa kamera, tetapi juga penguasaan terhadap teknik pencahayaan, komposisi, dan pengaturan kamera. Materi awal menjelaskan tentang definisi fotografi dari segi bahasa dan teknis, lalu dilanjutkan dengan sejarah perkembangan kamera mulai dari kamera obscura hingga kamera digital. Ditekankan pula bahwa fotografi bukan sekadar mengambil gambar, melainkan menyampaikan pesan visual. Modul juga membahas berbagai jenis kamera, seperti kamera polaroid, prosumer, dan peralihan dari kamera analog ke digital.', '[\"Defenisi Fotografi\",\"Cara Kerja Fotografi\",\"Fotografi Sebagai Seni dan Media Ekspresi\",\"Sejarah Fotografi\",\"Kamera dan Lensa\",\"Jenis-Jenis Kamera\"]', NULL, NULL),
(5, 'BAB 4: Fotografi Dasar', 'Bab ini membahas konsep dasar dalam dunia fotografi, mencakup pengetahuan mengenai teknik dasar pengambilan gambar, komposisi, pencahayaan, serta pengenalan terhadap berbagai jenis kamera dan lensa. Tujuannya adalah agar pembaca dapat memahami elemen-elemen utama dalam menghasilkan foto yang baik dan estetis.', 'materi/1753072708_proposal yang sudah di perbaiki.pdf', '2025-07-20 21:38:28', '2025-07-22 07:39:45', 'BAB 4 menjelaskan prinsip-prinsip dasar fotografi yang wajib dikuasai oleh fotografer pemula maupun profesional. Dibahas tentang peran penting pencahayaan dalam membentuk kualitas gambar, pengaruh komposisi terhadap pesan visual, serta pengenalan perangkat fotografi seperti kamera DSLR, mirrorless, dan lensa. Bab ini juga menyentuh aspek teknis seperti ISO, shutter speed, dan aperture yang berkontribusi terhadap eksposur gambar. Selain itu, dijelaskan pula bagaimana memahami subjek foto, latar, dan sudut pengambilan agar hasil gambar menjadi lebih menarik dan komunikatif.', '[\"Pencahayaan\",\"Komposisi Foto\",\"Jenis Kamera dan Lensa\",\"Teknik Eksposur\",\"Sudut dan Perspektig\",\"Pemahaman Subjek dan Latar\"]', NULL, NULL),
(8, 'ALAT PENUNJANG FOTOGRAFI DIGITAL', 'Modul ini menjelaskan berbagai alat bantu yang menunjang kegiatan fotografi baik indoor maupun outdoor agar hasil pemotretan lebih maksimal.', 'materi/1753239879_ALAT PENUNJANG FOTOGRAFI DIGITAL.pdf', '2025-07-22 20:04:39', '2025-07-22 20:04:39', 'Beragam alat fotografi seperti tripod, lampu flash, stabilizer, hingga blower dan dry box berperan penting dalam mendukung hasil foto yang berkualitas, terutama dalam kondisi pencahayaan dan lingkungan yang menantang.', '[\"Background dan Stand Background untuk suasana foto.\",\"Tripod dan Monopod untuk kestabilan kamera.\",\"Stabilizer\\/gimbal untuk video bebas getaran\",\"Lampu Flash dan Flashmeter untuk pencahayaan.\",\"Payung Reflektor untuk pencahayaan lembut.\",\"Dry Box untuk menjaga kamera tetap kering.\",\"Blower dan Blush untuk kebersihan kamera.\",\"Slider untuk gerakan kamera halus.\",\"Tudung lensa untuk melindungi dari cahaya berlebih.\"]', NULL, NULL),
(9, 'BAGIAN-BAGIAN KAMERA DSLR', 'File ini merinci bagian-bagian kamera DSLR mulai dari depan, belakang, atas, hingga bagian lensa, lengkap dengan fungsinya.', 'materi/1753239948_BAGIAN-BAGIAN KAMERA DSLR.pdf', '2025-07-22 20:05:48', '2025-07-22 20:05:48', 'Memahami fungsi tiap tombol dan komponen pada kamera DSLR sangat penting agar pengguna dapat memanfaatkan kamera secara maksimal.', '[\"Viewfinder, monitor, tombol delete, playback, dan menu.\",\"Pengaturan ISO, White Balance, Zoom, dan Info.\",\"Tombol AE-L\\/AF-L, Flash, Bracketing.\",\"Mode Dial, tombol Shutter Release, dan Exposure Compensation.\",\"Bagian lensa: ring fokus, focal length, AF\\/M, VR.\",\"Fungsi Viewfinder dan Mode Dial secara mendalam.\"]', NULL, NULL),
(10, 'JENIS-JENIS FOTOGRAFI', 'Berisi pengenalan terhadap berbagai aliran dan jenis fotografi yang bisa dipelajari dan ditekuni.', 'materi/1753240018_JENIS-JENIS FOTOGRAFI.pdf', '2025-07-22 20:06:58', '2025-07-22 20:06:58', 'Fotografi memiliki banyak cabang yang dapat disesuaikan dengan minat, mulai dari potret hingga aksi dan periklanan.', '[\"Fotografi Potret (Portrait)\",\"Fotografi Makanan\",\"Still Life Photography (benda mati)\",\"Street Photography (kehidupan jalanan)\",\"Action Photography\",\"Advertising Photography (iklan)\",\"Landscape Photography (alam dan pemandangan)\"]', NULL, NULL),
(11, 'MENGENAL FOTOGRAFI', 'Dokumen ini memperkenalkan definisi fotografi, asal-usulnya secara etimologi, serta sejarah perkembangan fotografi.', 'materi/1753240060_MENGENAL FOTOGRAFI.pdf', '2025-07-22 20:07:40', '2025-07-22 20:07:40', 'Fotografi merupakan seni menangkap cahaya menggunakan kamera. Berasal dari bahasa Yunani, perkembangan fotografi dimulai dari kamera obscura hingga kamera modern.', '[\"Fotografi = melukis dengan cahaya.\",\"Tokoh penting: Ibnu al-Haitam, Niepce, Daguerre.\",\"Perkembangan kamera dari obscura ke digital.\",\"Fungsi sosial dan seni dari fotografi.\"]', NULL, NULL),
(12, 'MENGENAL KAMERA DAN LENSA FOTOGRAFI', 'Modul ini menjelaskan berbagai jenis kamera dan lensa yang digunakan dalam dunia fotografi modern.', 'materi/1753240115_MENGENAL KAMERA DAN LENSA FOTOGRAFI.pdf', '2025-07-22 20:08:35', '2025-07-22 20:08:35', 'Dari kamera polaroid hingga DSLR, serta berbagai jenis lensa seperti normal, wide, dan makro, semua memiliki fungsi berbeda sesuai kebutuhan fotografi.', '[\"Jenis kamera: Polaroid, Prosumer, Bridge, Mirrorless, DSLR, Medium Format, Boutique, Aksi, dan 360.\",\"Jenis lensa: Normal, Wide, Tele, Makro, dan Zoom\",\"Evolusi kamera: analog ke digital.\",\"Kamera digital = kemudahan dan kecepatan dalam pemrosesan.\"]', NULL, NULL),
(13, 'PRINSIP KERJA FOTOGRAFI', 'Menjelaskan prinsip dasar kerja kamera, terutama konsep segitiga exposure (ISO, aperture, dan shutter speed) dalam menghasilkan foto yang baik.', 'materi/1753240161_PRINSIP KERJA FOTOGRAFI.pdf', '2025-07-22 20:09:21', '2025-07-22 20:09:21', 'Fotografi bekerja dengan menangkap cahaya melalui lensa dan sensor. Pengaturan pencahayaan yang tepat menjadi kunci dalam menciptakan foto berkualitas.', '[\"Prinsip kerja kamera = menangkap cahaya \\u2192 sensor.\",\"Segitiga Exposure: ISO, Aperture (F), dan Shutter Speed.\",\"Mode Manual sangat penting untuk fotografer.\",\"Penyimpanan data: internal dan eksternal (SD card, harddisk).\"]', NULL, NULL),
(14, 'TEKNIK DAN KOMPOSISI DALAM FOTOGRAFII', 'Modul ini membahas teknik-teknik pengambilan gambar dan komposisi visual dalam fotografi.', 'materi/R0E6b4jqaJTfl92q5IHgkcxxOSd5j0tI5YPvCa49.pdf', '2025-07-22 20:10:14', '2025-07-31 09:03:41', 'Sudut, ukuran bidang, dan komposisi menentukan estetika foto. Kreativitas dan teknik yang tepat menghasilkan gambar yang komunikatif dan bernilai seni.', '[\"Teknik sudut pengambilan gambar (Normal, High, Low Angle).\",\"Ukuran bidang gambar: ELS, LS, MS, CU, ECU.\",\"Komposisi berdasarkan unsur (garis, bentuk, tekstur, warna).\",\"Prinsip komposisi: keseimbangan, kesederhanaan, pengulangan, proporsional.\",\"Rule of Thirds, Framing, dan Human Interest.\"]', NULL, 'materi/videos/njJmBwfNEYChGgyBwr2RSdJJrQ39eE70fEbHpH77.mp4');

-- --------------------------------------------------------

--
-- Struktur dari tabel `materi_diskusi`
--

CREATE TABLE `materi_diskusi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_06_02_061712_create_permission_tables', 1),
(6, '2025_06_02_072133_create_materis_table', 1),
(7, '2025_06_02_081232_create_galeri_table', 1),
(8, '2025_06_02_124901_create_kuis_table', 1),
(9, '2025_06_02_181127_create_hasil_kuis_table', 1),
(10, '2025_06_02_183519_create_video_tutorials_table', 1),
(11, '2025_06_02_190350_create_objek_3d_table', 1),
(12, '2025_06_03_024851_create_notifications_table', 1),
(13, '2025_06_03_031919_create_activity_log_table', 1),
(14, '2025_06_03_031920_add_event_column_to_activity_log_table', 1),
(15, '2025_06_03_031921_add_batch_uuid_column_to_activity_log_table', 1),
(16, '2025_06_03_134347_create_materi_table', 1),
(17, '2025_06_03_165042_create_soal_kuis_table', 1),
(18, '2025_06_03_171654_remove_jawaban_column_from_kuis_table', 1),
(19, '2025_06_03_172025_alter_jawaban_column_nullable_in_kuis_table', 1),
(20, '2025_06_03_174737_create_karya_siswa_table', 1),
(21, '2025_06_03_200109_create_tutorials_table', 1),
(22, '2025_06_03_203524_create_videos_table', 1),
(23, '2025_06_04_041546_create_materi_diskusi_table', 1),
(24, '2025_06_04_043238_add_role_to_users_table', 1),
(25, '2025_06_04_095721_add_file_path_to_materi_table', 2),
(26, '2025_06_07_125306_create_kamera3ds_table', 2),
(27, '2025_06_21_141641_add_skor_to_hasil_kuis_table', 2),
(28, '2025_06_26_120333_change_file_column_type_in_materi_table', 2),
(29, '2025_06_26_123723_create_diskusi_table', 2),
(30, '2025_06_28_085051_create_comments_table', 2),
(31, '2025_07_20_123927_add_ringkasan_poin_to_materi_table', 3),
(32, '2025_07_22_045019_add_judul_to_kuis_table', 4),
(33, '2025_07_24_142454_alter_url_nullable_on_video_tutorials_table', 4),
(34, '2025_07_24_183418_create_jawaban_kuis_table', 5),
(35, '2025_07_24_185441_create_jawaban_kuis_table', 6),
(36, '2025_07_25_075842_create_capaians_table', 7),
(37, '2025_07_25_100855_add_video_fields_to_materi_table', 8),
(38, '2025_07_31_064737_create_nilai_kuis_table', 9),
(39, '2025_07_31_064809_create_jawaban_kuis_table', 10),
(40, '2025_07_31_072342_create_jawaban_siswas_table', 11),
(41, '2025_07_31_141914_add_columns_to_materi_table', 12),
(42, '2025_08_01_061507_add_kuis_id_to_jawaban_kuis_table', 13),
(43, '2025_08_01_062950_add_nis_nip_to_users_table', 14);

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 4),
(1, 'App\\Models\\User', 6),
(2, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 5),
(3, 'App\\Models\\User', 7),
(3, 'App\\Models\\User', 8);

-- --------------------------------------------------------

--
-- Struktur dari tabel `nilai_kuis`
--

CREATE TABLE `nilai_kuis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `siswa_id` bigint(20) UNSIGNED NOT NULL,
  `judul_kuis` varchar(255) NOT NULL,
  `jumlah_benar` int(11) NOT NULL,
  `jumlah_soal` int(11) NOT NULL,
  `nilai` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `nilai_kuis`
--

INSERT INTO `nilai_kuis` (`id`, `siswa_id`, `judul_kuis`, `jumlah_benar`, `jumlah_soal`, `nilai`, `created_at`, `updated_at`) VALUES
(1, 2, 'sadasd', 5, 5, 100, '2025-07-31 00:06:25', '2025-07-31 00:06:26'),
(2, 2, 'ini adalah kuis saya', 1, 1, 100, '2025-07-31 00:12:56', '2025-07-31 00:12:56'),
(3, 2, 'ini adalah kuis saya', 0, 1, 0, '2025-07-31 00:13:10', '2025-07-31 00:13:10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('0307f4c3-7617-465d-9012-3bdff4bc74e8', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":29,\"user_id\":2}', NULL, '2025-07-04 23:42:16', '2025-07-04 23:42:16'),
('04bc42b0-1b67-4515-964d-0fb3948892a7', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":19,\"user_id\":2}', NULL, '2025-06-29 23:55:10', '2025-06-29 23:55:10'),
('0bcb811b-27e3-47d5-8a1e-3ee29410ce13', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 2, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":1,\"comment_id\":13,\"user_id\":3}', NULL, '2025-06-29 20:35:36', '2025-06-29 20:35:36'),
('1105bf6a-46d0-4758-9ee4-ae3009fd1799', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":16,\"user_id\":2}', NULL, '2025-06-29 23:41:20', '2025-06-29 23:41:20'),
('12dc9f38-e967-4644-a57e-21d6df81786c', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":4,\"comment_id\":32,\"user_id\":2}', NULL, '2025-07-21 12:53:01', '2025-07-21 12:53:01'),
('14283669-6fc2-456c-8347-5ca72efe4311', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 2, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":16,\"comment_id\":34,\"user_id\":3}', NULL, '2025-07-31 00:53:34', '2025-07-31 00:53:34'),
('1a07432e-4bb8-43ed-8297-9131702e61cc', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 2, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":1,\"comment_id\":12,\"user_id\":3}', NULL, '2025-06-29 20:34:37', '2025-06-29 20:34:37'),
('1fbcd213-b07e-4e6f-b453-69b38a3f33bd', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":26,\"user_id\":2}', NULL, '2025-06-30 10:26:59', '2025-06-30 10:26:59'),
('25d89ef7-140f-41be-a654-da4b1c3b842d', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":27,\"user_id\":2}', NULL, '2025-06-30 10:39:27', '2025-06-30 10:39:27'),
('34f9f614-90b7-43ea-9379-bbbd2f6eca92', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":5,\"comment_id\":31,\"user_id\":2}', NULL, '2025-07-21 04:05:44', '2025-07-21 04:05:44'),
('35b8addd-8bce-45ff-bc35-8290f446b191', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":23,\"user_id\":2}', NULL, '2025-06-30 00:53:51', '2025-06-30 00:53:51'),
('35dffa54-7146-4f8e-b57a-555aa9bb1e05', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":18,\"user_id\":2}', NULL, '2025-06-29 23:45:06', '2025-06-29 23:45:06'),
('380ffcc2-936b-4d55-9331-ab2f2e371da8', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":14,\"comment_id\":33,\"user_id\":2}', NULL, '2025-07-25 04:11:13', '2025-07-25 04:11:13'),
('3847a9ca-e0c2-41a2-a63c-c6c028af2b1a', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":21,\"user_id\":2}', NULL, '2025-06-30 00:02:53', '2025-06-30 00:02:53'),
('396b39eb-6dbd-45e8-95a0-a518c73a528a', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":25,\"user_id\":2}', NULL, '2025-06-30 10:26:52', '2025-06-30 10:26:52'),
('3f460b00-ed2d-4417-a88d-a0f6228f43b8', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 5, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":5,\"comment_id\":31,\"user_id\":2}', NULL, '2025-07-21 04:05:44', '2025-07-21 04:05:44'),
('4c9fd0c6-4db4-4d8c-98c7-493dbe4a75e2', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":29,\"user_id\":2}', NULL, '2025-07-04 23:42:16', '2025-07-04 23:42:16'),
('4d1b32aa-dc77-4d3b-9fc3-a9e40e465ac7', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":28,\"user_id\":2}', NULL, '2025-06-30 10:39:32', '2025-06-30 10:39:32'),
('52387f38-0751-445c-ab18-26ed9a703a04', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":22,\"user_id\":2}', NULL, '2025-06-30 00:03:10', '2025-06-30 00:03:10'),
('601a8d56-2c52-4c5e-a1a3-c3bf2eaf09eb', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":16,\"comment_id\":34,\"user_id\":3}', NULL, '2025-07-31 00:53:34', '2025-07-31 00:53:34'),
('68c15737-9247-4264-966f-5bec825175ef', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":30,\"user_id\":2}', NULL, '2025-07-04 23:42:24', '2025-07-04 23:42:24'),
('6c27667d-914e-432c-9ddd-fff1e4c83fc9', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":22,\"user_id\":2}', NULL, '2025-06-30 00:03:10', '2025-06-30 00:03:10'),
('6d576555-3661-4667-82f6-5dad982a66e8', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":27,\"user_id\":2}', NULL, '2025-06-30 10:39:27', '2025-06-30 10:39:27'),
('7ece048b-31c6-48f0-bb63-2376f8a24ccf', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":16,\"user_id\":2}', NULL, '2025-06-29 23:41:20', '2025-06-29 23:41:20'),
('810ef64b-188b-41bb-9caf-87f4d3f9bfd6', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":23,\"user_id\":2}', NULL, '2025-06-30 00:53:51', '2025-06-30 00:53:51'),
('84b66f9e-7933-462f-91af-df38c7860fa3', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":19,\"user_id\":2}', NULL, '2025-06-29 23:55:10', '2025-06-29 23:55:10'),
('8ed06f20-696a-4cb4-9664-ad4ae7722b18', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 5, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":14,\"comment_id\":33,\"user_id\":2}', NULL, '2025-07-25 04:11:13', '2025-07-25 04:11:13'),
('904ecea3-8d3a-48c1-baa9-9bdcd5c15c55', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":21,\"user_id\":2}', NULL, '2025-06-30 00:02:53', '2025-06-30 00:02:53'),
('996022a8-eb99-4b4e-94a4-193d6a7529cd', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 1, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":14,\"comment_id\":35,\"user_id\":3}', NULL, '2025-07-31 09:04:24', '2025-07-31 09:04:24'),
('99e7b817-a3aa-4b03-bfef-5f5ae2bdfdbb', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":14,\"comment_id\":33,\"user_id\":2}', NULL, '2025-07-25 04:11:13', '2025-07-25 04:11:13'),
('9a2d7daa-a8ff-4ce2-8053-04f4a7eb4433', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":1,\"comment_id\":13,\"user_id\":3}', NULL, '2025-06-29 20:35:36', '2025-06-29 20:35:36'),
('a01d7baf-7713-4eb3-9ca0-7b22b82fc814', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":14,\"comment_id\":35,\"user_id\":3}', NULL, '2025-07-31 09:04:24', '2025-07-31 09:04:24'),
('a2e84c25-974b-4daf-9bad-e05a89f10ab8', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":25,\"user_id\":2}', NULL, '2025-06-30 10:26:52', '2025-06-30 10:26:52'),
('a5aca5c9-ec0c-436c-9de2-104665f476ef', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 6, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":16,\"comment_id\":34,\"user_id\":3}', NULL, '2025-07-31 00:53:34', '2025-07-31 00:53:34'),
('a6a0a7ea-ef74-413f-883f-1a5553fbf1e3', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 5, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":16,\"comment_id\":34,\"user_id\":3}', NULL, '2025-07-31 00:53:34', '2025-07-31 00:53:34'),
('a8b20c21-f64a-4066-80a2-1c4d56079ebf', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":26,\"user_id\":2}', NULL, '2025-06-30 10:26:59', '2025-06-30 10:26:59'),
('ae98667c-9320-4735-8b8f-b4dc60dc2e88', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":30,\"user_id\":2}', NULL, '2025-07-04 23:42:24', '2025-07-04 23:42:24'),
('b1aa5854-2c0c-4b38-9a9f-d33ed6dd4eed', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":24,\"user_id\":2}', NULL, '2025-06-30 00:53:55', '2025-06-30 00:53:55'),
('b4e47bdf-aa03-440d-8bcc-f95be58c1d2c', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 2, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":14,\"comment_id\":35,\"user_id\":3}', NULL, '2025-07-31 09:04:24', '2025-07-31 09:04:24'),
('badddc06-1303-44f8-a1ba-22d4e46a9eab', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":17,\"user_id\":2}', NULL, '2025-06-29 23:42:08', '2025-06-29 23:42:08'),
('c06c8420-4bea-4088-9af2-8a69b3167cca', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":5,\"comment_id\":31,\"user_id\":2}', NULL, '2025-07-21 04:05:44', '2025-07-21 04:05:44'),
('c500ff60-d102-49f9-a54a-36f4345172cf', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 1, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":14,\"comment_id\":33,\"user_id\":2}', NULL, '2025-07-25 04:11:13', '2025-07-25 04:11:13'),
('cb6d9fa4-57a7-404a-a258-73179c7c4238', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":18,\"user_id\":2}', NULL, '2025-06-29 23:45:06', '2025-06-29 23:45:06'),
('ce6036fd-3506-4d6d-9498-cc6b7b36e09d', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 1, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":16,\"comment_id\":34,\"user_id\":3}', NULL, '2025-07-31 00:53:34', '2025-07-31 00:53:34'),
('d59b3c57-be74-4f5b-8a6c-8c29c4304afa', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":1,\"comment_id\":12,\"user_id\":3}', NULL, '2025-06-29 20:34:37', '2025-06-29 20:34:37'),
('db796012-c50f-4a70-9cc4-d519dc81cc1b', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 5, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":14,\"comment_id\":35,\"user_id\":3}', NULL, '2025-07-31 09:04:24', '2025-07-31 09:04:24'),
('dc6d467c-7627-4dbf-b9ea-0a675f2928fc', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 6, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":4,\"comment_id\":32,\"user_id\":2}', NULL, '2025-07-21 12:53:01', '2025-07-21 12:53:01'),
('de0ac6c1-3e0d-4fbc-b6ff-66680b215bef', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 5, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":4,\"comment_id\":32,\"user_id\":2}', NULL, '2025-07-21 12:53:01', '2025-07-21 12:53:01'),
('e2080ebe-3149-4f2c-9700-a1cb2b670252', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 6, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":14,\"comment_id\":33,\"user_id\":2}', NULL, '2025-07-25 04:11:13', '2025-07-25 04:11:13'),
('e359ba43-0540-4ebd-8abe-83641db4d0ae', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":28,\"user_id\":2}', NULL, '2025-06-30 10:39:33', '2025-06-30 10:39:33'),
('e4eaf64b-e9e3-40e4-8a13-5e3c365d4b70', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":4,\"comment_id\":32,\"user_id\":2}', NULL, '2025-07-21 12:53:01', '2025-07-21 12:53:01'),
('e594838e-349c-47bf-9f8e-725b2412000c', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":24,\"user_id\":2}', NULL, '2025-06-30 00:53:55', '2025-06-30 00:53:55'),
('ea8a9e19-896b-4044-a2c5-2e7ee55eabb5', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":20,\"user_id\":2}', NULL, '2025-06-29 23:55:15', '2025-06-29 23:55:15'),
('f303b8f3-5721-4de4-8718-79f4a1540a4b', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 3, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":20,\"user_id\":2}', NULL, '2025-06-29 23:55:15', '2025-06-29 23:55:15'),
('f6e89b30-71c7-4162-be99-345ab1b3991f', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 6, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":5,\"comment_id\":31,\"user_id\":2}', NULL, '2025-07-21 04:05:44', '2025-07-21 04:05:44'),
('fa6d9ee3-cd93-4c41-8d7e-f3aedea5bc7b', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 4, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh siswa\",\"materi_id\":1,\"comment_id\":17,\"user_id\":2}', NULL, '2025-06-29 23:42:08', '2025-06-29 23:42:08'),
('ff41499e-6f83-4133-aa41-634c909a00b9', 'App\\Notifications\\KomentarBaruNotification', 'App\\Models\\User', 6, '{\"message\":\"\\ud83d\\udcac Komentar baru oleh Guru\",\"materi_id\":14,\"comment_id\":35,\"user_id\":3}', NULL, '2025-07-31 09:04:24', '2025-07-31 09:04:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `objek_3d`
--

CREATE TABLE `objek_3d` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `objek_3d`
--

INSERT INTO `objek_3d` (`id`, `user_id`, `judul`, `deskripsi`, `file`, `created_at`, `updated_at`) VALUES
(2, 3, 'ini adalah kamer', 'dsadsadasda', 'objek3d/vzkmcIGUFtf1JaywEfSWwvPuU9HCo5OaIVqwkQ64.bin', '2025-06-30 04:57:17', '2025-06-30 04:57:17'),
(3, 3, 'dsadasd', 'dasdasdasdad', 'objek3d/b5aIbbshVIw3FarkwX93fC7YzZgOQMkHyrEYMqK1.bin', '2025-06-30 11:49:06', '2025-06-30 11:49:06'),
(4, 3, 'erew', 'rwerwerw', 'objek3d/FiBqceZMrsxbsK13usmhj6YEH6mFK5hhGvlemf2q.bin', '2025-07-22 18:58:21', '2025-07-22 18:58:21'),
(5, 3, 'ummi', 'hjhjhjhj', 'objek3d/YKM9iml9erT7NLYqiuroqHnepuFOad5KcfkDXogJ.bin', '2025-07-22 19:02:58', '2025-07-22 19:02:58'),
(6, 3, 'Action', 'Action Kamera', 'objek3d/BTsJALsVWfVmg2ZcqBi6K6BAYsT5mFn5l83H63u7.bin', '2025-07-22 19:10:11', '2025-07-22 20:50:39'),
(7, 3, 'Polaroid', 'Kamera Polaroid', 'objek3d/etdq2D7PZnjgAaoCvtIaUt3SynwFaXLbR5GDEUzZ.bin', '2025-07-22 20:49:11', '2025-07-22 20:49:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2025-06-29 19:45:46', '2025-06-29 19:45:46'),
(2, 'Guru', 'web', '2025-06-29 19:45:46', '2025-06-29 19:45:46'),
(3, 'Siswa', 'web', '2025-06-29 19:45:46', '2025-06-29 19:45:46');

-- --------------------------------------------------------

--
-- Struktur dari tabel `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `soal_kuis`
--

CREATE TABLE `soal_kuis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kuis_id` bigint(20) UNSIGNED NOT NULL,
  `pertanyaan` text NOT NULL,
  `opsi_a` varchar(255) NOT NULL,
  `opsi_b` varchar(255) NOT NULL,
  `opsi_c` varchar(255) NOT NULL,
  `opsi_d` varchar(255) NOT NULL,
  `jawaban` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tutorials`
--

CREATE TABLE `tutorials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nis_nip` varchar(30) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'siswa',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nis_nip`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Guru Admin', 'guruadmin@example.com', 'siswa', NULL, 'password', NULL, '2025-07-22 15:21:25', '2025-07-22 15:21:25'),
(2, NULL, 'siswa', 'siswa@gmail.com', 'siswa', NULL, '$2y$12$yLvn4BthOM1VyeAr/bz9NuevzwnkAiIOlfQgP2uCeZnLyqCuupZE6', NULL, '2025-06-29 19:52:51', '2025-06-29 20:01:55'),
(3, NULL, 'Guru', 'guru@gmail.com', 'siswa', NULL, '$2y$12$Mwox7ixat7dkFXCZFzKA7.f0YI1J7cKGbiGRM.zGHuXU6kAJvNKbK', NULL, '2025-06-29 19:53:41', '2025-06-29 20:02:16'),
(4, NULL, 'Admin', 'administrator@gmail.com', 'siswa', NULL, '$2y$12$qQrVqewKkSTHVF66vOKfsO9sgMqvLelHxphejUquUfVY6XCX7If7q', NULL, '2025-06-29 20:01:27', '2025-06-29 20:01:27'),
(5, '2213123123', 'siswa', 'siswa1@gmail.com', 'siswa', NULL, '$2y$12$/ACM3agM3ER8igOd4VkHReK8S.azNad7p5iRNWAIc221DPn17zn6e', NULL, '2025-07-12 09:47:24', '2025-08-01 01:38:50'),
(6, NULL, 'ff', 'fauzan@gmail.com', 'siswa', NULL, '$2y$12$3ToVnbkm.Gpn7YCixqBZZ.cJkBkfpetipZkpP10pIFJrDkP0hWXnG', NULL, '2025-07-20 03:16:33', '2025-07-20 03:16:33'),
(7, '123213123123123', 'ummi', 'ummi@gmail.com', 'siswa', NULL, '$2y$12$/zxlGA4VsrVCdFPD8Q3C2u9gL76/uQgtVI71xiwrWfNV40O43CVTK', NULL, '2025-07-31 23:31:08', '2025-07-31 23:36:53'),
(8, '123132131313123', 'ummi1', 'ummi1@gmail.com', 'siswa', NULL, '$2y$12$NJM5Hk1Jo0I1MOXOr2l01.A/xSaE9aDb9XODlKzNBLHLe5dahikci', NULL, '2025-07-31 23:35:25', '2025-07-31 23:35:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `videos`
--

CREATE TABLE `videos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `video_tutorials`
--

CREATE TABLE `video_tutorials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `video_tutorials`
--

INSERT INTO `video_tutorials` (`id`, `user_id`, `judul`, `deskripsi`, `url`, `file_path`, `created_at`, `updated_at`) VALUES
(44, 4, 'Learn Photography for Beginners | Full photography course', 'Kursus lengkap dasar fotografi selama 4 jam untuk pemula.', 'https://www.youtube.com/watch?v=yhAmMUi2NmM', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(45, 4, 'PHOTOGRAPHY BASICS in 10 MINUTES', 'Belajar dasar fotografi dengan cepat dalam 10 menit.', 'https://www.youtube.com/watch?v=V7z7BAZdt2M', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(46, 4, '80% Of Photography Basics In Just 10 Minutes', 'Ikuti tutorial pemula untuk memahami dasar fotografi.', 'https://www.youtube.com/watch?v=hVuTuib65WM', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(47, 4, 'VIDEOGRAPHY BASICS for Beginners | Full Course', 'Kursus videografi pemula dengan DSLR.', 'https://www.youtube.com/watch?v=PxY9SswA5j8', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(48, 4, 'Film CINEMATIC VIDEO on your DSLR | Easy for beginners', 'Cara membuat video sinematik menggunakan DSLR.', 'https://www.youtube.com/watch?v=UAXILyjA_L4', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(49, 4, 'How to Shoot Professional Video With DSLR (For Beginners)', 'Panduan lengkap pengambilan video profesional dengan DSLR.', 'https://www.youtube.com/watch?v=mWdfW4lx7Gc', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(50, 4, 'Beginning Photography Fundamentals: Composition, Lighting ...', 'Dasar-dasar komposisi dan pencahayaan untuk foto.', 'https://www.youtube.com/watch?v=lHcA7pPwYZY', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(51, 4, 'How to Use a DSLR Camera for Beginners!', 'Panduan menggunakan DSLR untuk pemula.', 'https://www.youtube.com/watch?v=JcQ_FBNsb1Q', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(52, 4, 'How to Shoot Video With a DSLR For Beginners PT 1', 'Bagian 1 tutorial video dengan DSLR untuk pemula.', 'https://www.youtube.com/watch?v=mWdfW4lx7Gc', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(53, 4, 'Photography Tutorials Playlist', 'Playlist lengkap tutorial fotografi pemula.', 'https://www.youtube.com/playlist?list=PLBE338967F8DB7F2A', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(54, 4, 'Videography Tutorials Playlist', 'Kumpulan tutorial videografi untuk pemula.', 'https://www.youtube.com/embed/9Gqq6P74J7Y', NULL, '2025-06-30 21:39:03', '2025-06-30 14:40:41'),
(55, 4, 'Beginner Photography Class Playlist', 'Kelas fotografi pemula dalam satu playlist.', 'https://www.youtube.com/playlist?list=PLNOd0dfnA4SXPqk8uOSMKEEhkBkaxd9fP', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(56, 4, 'How to Shoot Professional Video With DSLR (For Beginners)', 'Panduan video DSLR profesional untuk pemula.', 'https://www.youtube.com/watch?v=mWdfW4lx7Gc', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(57, 4, 'Film CINEMATIC VIDEO on your DSLR | Easy for beginners', 'Video sinematik dengan DSLR.', 'https://www.youtube.com/watch?v=UAXILyjA_L4', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(58, 4, 'Photography for Beginners - Full Tutorial Playlist', 'Playlist lengkap dasar fotografi untuk pemula.', 'https://www.youtube.com/playlist?list=PL-xXyluzXNaWgjDFcv9MZ4itMIbKpi1I-', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(59, 4, 'Learn Videography - Complete Beginner Series', 'Seri lengkap videografi untuk pemula.', 'https://www.youtube.com/playlist?list=PLT8Jt0QrPS8Ikw1zdxLe4Z0EPEwEiacpH', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(60, 4, 'Videography Tips and Tutorials', 'Tips & tutorial praktis videografi DSLR.', 'https://www.youtube.com/playlist?list=PL7RltmsZ2hcC6xy6Ve9kNFLG4UAE5VeLo', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(61, 4, 'Film CINEMATIC VIDEO on your DSLR | Easy for beginners', 'Tips membuat video sinematik DSLR.', 'https://www.youtube.com/watch?v=UAXILyjA_L4', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(62, 4, 'VIDEOGRAPHY BASICS for Beginners | Full Course', 'Dasar videografi pemula dengan DSLR.', 'https://www.youtube.com/watch?v=PxY9SswA5j8', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03'),
(63, 4, 'Learn Photography for Beginners | Full photography course', 'Kursus fotografi pemula gratis.', 'https://www.youtube.com/watch?v=yhAmMUi2NmM', NULL, '2025-06-30 21:39:03', '2025-06-30 21:39:03');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

--
-- Indeks untuk tabel `capaian`
--
ALTER TABLE `capaian`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `capaians`
--
ALTER TABLE `capaians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `capaians_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_materi_id_foreign` (`materi_id`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_parent_id_foreign` (`parent_id`);

--
-- Indeks untuk tabel `diskusi`
--
ALTER TABLE `diskusi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `diskusi_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `galeri`
--
ALTER TABLE `galeri`
  ADD PRIMARY KEY (`id`),
  ADD KEY `galeri_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `hasil_kuis`
--
ALTER TABLE `hasil_kuis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hasil_kuis_user_id_foreign` (`user_id`),
  ADD KEY `hasil_kuis_kuis_id_foreign` (`kuis_id`);

--
-- Indeks untuk tabel `jawaban_kuis`
--
ALTER TABLE `jawaban_kuis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jawaban_kuis_nilai_kuis_id_foreign` (`nilai_kuis_id`),
  ADD KEY `jawaban_kuis_soal_id_foreign` (`soal_id`),
  ADD KEY `jawaban_kuis_kuis_id_foreign` (`kuis_id`);

--
-- Indeks untuk tabel `jawaban_siswa`
--
ALTER TABLE `jawaban_siswa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jawaban_siswa_user_id_foreign` (`user_id`),
  ADD KEY `jawaban_siswa_kuis_id_foreign` (`kuis_id`);

--
-- Indeks untuk tabel `kamera3ds`
--
ALTER TABLE `kamera3ds`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `karya_siswa`
--
ALTER TABLE `karya_siswa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `karya_siswa_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `kuis`
--
ALTER TABLE `kuis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kuis_user_id_foreign` (`user_id`),
  ADD KEY `fk_kuis_materi` (`materi_id`);

--
-- Indeks untuk tabel `kuis_judul`
--
ALTER TABLE `kuis_judul`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kuis_soal`
--
ALTER TABLE `kuis_soal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kuis_judul_id` (`kuis_judul_id`);

--
-- Indeks untuk tabel `materi`
--
ALTER TABLE `materi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `materi_diskusi`
--
ALTER TABLE `materi_diskusi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `nilai_kuis`
--
ALTER TABLE `nilai_kuis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nilai_kuis_siswa_id_foreign` (`siswa_id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indeks untuk tabel `objek_3d`
--
ALTER TABLE `objek_3d`
  ADD PRIMARY KEY (`id`),
  ADD KEY `objek_3d_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indeks untuk tabel `soal_kuis`
--
ALTER TABLE `soal_kuis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `soal_kuis_kuis_id_foreign` (`kuis_id`);

--
-- Indeks untuk tabel `tutorials`
--
ALTER TABLE `tutorials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tutorials_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_nis_nip_unique` (`nis_nip`);

--
-- Indeks untuk tabel `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `videos_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `video_tutorials`
--
ALTER TABLE `video_tutorials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `video_tutorials_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `capaian`
--
ALTER TABLE `capaian`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `capaians`
--
ALTER TABLE `capaians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT untuk tabel `diskusi`
--
ALTER TABLE `diskusi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `galeri`
--
ALTER TABLE `galeri`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT untuk tabel `hasil_kuis`
--
ALTER TABLE `hasil_kuis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT untuk tabel `jawaban_kuis`
--
ALTER TABLE `jawaban_kuis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `jawaban_siswa`
--
ALTER TABLE `jawaban_siswa`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT untuk tabel `kamera3ds`
--
ALTER TABLE `kamera3ds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `karya_siswa`
--
ALTER TABLE `karya_siswa`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kuis`
--
ALTER TABLE `kuis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT untuk tabel `kuis_judul`
--
ALTER TABLE `kuis_judul`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kuis_soal`
--
ALTER TABLE `kuis_soal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `materi`
--
ALTER TABLE `materi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `materi_diskusi`
--
ALTER TABLE `materi_diskusi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT untuk tabel `nilai_kuis`
--
ALTER TABLE `nilai_kuis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `objek_3d`
--
ALTER TABLE `objek_3d`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `soal_kuis`
--
ALTER TABLE `soal_kuis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tutorials`
--
ALTER TABLE `tutorials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `videos`
--
ALTER TABLE `videos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `video_tutorials`
--
ALTER TABLE `video_tutorials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `capaians`
--
ALTER TABLE `capaians`
  ADD CONSTRAINT `capaians_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_materi_id_foreign` FOREIGN KEY (`materi_id`) REFERENCES `materi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `diskusi`
--
ALTER TABLE `diskusi`
  ADD CONSTRAINT `diskusi_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `galeri`
--
ALTER TABLE `galeri`
  ADD CONSTRAINT `galeri_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `hasil_kuis`
--
ALTER TABLE `hasil_kuis`
  ADD CONSTRAINT `hasil_kuis_kuis_id_foreign` FOREIGN KEY (`kuis_id`) REFERENCES `kuis` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hasil_kuis_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jawaban_kuis`
--
ALTER TABLE `jawaban_kuis`
  ADD CONSTRAINT `jawaban_kuis_kuis_id_foreign` FOREIGN KEY (`kuis_id`) REFERENCES `kuis` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jawaban_kuis_nilai_kuis_id_foreign` FOREIGN KEY (`nilai_kuis_id`) REFERENCES `nilai_kuis` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jawaban_kuis_soal_id_foreign` FOREIGN KEY (`soal_id`) REFERENCES `kuis` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jawaban_siswa`
--
ALTER TABLE `jawaban_siswa`
  ADD CONSTRAINT `jawaban_siswa_kuis_id_foreign` FOREIGN KEY (`kuis_id`) REFERENCES `kuis` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jawaban_siswa_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `karya_siswa`
--
ALTER TABLE `karya_siswa`
  ADD CONSTRAINT `karya_siswa_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `kuis_soal`
--
ALTER TABLE `kuis_soal`
  ADD CONSTRAINT `kuis_soal_ibfk_1` FOREIGN KEY (`kuis_judul_id`) REFERENCES `kuis_judul` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `nilai_kuis`
--
ALTER TABLE `nilai_kuis`
  ADD CONSTRAINT `nilai_kuis_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
