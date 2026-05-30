-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 30, 2026 at 02:40 PM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 7.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `news_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`) VALUES
(1, 'sport'),
(2, 'sport'),
(3, 'sport'),
(4, 'وفاء اسماعيل'),
(5, 'sport'),
(6, 'sport'),
(7, 'وفاء اسماعيل');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `image` varchar(100) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `deleted` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `details`, `image`, `category_id`, `user_id`, `deleted`) VALUES
(1, 'خبر تجريبي', 'هذا اول خبر', NULL, NULL, NULL, 1),
(2, 'dgdndjg', 'efjegng', NULL, 1, NULL, 0),
(3, 'خبر', 'جديد', NULL, 1, NULL, 0),
(4, 'h', 'hh', NULL, 1, NULL, 0),
(5, 'h', 'j', 'لقطة شاشة 2023-09-13 224706.png', 2, NULL, 0),
(6, 'dkgkg', 'mdfgmf g', 'لقطة شاشة 2023-09-13 224827.png', 1, NULL, 0),
(7, 'test', 'news', 'لقطة شاشة 2024-09-16 170441.png', 1, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(2, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(3, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(4, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(5, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(6, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(7, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(8, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(9, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(10, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(11, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456'),
(12, 'وفاء اسماعيل', 'wafaaismail854@gmail.com', '123456');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
