-- --------------------------------------------------------
-- SQL Fix untuk Hosting Shared
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- 1. Tabel Article
CREATE TABLE IF NOT EXISTS `article` (
  `id` int NOT NULL AUTO_INCREMENT,
  `judul` text,
  `isi` text,
  `gambar` text,
  `tanggal` datetime DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `article` (`id`, `judul`, `isi`, `gambar`, `tanggal`, `username`) VALUES
(8, 'Ruang Kelas', 'Ruang kelas berfungsi sebagai tempat berlangsungnya kegiatan belajar mengajar antara dosen dan mahasiswa.', 'ruangkelas.jpg', '2026-01-14 21:20:35', 'Ade Ayu Fitriana'),
(9, 'Kelompok Belajar', 'Kelompok belajar berfungsi untuk bekerja sama dalam memahami materi, berdiskusi, dan saling membantu agar lebih mudah memahami pelajaran.', 'kelompokbelajar.jpg', '2026-01-14 21:20:35', 'Ade Ayu Fitriana'),
(10, 'Lab.Komputer', 'Lab komputer berfungsi sebagai tempat praktik, pelatihan, dan pengembangan keterampilan di bidang teknologi dan komputer.', 'labkomputer.jpg', '2026-01-14 21:20:35', 'Ade Ayu Fitriana'),
(11, 'Perpustakaan Kampus', 'Perpustakaan kampus berfungsi sebagai pusat belajar dan sumber informasi untuk mendukung kegiatan pendidikan, penelitian, serta pengembangan ilmu pengetahuan.', 'perpuskampus.jpg', '2026-01-14 21:20:35', 'Ade Ayu Fitriana'),
(12, 'Aula Kampus', 'Aula kampus berfungsi sebagai tempat penyelenggaraan kegiatan besar seperti seminar, wisuda, rapat, dan acara kemahasiswaan.', 'aulakampus.jpg', '2026-01-14 21:20:35', 'Ade Ayu Fitriana');

-- 2. Tabel Gallery
CREATE TABLE IF NOT EXISTS `gallery` (
  `id` int NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `tanggal` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `gallery` (`id`, `judul`, `gambar`, `tanggal`) VALUES
(5, 'Universitas', '20260114223936.jpg', '2026-01-14 22:39:36'),
(6, 'Belajar Bersama', '20260114224004.jpg', '2026-01-14 22:40:04'),
(7, 'Wisuda', '20260114224030.jpg', '2026-01-14 22:40:30'),
(8, 'Aula Kampus', '20260114224122.jpg', '2026-01-14 22:41:22'),
(9, 'Foodcourt', '20260114224158.jpg', '2026-01-14 22:41:58'),
(10, 'Taman Kampus', '20260114224223.jpg', '2026-01-14 22:42:23');

-- 3. Tabel User
CREATE TABLE IF NOT EXISTS `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` text NOT NULL,
  `foto` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `user` (`id`, `username`, `password`, `foto`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '20260114225119.jpg'),
(3, 'danny', '21232f297a57a5a743894a0e4a801fc3', ''),
(5, 'Ade', 'e10adc3949ba59abbe56e057f20f883e', ''),
(6, 'Ayu', 'e10adc3949ba59abbe56e057f20f883e', ''),
(7, 'Fitriana', 'e10adc3949ba59abbe56e057f20f883e', ''),
(8, 'Ade Ayu Fitriana', 'e10adc3949ba59abbe56e057f20f883e', '');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;