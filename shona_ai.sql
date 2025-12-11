-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2025 at 02:50 PM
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
-- Database: `shona_ai`
--

-- --------------------------------------------------------

--
-- Table structure for table `analysis_log`
--

CREATE TABLE `analysis_log` (
  `id` int(11) NOT NULL,
  `word` varchar(100) DEFAULT NULL,
  `prefix` varchar(50) DEFAULT NULL,
  `stem` varchar(100) DEFAULT NULL,
  `full_split` varchar(200) DEFAULT NULL,
  `predicted_class` varchar(20) DEFAULT NULL,
  `meaning` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `analysis_log`
--

INSERT INTO `analysis_log` (`id`, `word`, `prefix`, `stem`, `full_split`, `predicted_class`, `meaning`, `created_at`) VALUES
(1, 'zvibage', 'zvi', 'bage', 'zvi-bage', '8', 'Objects', '2025-11-30 07:22:27'),
(2, 'mukomana', 'mu', 'komana', 'mu-komana', '1', 'Person', '2025-11-30 07:24:53'),
(3, 'svisikana', '', 'svisikana', 'svisikana', 'unknown', 'unknown', '2025-11-30 07:53:33'),
(4, 'kutora', 'ku', 'tora', 'ku-tora', 'unknown', 'unknown', '2025-11-30 07:56:24'),
(5, 'tusikana', 'tu', 'sikana', 'tu-sikana', 'unknown', 'unknown', '2025-11-30 07:57:43'),
(6, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 07:58:29'),
(7, 'kasikana', 'ka', 'sikana', 'ka-sikana', 'unknown', 'unknown', '2025-11-30 07:59:10'),
(8, 'vanhu', 'va', 'nhu', 'va-nhu', '2', 'People', '2025-11-30 07:59:43'),
(9, 'Vashe', 'Va', 'she', 'Va-she', '2', 'People', '2025-11-30 08:00:27'),
(10, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:06:08'),
(11, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:10:18'),
(12, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:15:30'),
(13, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:21:34'),
(14, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:22:49'),
(15, 'zvibage', 'zvi', 'bage', 'zvi-bage', '8', 'Objects', '2025-11-30 08:23:01'),
(16, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:23:08'),
(17, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:23:52'),
(18, 'zvibage', 'zvi', 'bage', 'zvi-bage', '8', 'Objects', '2025-11-30 08:25:11'),
(19, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:25:20'),
(20, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:27:23'),
(21, 'tusikana', 'tu', 'sikana', 'tu-sikana', '13', 'Diminutive Plural', '2025-11-30 08:28:17'),
(22, 'mombe', 'm', 'ombe', 'm-ombe', 'unknown', 'unknown', '2025-11-30 08:28:50'),
(23, 'nguva', '', 'nguva', 'nguva', 'unknown', 'unknown', '2025-11-30 08:29:17'),
(24, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person', '2025-11-30 08:33:23'),
(25, 'svisikana', '', 'svisikana', 'svisikana', '1a', 'Kinship/Names', '2025-11-30 08:33:40'),
(26, 'gomo', '', 'gomo', 'gomo', '1a', 'Kinship/Names', '2025-11-30 08:34:13'),
(27, 'jira', '', 'jira', 'jira', '1a', 'Kinship/Names', '2025-11-30 08:34:58'),
(28, 'amai', '', 'amai', 'amai', '1a', 'Kinship/Names', '2025-11-30 08:35:13'),
(29, 'amai', '', 'amai', 'amai', 'unknown', 'unknown', '2025-11-30 08:35:47'),
(30, 'amai', '', 'amai', 'amai', 'unknown', 'unknown', '2025-11-30 08:45:22'),
(31, 'svisikana', '', 'svisikana', 'svisikana', 'unknown', 'unknown', '2025-11-30 08:45:34'),
(32, 'svisikana', '', 'svisikana', 'svisikana', 'unknown', 'unknown', '2025-11-30 08:45:52'),
(33, 'zigomana', 'zi', 'gomana', 'zi-gomana', '21', 'Augmentative/Pejorative (Large/Excessive)', '2025-11-30 08:47:19'),
(34, 'gomo', '', 'gomo', 'gomo', 'unknown', 'unknown', '2025-11-30 08:48:35'),
(35, 'mwana', 'mw', 'ana', 'mw-ana', 'unknown', 'unknown', '2025-11-30 08:49:11'),
(36, 'mombe', 'm', 'ombe', 'm-ombe', 'unknown', 'unknown', '2025-11-30 08:49:58'),
(37, 'bhasikoro', '', 'bhasikoro', 'bhasikoro', 'unknown', 'unknown', '2025-11-30 09:30:30'),
(38, 'VaGore', 'Va', 'Gore', 'Va-Gore', '2', 'People', '2025-11-30 09:30:55'),
(39, 'john', '', 'john', 'john', 'unknown', 'unknown', '2025-11-30 09:32:23'),
(40, 'mumunda', 'mu', 'munda', 'mu-munda', '1', 'Person', '2025-11-30 09:32:47'),
(41, 'mombe', 'm', 'ombe', 'm-ombe', 'unknown', 'unknown', '2025-11-30 10:16:16'),
(42, 'nguva', '', 'nguva', 'nguva', 'unknown', 'unknown', '2025-11-30 10:16:35'),
(43, 'svisikana', '', 'svisikana', 'svisikana', 'unknown', 'unknown', '2025-11-30 10:19:47'),
(44, 'mberi', 'm', 'beri', 'm-beri', 'unknown', 'unknown', '2025-11-30 10:56:18'),
(45, 'shure', '', 'shure', 'shure', 'unknown', 'unknown', '2025-11-30 10:56:40'),
(46, 'kumberi', 'ku', 'mberi', 'ku-mberi', '15', 'Infinitive (To do)', '2025-11-30 10:56:57'),
(47, 'hama', '', 'hama', 'hama', 'unknown', 'unknown', '2025-11-30 12:12:42'),
(48, 'nyoka', '', 'nyoka', 'nyoka', 'unknown', 'unknown', '2025-11-30 12:13:08'),
(49, 'baba', '', 'baba', 'baba', 'unknown', 'unknown', '2025-11-30 12:13:42'),
(50, 'babamusoro', '', 'babamusoro', 'babamusoro', 'unknown', 'unknown', '2025-11-30 12:14:07'),
(51, 'musoro', 'mu', 'soro', 'mu-soro', '1', 'Person', '2025-11-30 12:14:22'),
(52, 'misoro', 'mi', 'soro', 'mi-soro', '4', 'Trees/Misc', '2025-11-30 12:15:21'),
(53, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 12:45:31'),
(54, 'mombe', 'm', 'ombe', 'm-ombe', 'unknown', 'unknown', '2025-11-30 12:53:01'),
(55, 'musikana', 'mu', 'sikana', 'mu-sikana', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:12:35'),
(56, 'mubiki', 'mu', 'biki', 'mu-biki', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:14:41'),
(57, 'mubikirwi', 'mu', 'bikirwi', 'mu-bikirwi', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:15:07'),
(58, 'musoro', 'mu', 'soro', 'mu-soro', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:15:34'),
(59, 'kutamba', 'ku', 'tamba', 'ku-tamba', '15', 'Infinitive (To do)', '2025-11-30 13:17:23'),
(60, 'kumunda', 'ku', 'munda', 'ku-munda', '15', 'Infinitive (To do)', '2025-11-30 13:17:43'),
(61, 'mumusoro', 'mu', 'musoro', 'mu-musoro', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:19:15'),
(62, 'musoro', 'mu', 'soro', 'mu-soro', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:26:20'),
(63, 'mutondo', 'mu', 'tondo', 'mu-tondo', '3', 'Tree/Atmospheric/body parts/manner of action', '2025-11-30 13:28:32'),
(64, 'muromo', 'mu', 'romo', 'mu-romo', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:29:30'),
(65, 'mugoti', 'mu', 'goti', 'mu-goti', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:33:40'),
(66, 'musoro', 'mu', 'soro', 'mu-soro', '1', 'Person/agent/people who undergo action indicated by agent', '2025-11-30 13:47:57'),
(67, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 00:55:32'),
(68, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:26:48'),
(69, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:26:51'),
(70, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:27:21'),
(71, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:27:29'),
(72, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:27:30'),
(73, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:27:32'),
(74, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:27:34'),
(75, 'vana', 'va', 'na', 'va-na', '2', 'People', '2025-12-01 02:39:51'),
(76, 'vana', 'va', 'na', 'va-na', '2', 'People', '2025-12-01 02:39:53'),
(77, 'vana', 'va', 'na', 'va-na', '2', 'People', '2025-12-01 02:39:54'),
(78, 'vana', 'va', 'na', 'va-na', '2', 'People', '2025-12-01 02:39:57'),
(79, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:57:09'),
(80, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:57:12'),
(81, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:57:14'),
(82, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:57:15'),
(83, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 02:57:16'),
(84, 'munhuu', 'mu', 'nhuu', 'mu-nhuu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 03:00:53'),
(85, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 03:04:04'),
(86, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 07:48:38'),
(87, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 07:48:51'),
(88, 'vanhu', 'va', 'nhu', 'va-nhu', '2', 'People', '2025-12-01 07:56:56'),
(89, 'vanhu', 'va', 'nhu', 'va-nhu', '2', 'People', '2025-12-01 07:57:51'),
(90, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 07:59:46'),
(91, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-01 08:02:36'),
(92, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 10:05:14'),
(93, 'kumusha', 'ku', 'musha', 'ku-musha', '15', 'Infinitive (To do)', '2025-12-11 10:05:47'),
(94, 'kuenda', 'ku', 'enda', 'ku-enda', '15', 'Infinitive (To do)', '2025-12-11 10:06:27'),
(95, 'mumunda', 'mu', 'munda', 'mu-munda', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 10:07:07'),
(96, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 10:17:45'),
(97, 'mumunda', 'mu', 'munda', 'mu-munda', '18', 'Locative (Inside)', '2025-12-11 10:40:52'),
(98, 'pamunda', 'pa', 'munda', 'pa-munda', '16', 'Locative (At/On)', '2025-12-11 10:45:15'),
(99, 'kumunda', 'ku', 'munda', 'ku-munda', '15', 'Infinitive (To do)', '2025-12-11 10:46:02'),
(100, 'kufamba', 'ku', 'famba', 'ku-famba', '15', 'Infinitive (To do)', '2025-12-11 10:50:19'),
(101, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 11:33:56'),
(102, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 11:37:15'),
(103, 'mukomana', 'mu', 'komana', 'mu-komana', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 11:37:25'),
(104, 'munhu', 'mu', 'nhu', 'mu-nhu', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 12:35:44'),
(105, 'musoro', 'mu', 'soro', 'mu-soro', '1', 'Person/agent/people who undergo action indicated by agent', '2025-12-11 12:35:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `analysis_log`
--
ALTER TABLE `analysis_log`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `analysis_log`
--
ALTER TABLE `analysis_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
