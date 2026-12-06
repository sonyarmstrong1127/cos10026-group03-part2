-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 11:25 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `harvest_power`
--

-- --------------------------------------------------------

--
-- Table structure for table `eoi`
--

CREATE TABLE `eoi` (
  `EOInumber` int(10) UNSIGNED NOT NULL,
  `job_ref` char(5) NOT NULL,
  `first_name` varchar(20) NOT NULL,
  `last_name` varchar(20) NOT NULL,
  `dob` date NOT NULL,
  `gender` enum('female','male','other') NOT NULL,
  `street` varchar(40) NOT NULL,
  `suburb` varchar(40) NOT NULL,
  `state` enum('VIC','NSW','QLD','NT','WA','SA','TAS','ACT') NOT NULL,
  `postcode` char(4) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(12) NOT NULL,
  `skill_html` tinyint(1) NOT NULL DEFAULT 0,
  `skill_css` tinyint(1) NOT NULL DEFAULT 0,
  `skill_solar` tinyint(1) NOT NULL DEFAULT 0,
  `skill_data` tinyint(1) NOT NULL DEFAULT 0,
  `skill_other` tinyint(1) NOT NULL DEFAULT 0,
  `other_skills` text DEFAULT NULL,
  `status` enum('New','Current','Final') NOT NULL DEFAULT 'New',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `eoi`
--

INSERT INTO `eoi` (`EOInumber`, `job_ref`, `first_name`, `last_name`, `dob`, `gender`, `street`, `suburb`, `state`, `postcode`, `email`, `phone`, `skill_html`, `skill_css`, `skill_solar`, `skill_data`, `skill_other`, `other_skills`, `status`, `created_at`) VALUES
(1, 'RE109', 'Anna', 'Lee', '1998-03-14', 'female', '12 Collins St', 'Melbourne', 'VIC', '3000', 'anna@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'Current', '2026-12-06 10:23:50'),
(2, 'CO482', 'Minh', 'Tran', '2001-07-02', 'male', '5 George St', 'Sydney', 'NSW', '2000', 'minh@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'New', '2026-12-06 10:23:50'),
(3, 'RE109', 'Sarah', 'Nguyen', '1995-11-21', 'female', '8 Queen St', 'Brisbane', 'QLD', '4000', 'sarah@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'Final', '2026-12-06 10:23:50'),
(4, 'CO482', 'David', 'Smith', '1999-05-30', 'male', '3 King St', 'Perth', 'WA', '6000', 'david@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'New', '2026-12-06 10:23:50'),
(5, 'RE109', 'Huy', 'Phan', '2006-11-27', 'male', '12 Le Loi', 'Melbourne', 'VIC', '3000', 'huy@example.com', '0412 345 678', 1, 1, 0, 0, 0, NULL, 'New', '2026-12-06 10:23:50'),
(6, 'RE109', 'Emily', 'Wong', '1997-02-08', 'female', '21 Elizabeth St', 'Hobart', 'TAS', '7000', 'emily@example.com', '0456 111 222', 0, 0, 1, 1, 0, NULL, 'Current', '2026-12-06 10:23:50'),
(7, 'CO482', 'James', 'Brown', '1993-09-17', 'male', '40 King William St', 'Adelaide', 'SA', '5000', 'james@example.com', '0467 333 444', 1, 1, 0, 0, 1, 'Copywriting', 'New', '2026-12-06 10:23:50'),
(8, 'CO482', 'Olivia', 'Taylor', '2000-12-03', 'female', '7 Chapel St', 'Richmond', 'VIC', '3121', 'olivia@example.com', '0478 555 666', 1, 1, 0, 0, 0, NULL, 'Final', '2026-12-06 10:23:50'),
(9, 'RE109', 'Khoa', 'Do', '1996-06-25', 'male', '15 Church St', 'Parramatta', 'NSW', '2150', 'khoa@example.com', '0489 777 888', 0, 0, 1, 0, 1, 'Wind turbine maintenance', 'New', '2026-12-06 10:23:50'),
(10, 'RE109', 'Grace', 'Martin', '1994-04-11', 'other', '9 Mitchell St', 'Darwin', 'NT', '0800', 'grace@example.com', '0491 999 000', 0, 1, 1, 1, 0, NULL, 'New', '2026-12-06 10:23:50');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `eoi`
--
ALTER TABLE `eoi`
  ADD PRIMARY KEY (`EOInumber`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `eoi`
--
ALTER TABLE `eoi`
  MODIFY `EOInumber` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
