-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql313.infinityfree.com
-- Generation Time: Oct 24, 2025 at 04:34 PM
-- Server version: 11.4.7-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_40083807_rentify_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `privileges` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `user_id`, `privileges`) VALUES
(1, 7, NULL),
(2, 14, 'full');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `announcement_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `target_users` enum('all','customers','owners') DEFAULT 'all',
  `is_important` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`announcement_id`, `admin_id`, `title`, `message`, `target_users`, `is_important`, `created_at`) VALUES
(2, 7, 'first ever announcement!', 'testing', 'all', 1, '2025-10-20 17:38:26'),
(3, 7, 'normal announcement', 'new announcement', 'all', 0, '2025-10-20 17:45:42'),
(7, 7, 'lorem ipsum', 'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.\r\n\r\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.', 'all', 1, '2025-10-20 18:24:11'),
(9, 7, 'test', 'testest', 'all', 1, '2025-10-20 18:39:30'),
(10, 7, 'test', 'test', 'all', 1, '2025-10-20 19:04:08'),
(11, 7, 'testing live', ';asdlkfja;slf s;lkfaj; sdjfk;lsda', 'all', 1, '2025-10-24 19:05:59');

-- --------------------------------------------------------

--
-- Table structure for table `announcement_reads`
--

CREATE TABLE `announcement_reads` (
  `read_id` int(11) NOT NULL,
  `announcement_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `read_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcement_reads`
--

INSERT INTO `announcement_reads` (`read_id`, `announcement_id`, `user_id`, `read_at`) VALUES
(2, 7, 10, '2025-10-20 18:32:11'),
(3, 2, 10, '2025-10-20 18:32:11'),
(4, 3, 10, '2025-10-20 18:32:11'),
(5, 9, 10, '2025-10-20 18:39:35'),
(21, 9, 11, '2025-10-20 19:00:10'),
(22, 7, 11, '2025-10-20 19:00:10'),
(23, 2, 11, '2025-10-20 19:00:10'),
(24, 3, 11, '2025-10-20 19:00:10'),
(33, 10, 11, '2025-10-20 19:04:13'),
(78, 10, 10, '2025-10-23 02:42:10'),
(83, 10, 15, '2025-10-23 02:50:37'),
(84, 9, 15, '2025-10-23 02:50:37'),
(85, 7, 15, '2025-10-23 02:50:37'),
(86, 2, 15, '2025-10-23 02:50:37'),
(87, 3, 15, '2025-10-23 02:50:37'),
(393, 10, 12, '2025-10-23 08:16:03'),
(394, 9, 12, '2025-10-23 08:16:03'),
(395, 7, 12, '2025-10-23 08:16:03'),
(396, 2, 12, '2025-10-23 08:16:03'),
(397, 3, 12, '2025-10-23 08:16:03'),
(428, 11, 10, '2025-10-24 19:06:26'),
(440, 11, 11, '2025-10-24 19:20:59');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('confirmed','completed','cancelled') DEFAULT 'confirmed',
  `payment_status` enum('pending','completed','failed') DEFAULT 'pending',
  `booking_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `user_id`, `car_id`, `start_date`, `end_date`, `total_amount`, `status`, `payment_status`, `booking_date`) VALUES
(1, 10, 10, '2025-10-20', '2025-10-22', '99999999.99', 'cancelled', 'pending', '2025-10-20 08:44:30'),
(2, 10, 10, '2025-10-29', '2025-10-30', '99999999.00', 'cancelled', 'completed', '2025-10-20 08:54:41'),
(3, 10, 10, '2025-10-20', '2025-10-21', '99999999.00', 'cancelled', 'completed', '2025-10-20 09:08:50'),
(4, 10, 10, '2025-10-20', '2025-10-23', '3000.00', 'completed', 'completed', '2025-10-20 09:10:53'),
(5, 12, 11, '2025-10-20', '2025-10-23', '1200.00', 'completed', 'completed', '2025-10-20 12:16:33'),
(6, 10, 10, '2025-10-25', '2025-10-26', '1000.00', 'cancelled', 'pending', '2025-10-23 04:54:17'),
(7, 10, 10, '2025-10-25', '2025-10-26', '1000.00', 'cancelled', 'pending', '2025-10-23 04:56:32'),
(8, 10, 10, '2025-10-25', '2025-10-26', '1000.00', 'cancelled', 'pending', '2025-10-23 05:00:01'),
(9, 10, 11, '2025-10-24', '2025-10-25', '400.00', 'cancelled', 'pending', '2025-10-23 05:22:51'),
(10, 10, 11, '2025-10-25', '2025-10-26', '400.00', 'completed', 'completed', '2025-10-23 05:54:01'),
(11, 10, 11, '2025-10-27', '2025-10-28', '400.00', 'cancelled', 'pending', '2025-10-23 06:05:33'),
(12, 10, 11, '2025-10-28', '2025-10-29', '400.00', 'cancelled', 'pending', '2025-10-23 06:07:23'),
(13, 10, 10, '2025-10-28', '2025-10-29', '1000.00', 'completed', 'completed', '2025-10-23 06:09:11'),
(14, 10, 10, '2025-10-30', '2025-10-31', '1000.00', 'completed', 'completed', '2025-10-23 06:23:59'),
(15, 10, 6, '2025-10-25', '2025-10-26', '2000.00', 'completed', 'completed', '2025-10-24 11:09:24'),
(16, 10, 10, '2025-10-25', '2025-10-26', '1000.00', 'completed', 'completed', '2025-10-24 18:49:49');

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `car_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `type` enum('sedan','SUV','convertible','other') DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `fuel_type` enum('petrol','diesel','electric') DEFAULT NULL,
  `transmission` enum('manual','automatic') DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `status` enum('available','rented','under maintenance') DEFAULT 'available',
  `image` varchar(255) DEFAULT NULL,
  `location` varchar(100) NOT NULL DEFAULT 'Manila'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`car_id`, `owner_id`, `brand`, `model`, `year`, `type`, `capacity`, `fuel_type`, `transmission`, `price`, `status`, `image`, `location`) VALUES
