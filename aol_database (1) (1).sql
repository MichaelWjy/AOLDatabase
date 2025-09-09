-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2024 at 04:56 AM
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
-- Database: `aol database`
--

-- --------------------------------------------------------

--
-- Table structure for table `msbuyer`
--

CREATE TABLE `msbuyer` (
  `buyer` varchar(100) NOT NULL,
  `Buyer_ID` char(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `msbuyer`
--

INSERT INTO `msbuyer` (`buyer`, `Buyer_ID`) VALUES
('PT. Jayapura', 'B001'),
('PT. Palmeto', 'B002'),
('PT. Srikandi', 'B003'),
('PT. Sinar Barito', 'B004'),
('PT. Bintaro', 'B005'),
('PT. Pluit Raya', 'B006'),
('PT. Gerindo', 'B007'),
('PT. Marina Indah', 'B008'),
('PT. Nusa', 'B009'),
('PT. Ronin', 'B010');

-- --------------------------------------------------------

--
-- Table structure for table `mscompany`
--

CREATE TABLE `mscompany` (
  `CompanyID` char(5) NOT NULL,
  `CompanyName` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mscompany`
--

INSERT INTO `mscompany` (`CompanyID`, `CompanyName`) VALUES
('C001', 'MSC CORP'),
('C002', 'NEW CORP'),
('C003', 'MAERSK CORP'),
('C998', 'IOTEX'),
('C999', 'ATHERINA');

-- --------------------------------------------------------

--
-- Table structure for table `msship`
--

CREATE TABLE `msship` (
  `Ship_name` varchar(100) NOT NULL,
  `built_year` int(11) NOT NULL,
  `gt` int(11) NOT NULL,
  `dwt` int(11) NOT NULL,
  `length` int(11) NOT NULL,
  `width` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `msship`
--

INSERT INTO `msship` (`Ship_name`, `built_year`, `gt`, `dwt`, `length`, `width`) VALUES
('ATHERINA', 2016, 194250, 202036, 400, 59),
('IOTEX', 2020, 191008, 225000, 384, 60),
('MAASTRICHT MAERSK', 2013, 201705, 400694, 360, 65),
('MARSTAL MAERSK', 2018, 203953, 398997, 362, 65),
('MSC ARINA', 2019, 228741, 228111, 400, 61),
('MSC FEBE', 2019, 232618, 228149, 400, 62),
('MSC LORETO', 2023, 236184, 240000, 399, 60),
('NEW PROSPERITY', 2019, 214286, 190326, 399, 59),
('NEW WISDOM', 2018, 210691, 189766, 400, 58),
('SKAGEN MAERSK', 2014, 194849, 213971, 399, 59);

-- --------------------------------------------------------

--
-- Table structure for table `mstransaction`
--

CREATE TABLE `mstransaction` (
  `Transaction_ID` varchar(5) NOT NULL,
  `ship_name` varchar(100) DEFAULT NULL,
  `id_company` char(5) DEFAULT NULL,
  `Buyer_id` char(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mstransaction`
--

INSERT INTO `mstransaction` (`Transaction_ID`, `ship_name`, `id_company`, `Buyer_id`) VALUES
('T001', 'MSC LORETO', 'C001', 'B001'),
('T002', 'MSC FEBE', 'C001', 'B002'),
('T003', 'MSC ARINA', 'C001', 'B003'),
('T004', 'NEW PROSPERITY', 'C002', 'B004'),
('T005', 'NEW WISDOM', 'C002', 'B005'),
('T006', 'MARSTAL MAERSK', 'C003', 'B006'),
('T007', 'MAASTRICHT MAERSK', 'C003', 'B007'),
('T008', 'SKAGEN MAERSK', 'C003', 'B008'),
('T009', 'ATHERINA', 'C999', 'B009'),
('T010', 'IOTEX', 'C998', 'B010');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `msbuyer`
--
ALTER TABLE `msbuyer`
  ADD PRIMARY KEY (`Buyer_ID`);

--
-- Indexes for table `mscompany`
--
ALTER TABLE `mscompany`
  ADD PRIMARY KEY (`CompanyID`);

--
-- Indexes for table `msship`
--
ALTER TABLE `msship`
  ADD PRIMARY KEY (`Ship_name`);

--
-- Indexes for table `mstransaction`
--
ALTER TABLE `mstransaction`
  ADD PRIMARY KEY (`Transaction_ID`),
  ADD KEY `ship_name` (`ship_name`),
  ADD KEY `id_company` (`id_company`),
  ADD KEY `Buyer_id` (`Buyer_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `mstransaction`
--
ALTER TABLE `mstransaction`
  ADD CONSTRAINT `mstransaction_ibfk_1` FOREIGN KEY (`ship_name`) REFERENCES `msship` (`Ship_name`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mstransaction_ibfk_2` FOREIGN KEY (`id_company`) REFERENCES `mscompany` (`CompanyID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mstransaction_ibfk_3` FOREIGN KEY (`Buyer_id`) REFERENCES `msbuyer` (`Buyer_ID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
