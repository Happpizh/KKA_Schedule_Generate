-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2024 at 01:57 AM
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
-- Database: `campustime`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `penulis` varchar(255) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `filepdf` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `judul`, `penulis`, `gambar`, `filepdf`) VALUES
(12, 'Semester 4', 'Rencana jadwal 1 dengan kelas pagi dan siang', 'img-schedule.jpg', 'jadwal (3).pdf'),
(13, 'Semester 5', 'Jadwal tanpa kelas pagi dan tanpa dosen A', 'img-schedule.jpg', 'jadwal (4).pdf'),
(14, 'Semester 1', 'Jadwal Tanpa Dosen A & B', 'img-schedule.jpg', 'jadwal (5).pdf'),
(17, 'Persiapan Semester 3', 'Tanpa jam 10:00 - 11:50', 'img-schedule.jpg', 'jadwal (17).pdf');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`) VALUES
(3, 'user', '$2y$10$KRBmvYT4xz2tqj83o5xlp.twr44rMM4F4xT3uH4Eres4pHa8mqvB6', 'user'),
(5, 'admin', '$2y$10$FM.ftUoKqlKfkDw9MDqiFegZoT9bXg8e060HHFkg2fZLQ579SL6DG', 'admin'),
(6, 'alif', '$2y$10$MRdWMQheJd1n6e0KNTixJeOhczgduVaxpbCrxUYcIX3Ywuqk6gSAu', 'user'),
(7, 'ezra', '$2y$10$QVZbhP8iynibpwa091vYuOYzzmlfQ4/CS7bkB4lZZK1zD9OQEMQje', 'user'),
(8, 'dia', '$2y$10$2/5gGkJ1wirvxvBh5gzAkeapcTvxaPcX1QKQiiDfWnnMZgvZEOeb2', 'user'),
(9, 'clive', '$2y$10$7xjV/C.jlxKj7itoDTiAUeVWYfWsLsIQqspVuq4Ry45bxrXHuXL8O', 'user'),
(10, 'clive2', '$2y$10$Er0kPIQe90gKb6nJV.MJnuw7VPlA.Zc800R8Y.HeqeDVMe4fjKt5S', 'user'),
(11, 'hapis', '$2y$10$shraHBuxqA3MvP1fL4V16eH7eY19Fix58oNew3e.EPB7YtejNmLhC', 'user'),
(12, 'clive3', '$2y$10$XUN9wQBM6Ls/g0MXjCEDM.UJ8a3lfQWfytxyQT0jArzmipVzyP.uO', 'user'),
(13, 'alif5', '$2y$10$0tfXhpO8jWVTkPN9Qp7U7.Mg90hfScO6YZNBP/BYqtT8w/EjwS4.C', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