(6, 1, 'Honda', 'City', 2022, 'sedan', 4, 'petrol', '', '2000.00', 'available', 'uploads/cars/car_68ceaf6d4afcc.jpg', 'Manila'),
(8, 2, 'Ford', 'Everest', 2025, 'SUV', 7, 'petrol', '', '4000.00', 'available', 'uploads/cars/car_68d23498d9a82.jpg', 'Manila'),
(9, 4, 'Toyota', 'Vios', 2023, 'sedan', 4, 'petrol', '', '2000.00', 'available', 'uploads/cars/placeholder.jpg', 'Manila'),
(10, 5, 'Jaguar F', 'Type R', 1998, '', 4, '', 'manual', '1000.00', 'available', 'uploads/cars/car_68fb5f07e86b9.jpg', 'Manila'),
(11, 5, 'Toyota', 'Trueno AE86 Sprinter', 1983, '', 4, '', 'manual', '400.00', 'available', 'uploads/cars/car_68f9fc1a90962.jpg', 'Manila');

-- --------------------------------------------------------

--
-- Table structure for table `conversations`
--

CREATE TABLE `conversations` (
  `conversation_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `car_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conversations`
--

INSERT INTO `conversations` (`conversation_id`, `customer_id`, `owner_id`, `car_id`, `created_at`) VALUES
(1, 6, 2, 8, '2025-10-17 18:37:42'),
(2, 10, 11, 10, '2025-10-20 08:04:13'),
(3, 10, 9, 9, '2025-10-20 10:53:34'),
(4, 12, 11, 10, '2025-10-20 10:55:29');

-- --------------------------------------------------------

--
-- Table structure for table `maintenance`
--

CREATE TABLE `maintenance` (
  `maintenance_id` int(11) NOT NULL,
  `car_id` int(11) DEFAULT NULL,
  `last_service_date` date DEFAULT NULL,
  `next_service_date` date DEFAULT NULL,
  `mileage` int(11) DEFAULT NULL,
  `service_type` enum('oil_change','tire_rotation','other') DEFAULT 'other'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `car_id` int(11) NOT NULL,
  `message_id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `type` enum('text','file') DEFAULT 'text',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`car_id`, `message_id`, `conversation_id`, `sender_id`, `receiver_id`, `message`, `file_path`, `type`, `timestamp`, `is_read`, `created_at`) VALUES
