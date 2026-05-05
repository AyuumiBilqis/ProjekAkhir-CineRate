-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Bulan Mei 2026 pada 02.08
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cinerate`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`) VALUES
(1, 'Film Barat', 'film-barat'),
(2, 'Film Indonesia', 'film-indonesia'),
(3, 'Film Korea', 'film-korea'),
(4, 'Film Jepang', 'film-jepang'),
(5, 'Film India', 'film-india'),
(6, 'Film Malaysia', 'film-malaysia'),
(7, 'Film Thailand', 'film-thailand'),
(8, 'Film China', 'film-china'),
(9, 'Series Asia', 'series-asia'),
(10, 'Drama Korea', 'drama-korea'),
(11, 'Drama China', 'drama-china'),
(12, 'Anime', 'anime');

-- --------------------------------------------------------

--
-- Struktur dari tabel `films`
--

CREATE TABLE `films` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `year` year(4) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `release_year` year(4) DEFAULT NULL,
  `release_date` date DEFAULT NULL,
  `duration` varchar(50) DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `trailer` varchar(120) NOT NULL DEFAULT 'dQw4w9WgXcQ',
  `synopsis` text DEFAULT NULL,
  `trailer_url` varchar(255) DEFAULT NULL,
  `platform` varchar(100) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `films`
--

