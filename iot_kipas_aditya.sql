-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 10, 2026 at 05:02 AM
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
-- Database: `iot_kipas_aditya`
--

-- --------------------------------------------------------

--
-- Table structure for table `data_sensor_aditya`
--

CREATE TABLE `data_sensor_aditya` (
  `id_data_aditya` int(11) NOT NULL,
  `suhu_aditya` float DEFAULT NULL,
  `kelembapan_aditya` float DEFAULT NULL,
  `waktu_aditya` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas_aditya`
--

CREATE TABLE `log_aktivitas_aditya` (
  `id_log_aditya` int(11) NOT NULL,
  `aktivitas_aditya` varchar(200) DEFAULT NULL,
  `waktu_aditya` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_aditya`
--

CREATE TABLE `pengaturan_aditya` (
  `id_setting_aditya` int(11) NOT NULL,
  `mode_aditya` enum('Auto','Manual') DEFAULT NULL,
  `status_kipas_aditya` int(11) DEFAULT NULL,
  `batas_suhu_aditya` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan_aditya`
--

INSERT INTO `pengaturan_aditya` (`id_setting_aditya`, `mode_aditya`, `status_kipas_aditya`, `batas_suhu_aditya`) VALUES
(1, 'Auto', 0, 30);

-- --------------------------------------------------------

--
-- Table structure for table `users_aditya`
--

CREATE TABLE `users_aditya` (
  `id_user_aditya` int(11) NOT NULL,
  `username_aditya` varchar(50) DEFAULT NULL,
  `password_aditya` varchar(100) DEFAULT NULL,
  `role_aditya` enum('admin','tamu') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users_aditya`
--

INSERT INTO `users_aditya` (`id_user_aditya`, `username_aditya`, `password_aditya`, `role_aditya`) VALUES
(1, 'admin', '12345', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `data_sensor_aditya`
--
ALTER TABLE `data_sensor_aditya`
  ADD PRIMARY KEY (`id_data_aditya`);

--
-- Indexes for table `log_aktivitas_aditya`
--
ALTER TABLE `log_aktivitas_aditya`
  ADD PRIMARY KEY (`id_log_aditya`);

--
-- Indexes for table `pengaturan_aditya`
--
ALTER TABLE `pengaturan_aditya`
  ADD PRIMARY KEY (`id_setting_aditya`);

--
-- Indexes for table `users_aditya`
--
ALTER TABLE `users_aditya`
  ADD PRIMARY KEY (`id_user_aditya`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `data_sensor_aditya`
--
ALTER TABLE `data_sensor_aditya`
  MODIFY `id_data_aditya` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_aktivitas_aditya`
--
ALTER TABLE `log_aktivitas_aditya`
  MODIFY `id_log_aditya` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengaturan_aditya`
--
ALTER TABLE `pengaturan_aditya`
  MODIFY `id_setting_aditya` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users_aditya`
--
ALTER TABLE `users_aditya`
  MODIFY `id_user_aditya` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