(10, 1, 2, 10, 11, 'asd', NULL, 'text', '2025-10-20 08:04:13', 1, '2025-10-20 16:04:13'),
(10, 2, 2, 11, 10, 'hello', NULL, 'text', '2025-10-20 08:05:31', 1, '2025-10-20 16:05:31'),
(10, 3, 2, 10, 11, 'how much is this car?', NULL, 'text', '2025-10-20 08:05:50', 1, '2025-10-20 16:05:50'),
(10, 4, 2, 11, 10, '9 milyon', NULL, 'text', '2025-10-20 08:05:57', 1, '2025-10-20 16:05:57'),
(10, 5, 2, 11, 10, '🤗', NULL, 'text', '2025-10-20 08:06:01', 1, '2025-10-20 16:06:01'),
(10, 6, 2, 11, 10, 'hello', NULL, 'text', '2025-10-20 08:13:52', 1, '2025-10-20 16:13:52'),
(10, 7, 2, 11, 10, 'bibilhin mo ba?', NULL, 'text', '2025-10-20 08:13:56', 1, '2025-10-20 16:13:56'),
(10, 8, 2, 10, 11, 'ayw ko kol', NULL, 'text', '2025-10-20 08:14:13', 1, '2025-10-20 16:14:13'),
(10, 9, 2, 11, 10, NULL, 'Uploads/chats/chat_68f5f7b83434f_logo (1).png', 'file', '2025-10-20 08:50:00', 1, '2025-10-20 16:50:00'),
(10, 10, 2, 10, 11, 'yoo available', NULL, 'text', '2025-10-20 09:10:17', 1, '2025-10-20 17:10:17'),
(10, 11, 2, 10, 11, '?', NULL, 'text', '2025-10-20 09:10:19', 1, '2025-10-20 17:10:19'),
(10, 12, 2, 11, 10, 'yes migga', NULL, 'text', '2025-10-20 09:10:32', 1, '2025-10-20 17:10:32'),
(10, 13, 2, 11, 10, 'just book ahead', NULL, 'text', '2025-10-20 09:10:36', 1, '2025-10-20 17:10:36'),
(10, 14, 2, 10, 11, 'hi', NULL, 'text', '2025-10-20 10:07:19', 1, '2025-10-20 18:07:19'),
(10, 15, 2, 11, 10, 'testing', NULL, 'text', '2025-10-20 10:15:00', 1, '2025-10-20 18:15:00'),
(10, 16, 2, 11, 10, 'asd', NULL, 'text', '2025-10-20 10:15:22', 1, '2025-10-20 18:15:22'),
(10, 17, 2, 10, 11, 'asd', NULL, 'text', '2025-10-20 10:15:33', 1, '2025-10-20 18:15:33'),
(10, 18, 2, 11, 10, 'asd', NULL, 'text', '2025-10-20 10:17:00', 1, '2025-10-20 18:17:00'),
(10, 19, 2, 10, 11, 'asd123', NULL, 'text', '2025-10-20 10:17:07', 1, '2025-10-20 18:17:07'),
(10, 20, 2, 11, 10, 'asd', NULL, 'text', '2025-10-20 10:20:28', 1, '2025-10-20 18:20:28'),
(10, 21, 2, 11, 10, 'testing nga kung realtime', NULL, 'text', '2025-10-20 10:20:39', 1, '2025-10-20 18:20:39'),
(10, 22, 2, 11, 10, 'testing ulit', NULL, 'text', '2025-10-20 10:20:56', 1, '2025-10-20 18:20:56'),
(10, 23, 2, 11, 10, 'asdasd', NULL, 'text', '2025-10-20 10:35:33', 1, '2025-10-20 18:35:33'),
(10, 24, 2, 11, 10, 'asd', NULL, 'text', '2025-10-20 10:43:26', 1, '2025-10-20 18:43:26'),
(10, 25, 2, 11, 10, '12312', NULL, 'text', '2025-10-20 10:44:31', 1, '2025-10-20 18:44:31'),
(10, 26, 2, 10, 11, '12312awd', NULL, 'text', '2025-10-20 10:49:55', 1, '2025-10-20 18:49:55'),
(10, 27, 2, 11, 10, 'asd', NULL, 'text', '2025-10-20 10:50:09', 1, '2025-10-20 18:50:09'),
(9, 28, 3, 10, 9, 'hey', NULL, 'text', '2025-10-20 10:53:34', 0, '2025-10-20 18:53:34'),
(10, 29, 4, 12, 11, 'hey', NULL, 'text', '2025-10-20 10:55:29', 1, '2025-10-20 18:55:29'),
(10, 30, 4, 12, 11, 'hey', NULL, 'text', '2025-10-20 11:04:45', 1, '2025-10-20 19:04:45'),
(10, 31, 4, 11, 12, 'asd', NULL, 'text', '2025-10-20 11:07:22', 1, '2025-10-20 19:07:22'),
(10, 32, 4, 12, 11, 'asd', NULL, 'text', '2025-10-20 11:07:44', 1, '2025-10-20 19:07:44'),
(10, 33, 4, 12, 11, 'asd', NULL, 'text', '2025-10-20 11:08:23', 1, '2025-10-20 19:08:23'),
(10, 34, 4, 11, 12, 'asd', NULL, 'text', '2025-10-20 11:08:25', 1, '2025-10-20 19:08:25'),
(10, 35, 4, 12, 11, 'asd', NULL, 'text', '2025-10-20 11:08:28', 1, '2025-10-20 19:08:28'),
(10, 36, 4, 11, 12, 'asd', NULL, 'text', '2025-10-20 11:08:31', 1, '2025-10-20 19:08:31'),
(10, 37, 4, 12, 11, 'asd', NULL, 'text', '2025-10-20 11:10:43', 1, '2025-10-20 19:10:43'),
(10, 38, 4, 11, 12, 'asd', NULL, 'text', '2025-10-20 11:17:54', 1, '2025-10-20 19:17:54'),
(10, 39, 4, 11, 12, 'testing vip', NULL, 'text', '2025-10-20 11:18:00', 1, '2025-10-20 19:18:00'),
(10, 40, 4, 12, 11, 'yes?', NULL, 'text', '2025-10-20 11:19:11', 1, '2025-10-20 19:19:11'),
(10, 41, 4, 11, 12, 'testing nga', NULL, 'text', '2025-10-20 11:23:03', 1, '2025-10-20 19:23:03'),
(10, 42, 2, 11, 10, 'hmmm', NULL, 'text', '2025-10-20 11:23:18', 1, '2025-10-20 19:23:18'),
(10, 43, 4, 12, 11, 'asd', NULL, 'text', '2025-10-20 11:30:50', 1, '2025-10-20 19:30:50'),
(10, 44, 2, 11, 10, 'testing nga', NULL, 'text', '2025-10-20 11:35:42', 1, '2025-10-20 19:35:42'),
(10, 45, 4, 11, 12, 'testing nga', NULL, 'text', '2025-10-20 11:35:55', 1, '2025-10-20 19:35:55'),
(10, 46, 4, 11, 12, 'lupit', NULL, 'text', '2025-10-20 11:36:02', 1, '2025-10-20 19:36:02'),
(10, 47, 4, 12, 11, 'gumagana nga', NULL, 'text', '2025-10-20 11:36:10', 1, '2025-10-20 19:36:10'),
(10, 48, 4, 11, 12, 'ayos ah', NULL, 'text', '2025-10-20 11:36:14', 1, '2025-10-20 19:36:14'),
(10, 49, 4, 12, 11, 'asdasd', NULL, 'text', '2025-10-20 11:36:37', 1, '2025-10-20 19:36:37'),
(10, 50, 4, 12, 11, 'asdasd', NULL, 'text', '2025-10-20 11:36:44', 1, '2025-10-20 19:36:44'),
(10, 51, 4, 12, 11, 'lkj', NULL, 'text', '2025-10-20 11:38:16', 1, '2025-10-20 19:38:16'),
(10, 52, 4, 12, 11, 'asdasd', NULL, 'text', '2025-10-20 11:56:40', 1, '2025-10-20 19:56:40'),
(10, 53, 4, 12, 11, 'asdasdasd', NULL, 'text', '2025-10-20 11:56:48', 1, '2025-10-20 19:56:48'),
(10, 54, 4, 12, 11, 'asdasd', NULL, 'text', '2025-10-20 11:57:07', 1, '2025-10-20 19:57:07'),
(10, 55, 4, 12, 11, 'asdasd', NULL, 'text', '2025-10-20 12:00:09', 1, '2025-10-20 20:00:09'),
(10, 56, 4, 12, 11, '123', NULL, 'text', '2025-10-20 12:00:10', 1, '2025-10-20 20:00:10'),
(10, 57, 4, 12, 11, 'test', NULL, 'text', '2025-10-20 12:03:43', 1, '2025-10-20 20:03:43'),
(10, 58, 4, 11, 12, 'asd', NULL, 'text', '2025-10-20 12:05:23', 1, '2025-10-20 20:05:23'),
(10, 59, 2, 10, 11, 'asd', NULL, 'text', '2025-10-20 12:58:10', 1, '2025-10-20 20:58:10'),
(10, 60, 2, 11, 10, 'asd', NULL, 'text', '2025-10-20 12:58:52', 1, '2025-10-20 20:58:52'),
(10, 61, 2, 11, 10, 'testing', NULL, 'text', '2025-10-20 13:25:38', 1, '2025-10-20 21:25:38'),
(10, 62, 2, 10, 11, 'test', NULL, 'text', '2025-10-20 13:25:43', 1, '2025-10-20 21:25:43'),
(10, 63, 2, 10, 11, 'test', NULL, 'text', '2025-10-20 13:26:07', 1, '2025-10-20 21:26:07'),
(10, 64, 2, 10, 11, 'test', NULL, 'text', '2025-10-20 13:33:05', 1, '2025-10-20 21:33:05'),
(10, 65, 2, 11, 10, 'test', NULL, 'text', '2025-10-20 13:33:09', 1, '2025-10-20 21:33:09'),
(10, 66, 2, 11, 10, 'testasdf', NULL, 'text', '2025-10-20 13:33:22', 1, '2025-10-20 21:33:22'),
(10, 67, 2, 11, 10, 'awsetasefas', NULL, 'text', '2025-10-20 13:33:51', 1, '2025-10-20 21:33:51'),
(10, 68, 2, 10, 11, 'hey', NULL, 'text', '2025-10-20 14:31:29', 1, '2025-10-20 22:31:29'),
(10, 69, 2, 11, 10, 'asdasd', NULL, 'text', '2025-10-20 14:31:45', 1, '2025-10-20 22:31:45'),
(10, 70, 2, 11, 10, 'asdasd', NULL, 'text', '2025-10-20 14:31:54', 1, '2025-10-20 22:31:54'),
(10, 71, 2, 10, 11, 'asdasd', NULL, 'text', '2025-10-20 14:31:58', 1, '2025-10-20 22:31:58'),
(10, 72, 2, 11, 10, 'boi', NULL, 'text', '2025-10-23 03:28:31', 1, '2025-10-23 11:28:31'),
(10, 73, 2, 10, 11, 'bat boi', NULL, 'text', '2025-10-23 03:28:43', 1, '2025-10-23 11:28:43'),
(10, 74, 2, 10, 11, 'testing', NULL, 'text', '2025-10-23 03:40:43', 1, '2025-10-23 11:40:43'),
(10, 75, 2, 11, 10, 'test', NULL, 'text', '2025-10-23 03:40:51', 1, '2025-10-23 11:40:51'),
(10, 76, 2, 11, 10, 'test', NULL, 'text', '2025-10-23 03:41:11', 1, '2025-10-23 11:41:11'),
(10, 77, 2, 11, 10, 'asdasd', NULL, 'text', '2025-10-23 03:46:47', 1, '2025-10-23 11:46:47'),
(10, 78, 2, 10, 11, 'asdsad', NULL, 'text', '2025-10-23 03:46:54', 1, '2025-10-23 11:46:54'),
(10, 79, 2, 11, 10, 'asdsad', NULL, 'text', '2025-10-23 03:46:57', 1, '2025-10-23 11:46:57'),
(10, 80, 2, 11, 10, 'asd', NULL, 'text', '2025-10-23 03:54:43', 1, '2025-10-23 11:54:43'),
(10, 81, 2, 11, 10, 'asdasd', NULL, 'text', '2025-10-23 03:54:51', 1, '2025-10-23 11:54:51'),
(10, 82, 2, 11, 10, 'testings', NULL, 'text', '2025-10-23 04:04:52', 1, '2025-10-23 12:04:52'),
(10, 83, 2, 11, 10, 'testings', NULL, 'text', '2025-10-23 04:05:01', 1, '2025-10-23 12:05:01'),
(10, 84, 2, 11, 10, 'asd', NULL, 'text', '2025-10-23 04:05:06', 1, '2025-10-23 12:05:06'),
(10, 85, 2, 10, 11, 'asd', NULL, 'text', '2025-10-23 06:18:40', 1, '2025-10-23 14:18:40'),
(10, 86, 2, 10, 11, 'asdad', NULL, 'text', '2025-10-23 06:18:57', 1, '2025-10-23 14:18:57'),
(10, 87, 2, 11, 10, 'asd', NULL, 'text', '2025-10-23 06:19:03', 1, '2025-10-23 14:19:03'),
(10, 88, 2, 10, 11, 'asd', NULL, 'text', '2025-10-23 06:19:09', 1, '2025-10-23 14:19:09'),
(10, 89, 2, 11, 10, 'hey', NULL, 'text', '2025-10-24 19:23:39', 1, '2025-10-24 12:23:39'),
(10, 90, 2, 10, 11, 'asd', NULL, 'text', '2025-10-24 20:11:18', 1, '2025-10-24 13:11:18');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `type` enum('booking_request','return_due','overdue','maintenance_due','system') DEFAULT 'system',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `owners`
--

