-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 18, 2026 at 07:31 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem_booking_ruang_podcast`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `studio_id` int(11) DEFAULT NULL,
  `tanggal_booking` date DEFAULT NULL,
  `tanggal_pakai` date DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `total_bayar` int(11) DEFAULT NULL,
  `status_booking` varchar(20) DEFAULT NULL,
  `metode_pembayaran` varchar(30) DEFAULT NULL,
  `jumlah_bayar` int(11) DEFAULT NULL,
  `tanggal_bayar` date DEFAULT NULL,
  `status_pembayaran` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`booking_id`, `user_id`, `studio_id`, `tanggal_booking`, `tanggal_pakai`, `jam_mulai`, `jam_selesai`, `total_bayar`, `status_booking`, `metode_pembayaran`, `jumlah_bayar`, `tanggal_bayar`, `status_pembayaran`) VALUES
(2, 2, 2, '2025-12-02', '2025-12-10', '13:00:00', '15:00:00', 200000, 'pending', 'Transfer Bank', 200000, '2025-12-02', 'lunas'),
(3, 3, 3, '2025-12-03', '2025-12-11', '19:00:00', '22:00:00', 120000, 'confirmed', 'E-Wallet', 120000, '2025-12-03', 'lunas'),
(4, 4, 4, '2025-12-04', '2025-12-12', '08:00:00', '10:00:00', 250000, 'cancelled', 'QRIS', 0, NULL, 'failed'),
(5, 5, 5, '2025-12-05', '2025-12-13', '15:00:00', '17:00:00', 300000, 'confirmed', 'Transfer Bank', 300000, '2025-12-05', 'lunas');

--
-- Triggers `booking`
--
DELIMITER $$
CREATE TRIGGER `trg_before_payment_update` BEFORE UPDATE ON `booking` FOR EACH ROW BEGIN
    IF NEW.status_pembayaran = 'lunas'
       AND OLD.status_pembayaran <> 'lunas' THEN
        SET NEW.status_booking = 'confirmed';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `studio`
--

CREATE TABLE `studio` (
  `studio_id` int(11) NOT NULL,
  `nama_studio` varchar(100) DEFAULT NULL,
  `lokasi` varchar(100) DEFAULT NULL,
  `kapasitas` int(11) DEFAULT NULL,
  `harga_per_jam` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `studio`
--

INSERT INTO `studio` (`studio_id`, `nama_studio`, `lokasi`, `kapasitas`, `harga_per_jam`) VALUES
(1, 'Studio Alpha', 'Jakarta selatan', 4, 150000),
(2, 'Studio Bravo', 'Jakarta Barat', 6, 200000),
(3, 'Studio Echo', 'Jakarta Timur', 3, 120000),
(4, 'Studio CreatorX', 'Bandung', 5, 180000),
(5, 'Studio PoodPrime', 'Surabaya', 8, 300000);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `nama`, `email`, `no_hp`, `password`) VALUES
(1, 'Dimas', 'dimas@gmail.com', '08123456789', '12345'),
(2, 'Siti', 'Siti@example.com', '081223344556', '31234'),
(3, 'Budi', 'Budi@example.com', '081298765432', '53421'),
(4, 'Kevin', 'Kevin@example.com', '081211122233', '72382'),
(5, 'Rara', 'Rara@example.com', '081255566677', '98324');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_booking_lengkap`
-- (See below for the actual view)
--
CREATE TABLE `view_booking_lengkap` (
`nama` varchar(100)
,`nama_studio` varchar(100)
,`tanggal_pakai` date
,`jam_mulai` time
,`jam_selesai` time
,`total_bayar` int(11)
,`status_booking` varchar(20)
);

-- --------------------------------------------------------

--
-- Structure for view `view_booking_lengkap`
--
DROP TABLE IF EXISTS `view_booking_lengkap`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_booking_lengkap`  AS SELECT `u`.`nama` AS `nama`, `s`.`nama_studio` AS `nama_studio`, `b`.`tanggal_pakai` AS `tanggal_pakai`, `b`.`jam_mulai` AS `jam_mulai`, `b`.`jam_selesai` AS `jam_selesai`, `b`.`total_bayar` AS `total_bayar`, `b`.`status_booking` AS `status_booking` FROM ((`booking` `b` join `user` `u` on(`b`.`user_id` = `u`.`user_id`)) join `studio` `s` on(`b`.`studio_id` = `s`.`studio_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `studio_id` (`studio_id`);

--
-- Indexes for table `studio`
--
ALTER TABLE `studio`
  ADD PRIMARY KEY (`studio_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `studio`
--
ALTER TABLE `studio`
  MODIFY `studio_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`studio_id`) REFERENCES `studio` (`studio_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
