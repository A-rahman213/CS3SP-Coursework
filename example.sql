-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Dec 08, 2026 at 10:43 PM
-- Server version: 8.4.13
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `appdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int NOT NULL,
  `post` varchar(8192) NOT NULL,
  `fromUser` varchar(2048) NOT NULL,
  `liked` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `post`, `fromUser`, `liked`) VALUES
(5, 'Hi everyone! I cant wait to get this service up and running!', 'aziz', NULL),
(6, 'Did anybody see the memo this week? I am so not doing a meeting at 5pm...', 'Azaan', NULL),
(7, 'Who\'s coming to the team\'s dinner tonight?', 'Imaan', NULL),
(8, 'Also if anybody is still in the office, can they get my headphones? I left them on my desk', 'Imaan', NULL),
(9, 'Sure! I\'m still in the office so I can get it', 'aziz', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `email` varchar(128) NOT NULL,
  `userpassword` varchar(256) NOT NULL,
  `username` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `userpassword`, `username`) VALUES
(12, 'aziz@aziz.com', '$2y$12$VSh95cVb0n.S1/eLFF5Xx.EmxdhcFitP6S/Q2N1OgPNzmDFB3ZD2a', 'aziz'),
(13, 'azaan@azaan.com', '$2y$12$0.cKRYLiW7WKQf2hx5soZeR070oxy6iY/M5Qf9toHY38KTRLymnie', 'Azaan'),
(14, 'imaan@imaan.com', '$2y$12$7QuRvy4mg/EMtd3qi/1hDOkRhvvh6KcFpic1lKKB6j1Tm0oCSpPI.', 'Imaan');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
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
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