CREATE TABLE `owners` (
  `owner_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `drivers_license` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `owners`
--

INSERT INTO `owners` (`owner_id`, `user_id`, `drivers_license`, `address`) VALUES
(1, 2, NULL, NULL),
(2, 3, NULL, NULL),
(3, 5, NULL, NULL),
(4, 9, NULL, NULL),
(5, 11, NULL, NULL),
(6, 13, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_method` enum('credit card','PayPal','other') DEFAULT NULL,
  `payment_status` enum('pending','completed','failed') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `booking_id`, `payment_date`, `payment_method`, `payment_status`) VALUES
(1, 2, '2025-10-20 08:57:36', '', 'completed'),
(2, 3, '2025-10-20 09:09:11', 'credit card', 'completed'),
(3, 4, '2025-10-20 09:10:56', 'PayPal', 'completed'),
(4, 5, '2025-10-20 12:21:21', '', 'completed'),
(5, 10, '2025-10-23 05:54:06', '', 'completed'),
(6, 13, '2025-10-23 06:10:24', 'credit card', 'completed'),
(7, 14, '2025-10-23 06:24:02', 'PayPal', 'completed'),
(8, 15, '2025-10-24 11:09:26', 'credit card', 'completed'),
(9, 16, '2025-10-24 18:52:56', '', 'completed');

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `promo_id` int(11) NOT NULL,
  `car_id` int(11) DEFAULT NULL,
  `promo_code` varchar(50) DEFAULT NULL,
  `discount_percentage` decimal(5,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `promotions`
--

INSERT INTO `promotions` (`promo_id`, `car_id`, `promo_code`, `discount_percentage`, `start_date`, `end_date`) VALUES
(1, 6, 'Honda22', '10.00', '2025-09-22', '2025-09-30'),
(2, 6, 'Honda22', '10.00', '2025-09-22', '2025-09-30');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `report_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `report_type` enum('car availability','financial report','user activity') DEFAULT NULL,
  `date_generated` timestamp NOT NULL DEFAULT current_timestamp(),
  `content` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`report_id`, `admin_id`, `report_type`, `date_generated`, `content`) VALUES
(1, 1, 'financial report', '2025-10-20 14:51:14', 'Total income: ₱0.00\nGenerated on: 2025-10-20 16:51:14'),
(2, 1, 'financial report', '2025-10-20 14:56:48', 'RENTIFY FINANCIAL REPORT\nGenerated on: 2025-10-20 16:56:48\n\nTotal Income: ₱200,004,198.00\nTotal Bookings: 5\nCompleted Bookings: 0\nPending Payments: 0\nTotal Cars: 5\nTotal Users: 10\n');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `car_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL
) ;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`review_id`, `car_id`, `user_id`, `booking_id`, `rating`, `comment`, `response`, `created_at`) VALUES
(1, 10, 10, 14, 3, 'good', NULL, '2025-10-23 09:48:59'),
(2, 11, 10, 10, 5, 'ang lupit nya gois para akong si Takumi Fujiwara🥰', NULL, '2025-10-23 10:07:27'),
(3, 6, 10, 15, 4, 'very nice great!', NULL, '2025-10-24 11:10:16'),
(4, 10, 10, 16, 4, 'Great!', NULL, '2025-10-24 19:14:28');