INSERT INTO `films` (`id`, `title`, `year`, `category_id`, `description`, `release_year`, `release_date`, `duration`, `poster`, `trailer`, `synopsis`, `trailer_url`, `platform`, `rating`, `created_at`, `updated_at`) VALUES
(137, 'Duty After School', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/DUTY AFTER SCHOOL.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 2.50, '2026-05-04 02:12:57', '2026-05-04 21:16:14'),
(138, 'Extraordinary Attorney Woo', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/EXTRAORDINARY ATTORNEY WOO.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 1.00, '2026-05-04 02:12:57', '2026-05-04 21:08:12'),
(139, 'Extraordinary You', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/EXTRAORDINARY YOU.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(140, 'Happiness', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/HAPPINESS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(142, 'Hospital Playlist', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/HOSPITAL PLAYLIST.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(143, 'Love Next Door', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/LOVE NEXT DOOR.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(144, 'Lovely Runner', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/LOVELY RUNNER.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(145, 'Night Has Come', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/NIGHT HAS COME.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(146, 'Our Universe', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/OUR UNIVERSE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(147, 'Perfect Crown', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/PERFECT CROWN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(148, 'Scarlet Heart', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/SCARLET HEART.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(149, 'Start Up', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/START UP.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(150, 'The Good Bad Mother', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/THE GOOD BAD MOTHER.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(151, 'Vincenzo', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/VINCENZO.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(152, 'Welcome To Samdalri', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/WELCOME TO SAMDALRI.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(153, 'Youth Of May', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/YOUTH OF MAY.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(154, 'Anne With An E', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/ANNE WITH AN E.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(155, 'Avatar The Way Of Water', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/AVATAR THE WAY OF WATER.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(156, 'Emily In Paris', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/EMILY IN PARIS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(157, 'La La Land', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/LA LA LAND.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(158, 'Maleficent', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/MALEFICENT.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(159, 'Project Hail Mary', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/PROJECT HAIL MARY.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(160, 'The Odyssey', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/THE ODYSSEY.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(161, 'The Princess Diaries', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/THE PRINCESS DIARIES.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(162, 'The Summer I Turned Pretty', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/THE SUMMER I TURNED PRETTY.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(163, 'The Super Mario Galaxy Movie', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/THE SUPER MARIO GALAXY MOVIE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(164, 'Titanic', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/TITANIC.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(165, 'Twilight', '2026', 1, NULL, NULL, NULL, NULL, 'Aset/FILM BARAT/TWILIGHT.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(166, 'Amor Oculto', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/AMOR OCULTO.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(167, 'Everyone Loves Me', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/EVERYONE LOVES ME.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(168, 'Falling Into Your Smile', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/FALLING INTO YOUR SMILE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(169, 'Hidden Love', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/HIDDEN LOVE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(170, 'My Girlfriend Is An Alien', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/MY GIRLFRIEND IS AN ALIEN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(171, 'Pursuit Of Jade', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/PURSUIT OF JADE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(172, 'Shine On Me', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/SHINE ON ME.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(173, 'The Best Thing', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/THE BEST THING.jpg', 'dQw4w9WgXcQ', NULL, 'dQw4w9WgXcQ', NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 14:23:08'),
(174, 'The Prisoner Of Beauty', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/THE PRISONER OF BEAUTY.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(175, 'When I Fly Towards You', '2026', 8, NULL, NULL, NULL, NULL, 'Aset/FILM CHINA/WHEN I FLY TOWARDS YOU.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(176, 'Barfi', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/BARFI.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(177, 'Chennai Express', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/CHENNAI EXPRESS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(178, 'Dear Zindagi', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/DEAR ZINDAGI.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(179, 'Jab We Met', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/JAB WE MET.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(180, 'Job Hary Met Sejal', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/JOB HARY MET SEJAL.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(181, 'Kabhi Khushi Kabhie Gham', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/KABHI KHUSHI KABHIE GHAM.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(182, 'Kuch Kuch Hota Hai', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/KUCH KUCH HOTA HAI.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(183, 'Mohabbatein', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/MOHABBATEIN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(184, 'Saiyaara', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/SAIYAARA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(185, 'Veer Zaara', '2026', 5, NULL, NULL, NULL, NULL, 'Aset/FILM INDIA/VEER ZAARA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(186, '1 Kakak 7 Keponakan', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/1 KAKAK 7 KEPONAKAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(187, '5 Cm', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/5 CM.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(188, 'Agak Laen Menyala Pantiku!', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/AGAK LAEN MENYALA PANTIKU!.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(189, 'Ancika', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/ANCIKA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(190, 'Andai Ibu Tidak Menikah Dengan Ayah', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/ANDAI IBU TIDAK MENIKAH DENGAN AYAH.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(191, 'Azzamine', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/AZZAMINE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(192, 'Bila Esok Ibu Tiada', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/BILA ESOK IBU TIADA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(193, 'Danur The Last Chapter', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/DANUR THE LAST CHAPTER.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(194, 'Dilan 1991', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/DILAN 1991.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(195, 'Dua Garis Biru', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/DUA GARIS BIRU.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(196, 'Dua Hati Biru', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/DUA HATI BIRU.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(197, 'Home Sweet Loan', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/HOME SWEET LOAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(198, 'Me Vs Mami', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/ME VS MAMI.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(199, 'Melodylan', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/MELODYLAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(200, 'Ngeri Ngeri Sedap', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/NGERI NGERI SEDAP.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(201, 'Operation Wedding', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/OPERATION WEDDING.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(202, 'Orang Kaya Baru', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/ORANG KAYA BARU.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(203, 'Pelangi Di Mars', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/PELANGI DI MARS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(204, 'Pengepungan Di Bukit Duri', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/PENGEPUNGAN DI BUKIT DURI.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(205, 'Rumah Untuk Alie', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/RUMAH UNTUK ALIE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(206, 'Sore Istri Dari Masa Depan', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/SORE ISTRI DARI MASA DEPAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(207, 'Susah Sinyal', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/SUSAH SINYAL.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(208, 'Teka Teki Tika', '2026', 2, NULL, NULL, NULL, NULL, 'Aset/FILM INDONESIA/TEKA TEKI TIKA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(209, '20Th Century Girl', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/20TH CENTURY GIRL.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(210, 'Ballerina', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/BALLERINA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(211, 'Ditto', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/DITTO.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(212, 'Exhuma', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/EXHUMA.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(213, 'Midnight', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/MIDNIGHT.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(214, 'Parasite', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/PARASITE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(215, 'Soulmate', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/SOULMATE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(216, 'The Call', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/THE CALL.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(217, 'The King\'s Warden', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/THE KING\'S WARDEN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(218, 'The Witch 2', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/THE WITCH 2.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(219, 'The Witch', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/THE WITCH.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(220, 'Time To Hunt', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/TIME TO HUNT.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(221, 'Train To Busan', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/TRAIN TO BUSAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(222, 'Unlocked', '2026', 3, NULL, NULL, NULL, NULL, 'Aset/FILM KOREA/UNLOCKED.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 02:12:57', '2026-05-04 02:12:57'),
(312, 'Can This Love Be Translated', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/CAN THIS LOVE BE TRANSLATED.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 03:01:21', '2026-05-04 14:23:08'),
(490, 'A Silent Voice', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/A SILENT VOICE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(491, 'Attack On Titan', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/ATTACK ON TITAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(492, 'Black Butler', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/BLACK BUTLER.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(493, 'Bungo Stray Dogs', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/BUNGO STRAY DOGS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(494, 'Detective Conan', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/DETECTIVE CONAN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(495, 'Dr. Stone', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/DR. STONE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(496, 'Haikyu', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/HAIKYU.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(497, 'Howl\'s Moving Castle', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/HOWL\'S MOVING CASTLE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(498, 'Jujutsu Kaisen', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/JUJUTSU KAISEN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(499, 'Record Of Ragnarok', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/RECORD OF RAGNAROK.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(500, 'Spy X Family', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/SPY X FAMILY.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(501, 'Tokyo Revengers', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/TOKYO REVENGERS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(502, 'Wind Breaker', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/WIND BREAKER.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(503, 'You Iie In April', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/YOU IIE IN APRIL.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(504, 'Your Name', '2026', 12, NULL, NULL, NULL, NULL, 'Aset/ANIME/YOUR NAME.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(506, 'Descendants Of The Sun', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/DESCENDANTS OF THE SUN.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(507, 'Doctor Slump', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/DOCTOR SLUMP.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(512, 'Head Over Heels', '2026', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/HEAD OVER HEELS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(580, 'Your EyesTell', '2020', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/(🇯🇵) _𝗬𝗼𝘂𝗿 𝗘𝘆𝗲𝘀 𝗧𝗲𝗹𝗹_ ㅡ 2020.jpg', 'dQw4w9WgXcQ', NULL, 'dQw4w9WgXcQ', NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 22:44:24'),
(581, 'Cry Me A Sad River', '2026', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/cry me a sad river.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(582, 'Download (5)', '2026', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/download (5).jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(583, 'If Tomorrow Comes', '2026', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/IF TOMORROW COMES.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(584, 'It\'s A Summer Film!', '2026', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/It\'s a Summer Film!.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(585, 'Liverleaf', '2026', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/Liverleaf.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(586, 'Monster', '2026', 4, NULL, NULL, NULL, NULL, 'Aset/FILM JEPANG/Monster (2023).jpg', 'dQw4w9WgXcQ', NULL, 'dQw4w9WgXcQ', NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 22:43:55'),
(601, 'My Precious', '2026', 7, NULL, NULL, NULL, NULL, 'Aset/FILM THAILAND/MY PRECIOUS.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(602, 'Summer Night', '2026', 7, NULL, NULL, NULL, NULL, 'Aset/FILM THAILAND/SUMMER NIGHT.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(603, 'Thai Cave Rescue', '2026', 7, NULL, NULL, NULL, NULL, 'Aset/FILM THAILAND/THAI CAVE RESCUE.jpg', 'dQw4w9WgXcQ', NULL, NULL, NULL, 4.50, '2026-05-04 18:17:51', '2026-05-04 18:17:51'),
(604, 'The Medium', '2023', 7, NULL, NULL, NULL, NULL, 'Aset/FILM THAILAND/THE MEDIUM.jpg', 'dQw4w9WgXcQ', 'BGUS', 'dQw4w9WgXcQ', NULL, 1.00, '2026-05-04 18:17:51', '2026-05-04 22:57:21'),
(605, 'A Hundred Memories', '2025', 10, NULL, NULL, NULL, NULL, 'Aset/DRAMA KOREA/A HUNDRED MEMORIES.JPG', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/cZMioG6F-CI?si=WfdH3XziIXGEFvQy\" title=\"YouTube vide', 'Menceritakan kisah dua perempuan di tahun 80-an yang bekerja sebagai kenek bus.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/cZMioG6F-CI?si=WfdH3XziIXGEFvQy\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" r', NULL, 4.70, '2026-05-04 22:47:59', '2026-05-04 22:48:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `film_categories`
--

CREATE TABLE `film_categories` (
  `id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `film_categories`
--

INSERT INTO `film_categories` (`id`, `film_id`, `category_id`) VALUES
(137, 137, 10),
(138, 138, 10),
(139, 139, 10),
(140, 140, 10),
(142, 142, 10),
(143, 143, 10),
(144, 144, 10),
(145, 145, 10),
(146, 146, 10),
(147, 147, 10),
(148, 148, 10),
(149, 149, 10),
(150, 150, 10),
(151, 151, 10),
(152, 152, 10),
(153, 153, 10),
(154, 154, 1),
(155, 155, 1),
(156, 156, 1),
(157, 157, 1),
(158, 158, 1),
(159, 159, 1),
(160, 160, 1),
(161, 161, 1),
(162, 162, 1),
(163, 163, 1),
(164, 164, 1),
(165, 165, 1),
(166, 166, 8),
(167, 167, 8),
(168, 168, 8),
(169, 169, 8),
(170, 170, 8),
(171, 171, 8),
(172, 172, 8),
(174, 174, 8),
(175, 175, 8),
(176, 176, 5),
(177, 177, 5),
(178, 178, 5),
(179, 179, 5),
(180, 180, 5),
(181, 181, 5),
(182, 182, 5),
(183, 183, 5),
(184, 184, 5),
(185, 185, 5),
(186, 186, 2),
(187, 187, 2),
(188, 188, 2),
(189, 189, 2),
(190, 190, 2),
(191, 191, 2),
(192, 192, 2),
(193, 193, 2),
(194, 194, 2),
(195, 195, 2),
(196, 196, 2),
(197, 197, 2),
(198, 198, 2),
(199, 199, 2),
(200, 200, 2),
(201, 201, 2),
(202, 202, 2),
(203, 203, 2),
(204, 204, 2),
(205, 205, 2),
(206, 206, 2),
(207, 207, 2),
(208, 208, 2),
(209, 209, 3),
(210, 210, 3),
(211, 211, 3),
(212, 212, 3),
(213, 213, 3),
(214, 214, 3),
(215, 215, 3),
(216, 216, 3),
(217, 217, 3),
(218, 218, 3),
(219, 219, 3),
(220, 220, 3),
(221, 221, 3),
(222, 222, 3),
(226, 137, 10),
(227, 138, 10),
(228, 139, 10),
(229, 140, 10),
(231, 142, 10),
(232, 143, 10),
(233, 144, 10),
(234, 145, 10),
(235, 146, 10),
(236, 147, 10),
(237, 148, 10),
(238, 149, 10),
(239, 150, 10),
(240, 151, 10),
(241, 152, 10),
(242, 153, 10),
(243, 154, 1),
(244, 155, 1),
(245, 156, 1),
(246, 157, 1),
(247, 158, 1),
(248, 159, 1),
(249, 160, 1),
(250, 161, 1),
(251, 162, 1),
(252, 163, 1),
(253, 164, 1),
(254, 165, 1),
(255, 166, 8),
(256, 167, 8),
(257, 168, 8),
(258, 169, 8),
(259, 170, 8),
(260, 171, 8),
(261, 172, 8),
(263, 174, 8),
(264, 175, 8),
(265, 176, 5),
(266, 177, 5),
(267, 178, 5),
(268, 179, 5),
(269, 180, 5),
(270, 181, 5),
(271, 182, 5),
(272, 183, 5),
(273, 184, 5),
(274, 185, 5),
(275, 186, 2),
(276, 187, 2),
(277, 188, 2),
(278, 189, 2),
(279, 190, 2),
(280, 191, 2),
(281, 192, 2),
(282, 193, 2),
(283, 194, 2),
(284, 195, 2),
(285, 196, 2),
(286, 197, 2),
(287, 198, 2),
(288, 199, 2),
(289, 200, 2),
(290, 201, 2),
(291, 202, 2),
(292, 203, 2),
(293, 204, 2),
(294, 205, 2),
(295, 206, 2),
(296, 207, 2),
(297, 208, 2),
(298, 209, 3),
(299, 210, 3),
(300, 211, 3),
(301, 212, 3),
(302, 213, 3),
(303, 214, 3),
(304, 215, 3),
(305, 216, 3),
(306, 217, 3),
(307, 218, 3),
(308, 219, 3),
(309, 220, 3),
(310, 221, 3),
(311, 222, 3),
(315, 137, 10),
(316, 138, 10),
(317, 139, 10),
(318, 140, 10),
(320, 142, 10),
(321, 143, 10),
(322, 144, 10),
(323, 145, 10),
(324, 146, 10),
(325, 147, 10),
(326, 148, 10),
(327, 149, 10),
(328, 150, 10),
(329, 151, 10),
(330, 152, 10),
(331, 153, 10),
(332, 154, 1),
(333, 155, 1),
(334, 156, 1),
(335, 157, 1),
(336, 158, 1),
(337, 159, 1),
(338, 160, 1),
(339, 161, 1),
(340, 162, 1),
(341, 163, 1),
(342, 164, 1),
(343, 165, 1),
(344, 166, 8),
(345, 167, 8),
(346, 168, 8),
(347, 169, 8),
(348, 170, 8),
(349, 171, 8),
(350, 172, 8),
(352, 174, 8),
(353, 175, 8),
(354, 176, 5),
(355, 177, 5),
(356, 178, 5),
(357, 179, 5),
(358, 180, 5),
(359, 181, 5),
(360, 182, 5),
(361, 183, 5),
(362, 184, 5),
(363, 185, 5),
(364, 186, 2),
(365, 187, 2),
(366, 188, 2),
(367, 189, 2),
(368, 190, 2),
(369, 191, 2),
(370, 192, 2),
(371, 193, 2),
(372, 194, 2),
(373, 195, 2),
(374, 196, 2),
(375, 197, 2),
(376, 198, 2),
(377, 199, 2),
(378, 200, 2),
(379, 201, 2),
(380, 202, 2),
(381, 203, 2),
(382, 204, 2),
(383, 205, 2),
(384, 206, 2),
(385, 207, 2),
(386, 208, 2),
(387, 209, 3),
(388, 210, 3),
(389, 211, 3),
(390, 212, 3),
(391, 213, 3),
(392, 214, 3),
(393, 215, 3),
(394, 216, 3),
(395, 217, 3),
(396, 218, 3),
(397, 219, 3),
(398, 220, 3),
(399, 221, 3),
(400, 222, 3),
(401, 312, 10),
(402, 173, 8),
(403, 312, 10),
(406, 137, 10),
(407, 138, 10),
(408, 139, 10),
(409, 140, 10),
(411, 142, 10),
(412, 143, 10),
(413, 144, 10),
(414, 145, 10),
(415, 146, 10),
(416, 147, 10),
(417, 148, 10),
(418, 149, 10),
(419, 150, 10),
(420, 151, 10),
(421, 152, 10),
(422, 153, 10),
(423, 154, 1),
(424, 155, 1),
(425, 156, 1),
(426, 157, 1),
(427, 158, 1),
(428, 159, 1),
(429, 160, 1),
(430, 161, 1),
(431, 162, 1),
(432, 163, 1),
(433, 164, 1),
(434, 165, 1),
(435, 166, 8),
(436, 167, 8),
(437, 168, 8),
(438, 169, 8),
(439, 170, 8),
(440, 171, 8),
(441, 172, 8),
(442, 173, 8),
(443, 174, 8),
(444, 175, 8),
(445, 176, 5),
(446, 177, 5),
(447, 178, 5),
(448, 179, 5),
(449, 180, 5),
(450, 181, 5),
(451, 182, 5),
(452, 183, 5),
(453, 184, 5),
(454, 185, 5),
(455, 186, 2),
(456, 187, 2),
(457, 188, 2),
(458, 189, 2),
(459, 190, 2),
(460, 191, 2),
(461, 192, 2),
(462, 193, 2),
(463, 194, 2),
(464, 195, 2),
(465, 196, 2),
(466, 197, 2),
(467, 198, 2),
(468, 199, 2),
(469, 200, 2),
(470, 201, 2),
(471, 202, 2),
(472, 203, 2),
(473, 204, 2),
(474, 205, 2),
(475, 206, 2),
(476, 207, 2),
(477, 208, 2),
(478, 209, 3),
(479, 210, 3),
(480, 211, 3),
(481, 212, 3),
(482, 213, 3),
(483, 214, 3),
(484, 215, 3),
(485, 216, 3),
(486, 217, 3),
(487, 218, 3),
(488, 219, 3),
(489, 220, 3),
(490, 221, 3),
(491, 222, 3),
(492, 490, 12),
(493, 491, 12),
(494, 492, 12),
(495, 493, 12),
(496, 494, 12),
(497, 495, 12),
(498, 496, 12),
(499, 497, 12),
(500, 498, 12),
(501, 499, 12),
(502, 500, 12),
(503, 501, 12),
(504, 502, 12),
(505, 503, 12),
(506, 504, 12),
(507, 312, 10),
(508, 506, 10),
(509, 507, 10),
(510, 137, 10),
(511, 138, 10),
(512, 139, 10),
(513, 140, 10),
(514, 512, 10),
(515, 142, 10),
(516, 143, 10),
(517, 144, 10),
(518, 145, 10),
(519, 146, 10),
(520, 147, 10),
(521, 148, 10),
(522, 149, 10),
(523, 150, 10),
(524, 151, 10),
(525, 152, 10),
(526, 153, 10),
(527, 154, 1),
(528, 155, 1),
(529, 156, 1),
(530, 157, 1),
(531, 158, 1),
(532, 159, 1),
(533, 160, 1),
(534, 161, 1),
(535, 162, 1),
(536, 163, 1),
(537, 164, 1),
(538, 165, 1),
(539, 166, 8),
(540, 167, 8),
(541, 168, 8),
(542, 169, 8),
(543, 170, 8),
(544, 171, 8),
(545, 172, 8),
(546, 173, 8),
(547, 174, 8),
(548, 175, 8),
(549, 176, 5),
(550, 177, 5),
(551, 178, 5),
(552, 179, 5),
(553, 180, 5),
(554, 181, 5),
(555, 182, 5),
(556, 183, 5),
(557, 184, 5),
(558, 185, 5),
(559, 186, 2),
(560, 187, 2),
(561, 188, 2),
(562, 189, 2),
(563, 190, 2),
(564, 191, 2),
(565, 192, 2),
(566, 193, 2),
(567, 194, 2),
(568, 195, 2),
(569, 196, 2),
(570, 197, 2),
(571, 198, 2),
(572, 199, 2),
(573, 200, 2),
(574, 201, 2),
(575, 202, 2),
(576, 203, 2),
(577, 204, 2),
(578, 205, 2),
(579, 206, 2),
(580, 207, 2),
(581, 208, 2),
(583, 581, 4),
(584, 582, 4),
(585, 583, 4),
(586, 584, 4),
(587, 585, 4),
(589, 209, 3),
(590, 210, 3),
(591, 211, 3),
(592, 212, 3),
(593, 213, 3),
(594, 214, 3),
(595, 215, 3),
(596, 216, 3),
(597, 217, 3),
(598, 218, 3),
(599, 219, 3),
(600, 220, 3),
(601, 221, 3),
(602, 222, 3),
(603, 601, 7),
(604, 602, 7),
(605, 603, 7),
(608, 586, 4),
(609, 580, 4),
(611, 604, 7),
(612, 605, 10);

-- --------------------------------------------------------

--
-- Struktur dari tabel `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `review_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `film_id`, `rating`, `review_text`, `created_at`) VALUES
(19, 22, 138, 1, 'n', '2026-05-04 21:08:12'),
(20, 22, 137, 3, 'm', '2026-05-04 21:16:04'),
(21, 22, 137, 2, 'bgs', '2026-05-04 21:16:14'),
(22, 22, 604, 1, 'N', '2026-05-04 22:57:21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'admin_film', 'admin@filmdb.com', '0192023a7bbd73250516f069df18b500', 'user', '2026-05-04 01:22:02'),
(2, 'movie_lover', 'lover@email.com', '45fb45cd49d4fffa0c72db7e59450d4f', 'user', '2026-05-04 01:22:02'),
(3, 'kpop_fan', 'kpop@email.com', 'f0a7d6a49f524a7d389a78b47aebe980', 'user', '2026-05-04 01:22:02'),
(4, 'anime_enthusiast', 'anime@email.com', '884ecc7ac05cb5d52aa970f523a3b7e6', 'user', '2026-05-04 01:22:02'),
(5, 'kdrama_addict', 'kdrama@email.com', 'ccfa8e686e75809ce77402457ddbd670', 'user', '2026-05-04 01:22:02'),
(6, 'reviewer_pro', 'pro@email.com', '20b5cc850dacb1dcc21080fd26cc519e', 'user', '2026-05-04 01:22:02'),
(7, 'new_watcher', 'new@email.com', '68a0099b3f45357798639a30c5fe3154', 'user', '2026-05-04 01:22:02'),
(8, 'admin', 'admin@cinerate.local', '$2y$10$m3gx/qM8.s9.O56AefH3E.YVdeK13WFfeuJVZWLUhzrCvCd7R7Ws.', 'admin', '2026-05-04 02:12:39'),
(9, 'Admin CineRate', 'admin.cinerate@cinerate.local', '$2y$10$sby.ZpahmrE0VJspqcy1z.0reK3fq23.TuhtgjnsANEDspjBTvLlq', 'admin', '2026-05-04 02:12:39'),
(10, 'user', 'user@cinerate.local', '$2y$10$.Eo/WVQxITzNLGCiDlNaT.yJvpsnSGsl4.eWkyuh06fB4ZFJg5hsO', 'user', '2026-05-04 02:12:39'),
(22, 'Ayuumi Bilqis', 'ayuumibilqis@gmail.com', '$2y$10$jUPIubErByFPfPW984/tdOc5/8oLPXXCbBxsa/uTLG/3wGNRhJzjq', 'user', '2026-05-04 06:52:13');

-- --------------------------------------------------------

--
-- Struktur dari tabel `watchlists`
--

CREATE TABLE `watchlists` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `watchlists`
--

INSERT INTO `watchlists` (`id`, `user_id`, `film_id`, `created_at`) VALUES
(26, 22, 138, '2026-05-04 17:44:10');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `films`
--
ALTER TABLE `films`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_poster` (`poster`);

--
-- Indeks untuk tabel `film_categories`
--
ALTER TABLE `film_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `film_id` (`film_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indeks untuk tabel `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `film_id` (`film_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `watchlists`
--
ALTER TABLE `watchlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `film_id` (`film_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT untuk tabel `films`
--
ALTER TABLE `films`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=606;

--
-- AUTO_INCREMENT untuk tabel `film_categories`
--
ALTER TABLE `film_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=613;

--
-- AUTO_INCREMENT untuk tabel `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT untuk tabel `watchlists`
--
ALTER TABLE `watchlists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `film_categories`
--
ALTER TABLE `film_categories`
  ADD CONSTRAINT `film_categories_ibfk_1` FOREIGN KEY (`film_id`) REFERENCES `films` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `film_categories_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`film_id`) REFERENCES `films` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `watchlists`
--
ALTER TABLE `watchlists`
  ADD CONSTRAINT `watchlists_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `watchlists_ibfk_2` FOREIGN KEY (`film_id`) REFERENCES `films` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