-- --------------------------------------------------------

--
-- Table structure for table `typingindicators`
--

CREATE TABLE `typingindicators` (
  `user_id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `is_typing` tinyint(1) DEFAULT 0,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `typingindicators`
--

INSERT INTO `typingindicators` (`user_id`, `conversation_id`, `is_typing`, `last_updated`) VALUES
(10, 2, 0, '2025-10-24 20:11:19'),
(10, 3, 0, '2025-10-20 10:53:35'),
(11, 2, 0, '2025-10-20 11:08:33'),
(12, 4, 0, '2025-10-20 11:10:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin','owner') NOT NULL,
  `contact_info` varchar(255) DEFAULT NULL,
  `status` enum('active','suspended','inactive') DEFAULT 'active',
  `suspend_until` datetime DEFAULT NULL,
  `deactivation_reason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `password`, `role`, `contact_info`, `status`, `suspend_until`, `deactivation_reason`) VALUES
(2, 'owner', 'owner@ow.com', '$2y$10$FxlScxHkcIThGtJHdnIZpOabimmaKvnw4vZoaWLvi2XpfqrGYtW2C', 'owner', '123456', 'active', NULL, NULL),
(3, 'Claire Manjares', 'claire@gmail.com', '$2y$10$WPOLTMJWP00QDhsrzoX65uAgt.qUSZ3dIbWTqv8sP/kpsYKddU4pa', 'owner', '1234567', 'active', NULL, NULL),
(4, 'Marlon De Torres', 'gids.marlon22@gmail.com', '$2y$10$RuLh473eP5gJOfU0zJsXH.mzQGbXKZ/C2aJWyJxFlTcERXli8Bxl6', 'customer', '123456789', 'active', NULL, NULL),
(5, 'new', 'nowner@ow.com', '$2y$10$/X2FfEHU7f8hj8W9t8sHn.lLUGykADRli.BCrkEk4l5lFc5lSHuIq', 'owner', '12345', 'active', NULL, NULL),
(6, 'demo user', 'user@customer.com', '$2y$10$thXflW.xvMeP4uj6xPR3YuBVhfNZYUeoSFIrvuTJH.MIPBXM0tP7y', 'customer', '123454321', 'active', NULL, NULL),
(7, 'admin', 'admin@admin.com', '$2y$10$sPz9MwbQFcu4PkpX3pRb1O/Ol8gs6iBChnnFTWEhB5TR9ipNs38je', 'admin', '123456789', 'active', NULL, NULL),
(9, 'demo owner', 'demo@owner.com', '$2y$10$qgLEMiF.jHSfMhFJVuiKfe0a7AApDc32GL43oVwmLPNTqERDmExEC', 'owner', '1234567', 'active', NULL, NULL),
(10, 'John Russel Pangilinan', 'johnrussel.pangilinan@gmail.com', '$2y$10$L1JqOmf6JpGXbvDfNqlxb.J5tdGNLYv9QuUGWSUQgfFJC/kI6fWOa', 'customer', '09565804855', 'active', NULL, NULL),
(11, 'Rentify', 'rentifynoreply@gmail.com', '$2y$10$SqiPQK6lugCgCPyIp25KjeC1HdbY1bRPsd/kn/hEW/LpI7X.69Kn.', 'owner', '09565804855', 'active', NULL, NULL),
(12, 'VIP', 'john_russel_pangilinan@bec.edu.ph', '$2y$10$rLmSbBFV43DNsDgmpZtVyOXHEpDTpFOiZCVa.bmxQrpqPIWEXQBBO', 'customer', '09565804855', 'active', NULL, NULL),
(13, 'student1', 'shinwolford119@gmail.com', '$2y$10$LSR6U10WYddmAb8TZ5C6MezfrwJGrCYGHrX43hAMfKmarJAMY8nRK', 'owner', '09565804855', 'active', NULL, NULL),
(14, 'jeyar', 'jirrrr.jeyar.dango@gmail.com', '$2y$10$NajyB7.SpYxCIhkYgbhRZ.9aQc1xYcXRBuheBBhyCN1X8UFHrYkFa', 'admin', '09565804855', 'active', NULL, NULL),
(15, 'testaccount', 'testaccount@123.com', '$2y$10$Kqiie4.p.IbItUTXMWwouuMrVt/kgxwRC56TFPGpJ6avUBfHysVme', 'customer', '12312', 'active', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`announcement_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `announcement_reads`
--
ALTER TABLE `announcement_reads`
  ADD PRIMARY KEY (`read_id`),
  ADD UNIQUE KEY `unique_announcement_user` (`announcement_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`car_id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`conversation_id`),
  ADD UNIQUE KEY `unique_convo` (`customer_id`,`owner_id`,`car_id`),
  ADD KEY `owner_id` (`owner_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `maintenance`
--
ALTER TABLE `maintenance`
  ADD PRIMARY KEY (`maintenance_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`),
  ADD KEY `fk_car_id` (`car_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `owners`
--
ALTER TABLE `owners`
  ADD PRIMARY KEY (`owner_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`promo_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `typingindicators`
--
ALTER TABLE `typingindicators`
  ADD PRIMARY KEY (`user_id`,`conversation_id`),
  ADD KEY `conversation_id` (`conversation_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `announcement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `announcement_reads`
--
ALTER TABLE `announcement_reads`
  MODIFY `read_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=464;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `car_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `conversation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `maintenance`
--
ALTER TABLE `maintenance`
  MODIFY `maintenance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `owners`
--
ALTER TABLE `owners`
  MODIFY `owner_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `promo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admins`
--
ALTER TABLE `admins`
  ADD CONSTRAINT `admins_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `announcement_reads`
--
ALTER TABLE `announcement_reads`
  ADD CONSTRAINT `announcement_reads_ibfk_1` FOREIGN KEY (`announcement_id`) REFERENCES `announcements` (`announcement_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `announcement_reads_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`) ON DELETE CASCADE;

--
-- Constraints for table `cars`
--
ALTER TABLE `cars`
  ADD CONSTRAINT `cars_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `owners` (`owner_id`) ON DELETE CASCADE;

--
-- Constraints for table `conversations`
--
ALTER TABLE `conversations`
  ADD CONSTRAINT `conversations_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `conversations_ibfk_2` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `conversations_ibfk_3` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`);

--
-- Constraints for table `maintenance`
--
ALTER TABLE `maintenance`
  ADD CONSTRAINT `maintenance_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`);

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `fk_car_id` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`),
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`conversation_id`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `messages_ibfk_3` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `owners` (`owner_id`);

--
-- Constraints for table `owners`
--
ALTER TABLE `owners`
  ADD CONSTRAINT `owners_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE;

--
-- Constraints for table `promotions`
--
ALTER TABLE `promotions`
  ADD CONSTRAINT `promotions_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`);

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`) ON DELETE CASCADE;

--
-- Constraints for table `typingindicators`
--
ALTER TABLE `typingindicators`
  ADD CONSTRAINT `typingindicators_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `typingindicators_ibfk_2` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`conversation_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
