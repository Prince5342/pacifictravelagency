-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 24, 2026 at 05:51 AM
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
-- Database: `travel_site`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_section`
--

CREATE TABLE `about_section` (
  `id` int(11) NOT NULL,
  `subheading` varchar(100) NOT NULL,
  `heading` varchar(255) NOT NULL,
  `description1` text NOT NULL,
  `description2` text NOT NULL,
  `button_text` varchar(100) NOT NULL,
  `button_link` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `video_bg` varchar(255) NOT NULL,
  `video_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_section`
--

INSERT INTO `about_section` (`id`, `subheading`, `heading`, `description1`, `description2`, `button_text`, `button_link`, `image`, `video_bg`, `video_url`) VALUES
(1, 'About Us', 'Make Your Tour Memorable and Safe With Us', 'Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts. Separated they live in Bookmarksgrove right at the coast of the Semantics, a large language ocean.', '', 'Book Your Destination', '#', 'about-1.jpg', 'bg_4.jpg', 'https://vimeo.com/45830194');

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `destination_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `price` int(11) DEFAULT 0,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `full_name`, `email`, `created_at`) VALUES
(1, 'admin', '$2y$10$sZhYBftAXopx9d/G4tgLbusLs1kcUcZ/DbVp5dgGjRnjDsIDHHHvC', 'Super Admin', 'admin@pacific.com', '2026-09-11 03:35:54');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `excerpt` text NOT NULL,
  `content` text DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `published_date` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `excerpt`, `content`, `image`, `published_date`, `status`) VALUES
(1, 'Most Popular Place In This World', '', '', 'image_1.jpg', '2020-09-11', 1),
(2, 'Most Popular Place In This World', '', '', 'image_2.jpg', '2020-09-11', 1),
(3, 'Most Popular Place In This World', '', '', 'image_3.jpg', '2020-09-11', 1);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `tour_id` int(11) DEFAULT NULL,
  `hotel_id` int(11) DEFAULT NULL,
  `destination_id` int(11) DEFAULT NULL,
  `booking_date` date NOT NULL,
  `guests` int(11) NOT NULL,
  `total_price` varchar(50) NOT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `tour_id`, `hotel_id`, `destination_id`, `booking_date`, `guests`, `total_price`, `status`, `created_at`) VALUES
(14, 2, NULL, 1, NULL, '2026-10-18', 1, '$200.00', 'Confirmed', '2026-10-05 05:57:37'),
(15, 2, 3, NULL, NULL, '2026-10-25', 1, '$350.00', 'Cancelled', '2026-10-13 05:18:26'),
(16, 2, 1, NULL, NULL, '2026-10-25', 1, '$450.00', 'Confirmed', '2026-10-16 03:02:34');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(2, 'Prince', 'info@yourdomain.com', 'Information ', 'Got it!', '2026-10-06 03:52:00'),
(3, 'Meet', 'meet@gmail.com', 'Hello', 'Hiiiii\r\n', '2026-10-16 03:05:57');

-- --------------------------------------------------------

--
-- Table structure for table `cta_section`
--

CREATE TABLE `cta_section` (
  `id` int(11) NOT NULL,
  `heading` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `button_text` varchar(100) NOT NULL,
  `button_link` varchar(255) NOT NULL,
  `bg_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cta_section`
--

INSERT INTO `cta_section` (`id`, `heading`, `description`, `button_text`, `button_link`, `bg_image`) VALUES
(1, 'We Are Pacific A Travel Agency', 'We can manage your dream building A small river named Duden flows by their place', 'Ask For A Quote', '#', 'bg_2.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `tours_count` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) NOT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `state_id` int(11) DEFAULT NULL,
  `transportation_cost` int(11) DEFAULT 0,
  `food_cost` int(11) DEFAULT 0,
  `best_time` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `name`, `tours_count`, `image`, `display_order`, `status`, `state_id`, `transportation_cost`, `food_cost`, `best_time`) VALUES
(1, 'Agra', 5, 'dest_taj_new.jpg', 1, 1, 26, 0, 0, NULL),
(2, 'Rajasthan', 8, 'dest_rajasthan_new.jpg', 2, 1, 21, 0, 0, NULL),
(3, 'Kerala', 6, 'dest_kerala_new.jpg', 3, 1, 12, 0, 0, NULL),
(4, 'Goa', 10, 'dest_goa_new.jpg', 4, 1, NULL, 0, 0, NULL),
(5, 'Ladakh', 4, 'dest_ladakh_new.jpg', 5, 1, NULL, 0, 0, NULL),
(6, 'Varanasi', 3, 'dest_varanasi_new.jpg', 6, 1, NULL, 0, 0, NULL),
(7, 'Delhi', 0, 'dest_new_delhi_7.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(11, 'Uttar Pradesh', 0, 'dest_ayodhya_11.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(23, 'Himachal Pradesh', 0, 'dest_kasol_23.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(25, 'Jammu & Kashmir', 0, 'dest_srinagar_25.JPG', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(76, 'Tamil Nadu', 0, 'dest_rameswaram_76.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(78, 'Karnataka', 0, 'dest_bengaluru_78.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(84, 'Andhra Pradesh', 0, 'dest_visakhapatnam_84.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(89, 'Telangana', 0, 'dest_warangal_89.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(94, 'Lakshadweep', 0, 'dest_kavaratti_94.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar'),
(98, 'West Bengal', 0, 'dest_kolkata_98.jpg', 0, 1, NULL, 1500, 1000, 'Oct to Mar');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `title`, `image`, `status`, `created_at`) VALUES
(1, 'Taj Mahal, Agra', 'india_taj.jpg', 1, '2026-09-11 06:21:37'),
(2, 'Jaipur, Rajasthan', 'india_jaipur.jpg', 1, '2026-09-11 06:21:37'),
(3, 'Kerala Backwaters', 'india_kerala.jpg', 1, '2026-09-11 06:21:37'),
(4, 'Goa Beaches', 'india_goa.jpg', 1, '2026-09-11 06:21:37'),
(5, 'Ladakh Mountains', 'india_ladakh.jpg', 1, '2026-09-11 06:21:37'),
(6, 'Varanasi Ghats', 'india_varanasi.jpg', 1, '2026-09-11 06:21:37'),
(8, 'New Delhi, Delhi', 'dest_new_delhi_7.jpg', 1, '2026-09-26 03:55:24'),
(9, 'Red Fort, Delhi', 'dest_red_fort_8.jpg', 1, '2026-09-26 03:55:24'),
(10, 'India Gate, Delhi', 'dest_india_gate_9.jpg', 1, '2026-09-26 03:55:24'),
(11, 'Qutub Minar, Delhi', 'dest_qutub_minar_10.jpg', 1, '2026-09-26 03:55:24'),
(12, 'Ayodhya, Uttar Pradesh', 'dest_ayodhya_11.jpg', 1, '2026-09-26 03:55:24'),
(13, 'Lucknow, Uttar Pradesh', 'dest_lucknow_12.jpg', 1, '2026-09-26 03:55:24'),
(14, 'Mathura, Uttar Pradesh', 'dest_mathura_13.jpg', 1, '2026-09-26 03:55:24'),
(15, 'Udaipur, Rajasthan', 'dest_rajasthan_new.jpg', 1, '2026-09-26 03:55:24'),
(16, 'Kasol, Himachal Pradesh', 'dest_kasol_23.jpg', 1, '2026-09-26 03:55:24'),
(17, 'Spiti, Himachal Pradesh', 'dest_spiti_24.jpg', 1, '2026-09-26 03:55:24'),
(18, 'Srinagar, Jammu & Kashmir', 'dest_srinagar_25.JPG', 1, '2026-09-26 03:55:24'),
(19, 'Gulmarg, Jammu & Kashmir', 'dest_gulmarg_26.jpg', 1, '2026-09-26 03:55:24'),
(20, 'Pahalgam, Jammu & Kashmir', 'dest_pahalgam_27.jpeg', 1, '2026-09-26 03:55:24'),
(21, 'Sonamarg, Jammu & Kashmir', 'dest_sonamarg_28.jpg', 1, '2026-09-26 03:55:24'),
(22, 'Leh, Ladakh', 'dest_ladakh_new.jpg', 1, '2026-09-26 03:55:24'),
(23, 'North Goa, Goa', 'dest_goa_new.jpg', 1, '2026-09-26 03:55:24'),
(24, 'Rameswaram, Tamil Nadu', 'dest_rameswaram_76.jpg', 1, '2026-09-26 03:55:24'),
(25, 'Mahabalipuram, Tamil Nadu', 'dest_mahabalipuram_77.jpg', 1, '2026-09-26 03:55:24'),
(26, 'Bengaluru, Karnataka', 'dest_bengaluru_78.jpg', 1, '2026-09-26 03:55:24'),
(27, 'Gokarna, Karnataka', 'dest_gokarna_82.jpg', 1, '2026-09-26 03:55:24'),
(28, 'Chikmagalur, Karnataka', 'dest_chikmagalur_83.jpg', 1, '2026-09-26 03:55:24'),
(29, 'Visakhapatnam, Andhra Pradesh', 'dest_visakhapatnam_84.jpg', 1, '2026-09-26 03:55:24'),
(30, 'Tirupati, Andhra Pradesh', 'dest_tirupati_85.jpg', 1, '2026-09-26 03:55:24'),
(31, 'Warangal, Telangana', 'dest_warangal_89.jpg', 1, '2026-09-26 03:55:24'),
(32, 'Kavaratti, Lakshadweep', 'dest_kavaratti_94.jpg', 1, '2026-09-26 03:55:24'),
(33, 'Agatti, Lakshadweep', 'dest_agatti_95.jpg', 1, '2026-09-26 03:55:24'),
(34, 'Kolkata, West Bengal', 'dest_kolkata_98.jpg', 1, '2026-09-26 03:55:24');

-- --------------------------------------------------------

--
-- Table structure for table `hero_banner`
--

CREATE TABLE `hero_banner` (
  `id` int(11) NOT NULL,
  `subheading` varchar(100) NOT NULL,
  `heading` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `video_url` varchar(255) NOT NULL,
  `bg_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hero_banner`
--

INSERT INTO `hero_banner` (`id`, `subheading`, `heading`, `description`, `video_url`, `bg_image`) VALUES
(1, 'Welcome to Pacific', 'Discover Your Favorite Place with Us', 'Travel to the any corner of the world, without going around in circles', 'https://vimeo.com/45830194', 'bg_5.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `hotels`
--

CREATE TABLE `hotels` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `price` varchar(50) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `showers` int(11) NOT NULL,
  `beds` int(11) NOT NULL,
  `feature_tag` varchar(50) NOT NULL,
  `feature_icon` varchar(50) NOT NULL DEFAULT 'flaticon-sun-umbrella',
  `image` varchar(255) NOT NULL,
  `stars` int(11) NOT NULL DEFAULT 5,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotels`
--

INSERT INTO `hotels` (`id`, `name`, `location`, `price`, `duration_days`, `showers`, `beds`, `feature_tag`, `feature_icon`, `image`, `stars`, `status`) VALUES
(1, 'The Grand Resort', 'Goa', '$200/person', 8, 2, 3, 'Near Mountain', 'flaticon-mountains', 'hotel-resto-1.jpg', 5, 1),
(2, 'Mountain View Lodge', 'Manali', '$200/person', 10, 2, 3, 'Near Beach', 'flaticon-sun-umbrella', 'hotel-resto-2.jpg', 5, 1),
(3, 'City Center Inn', 'Delhi', '$200/person', 7, 2, 3, 'Near Beach', 'flaticon-sun-umbrella', 'hotel-resto-3.jpg', 5, 1),
(4, 'Palace Heritage', 'Jaipur', '$200/person', 8, 2, 3, 'Near Beach', 'flaticon-sun-umbrella', 'hotel-resto-4.jpg', 5, 1),
(5, 'Lakefront Retreat', 'Udaipur', '$200/person', 10, 2, 3, 'Near Beach', 'flaticon-sun-umbrella', 'hotel-resto-5.jpg', 5, 1),
(6, 'Coastal Paradise', 'Kerala', '$200/night', 3, 2, 3, 'Near Beach', 'flaticon-sun-umbrella', 'hotel-resto-6.jpg', 5, 1),
(7, 'The Oberoi Amarvilas', 'Agra', '$250/night', 1, 2, 2, 'Luxury', 'flaticon-king-size', 'hotel-resto-1.jpg', 5, 1),
(8, 'Taj Lake Palace', 'Udaipur', '$300/night', 1, 2, 1, 'Heritage', 'flaticon-sun-umbrella', 'hotel-resto-2.jpg', 5, 1),
(9, 'The Leela Palace', 'New Delhi', '$200/night', 1, 2, 2, 'City Center', 'flaticon-route', 'hotel-resto-3.jpg', 5, 1),
(10, 'ITC Grand Chola', 'Chennai', '$180/night', 1, 1, 2, 'Business', 'flaticon-king-size', 'hotel-resto-4.jpg', 5, 1),
(11, 'Rambagh Palace', 'Jaipur', '$400/night', 1, 2, 3, 'Royal', 'flaticon-sun-umbrella', 'hotel-resto-5.jpg', 5, 1),
(12, 'Kumarakom Lake Resort', 'Kerala', '$220/night', 1, 1, 2, 'Backwaters', 'flaticon-route', 'hotel-resto-6.jpg', 4, 1),
(13, 'The Oberoi Amarvilas', 'Agra', '$250/night', 1, 2, 2, 'Luxury', 'flaticon-king-size', 'hotel-resto-1.jpg', 5, 1),
(14, 'Taj Lake Palace', 'Udaipur', '$300/night', 1, 2, 1, 'Heritage', 'flaticon-sun-umbrella', 'hotel-resto-2.jpg', 5, 1),
(15, 'The Leela Palace', 'New Delhi', '$200/night', 1, 2, 2, 'City Center', 'flaticon-route', 'hotel-resto-3.jpg', 5, 1),
(16, 'ITC Grand Chola', 'Chennai', '$180/night', 1, 1, 2, 'Business', 'flaticon-king-size', 'hotel-resto-4.jpg', 5, 1),
(17, 'Rambagh Palace', 'Jaipur', '$400/night', 1, 2, 3, 'Royal', 'flaticon-sun-umbrella', 'hotel-resto-5.jpg', 5, 1),
(18, 'Kumarakom Lake Resort', 'Kerala', '$220/night', 1, 1, 2, 'Backwaters', 'flaticon-route', 'hotel-resto-6.jpg', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `inquiries`
--

CREATE TABLE `inquiries` (
  `id` int(11) NOT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `checkin_date` date DEFAULT NULL,
  `checkout_date` date DEFAULT NULL,
  `price_limit` varchar(100) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `tour_id` int(11) DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `review_text` text NOT NULL,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saved_trips`
--

CREATE TABLE `saved_trips` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `trip_type` varchar(50) NOT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `icon_class` varchar(50) NOT NULL,
  `bg_image` varchar(255) NOT NULL,
  `color_class` varchar(20) NOT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `description`, `icon_class`, `bg_image`, `color_class`, `display_order`, `status`) VALUES
(1, 'Activities', 'A small river named Duden flows by their place and supplies it with the necessary', 'flaticon-paragliding', 'services-1.jpg', 'color-1', 1, 1),
(2, 'Travel Arrangements', 'A small river named Duden flows by their place and supplies it with the necessary', 'flaticon-route', 'services-2.jpg', 'color-2', 2, 1),
(3, 'Private Guide', 'A small river named Duden flows by their place and supplies it with the necessary', 'flaticon-tour-guide', 'services-3.jpg', 'color-3', 3, 1),
(4, 'Location Manager', 'A small river named Duden flows by their place and supplies it with the necessary', 'flaticon-map', 'services-4.jpg', 'color-4', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `site_name` varchar(100) NOT NULL,
  `tagline` varchar(100) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `copyright_text` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `site_name`, `tagline`, `phone`, `email`, `address`, `facebook`, `twitter`, `instagram`, `copyright_text`) VALUES
(1, 'Pacific', 'Travel Agency', '+91 79900334414', 'info@yourdomain.com', '203 Fake St. Mountain View, San Francisco, California, USA', '#', '#', '#', 'All rights reserved | This template is made with love');

-- --------------------------------------------------------

--
-- Table structure for table `slider`
--

CREATE TABLE `slider` (
  `id` int(11) NOT NULL,
  `subheading` varchar(100) DEFAULT NULL,
  `heading` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `button_text` varchar(100) DEFAULT NULL,
  `button_link` varchar(255) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `slider`
--

INSERT INTO `slider` (`id`, `subheading`, `heading`, `image`, `button_text`, `button_link`, `display_order`, `status`, `created_at`) VALUES
(1, 'Iconic Heritage', 'Explore The Beauty of Taj Mahal', 'home_hero_new.jpg', 'View Packages', 'packages.php', 1, 1, '2026-09-11 06:21:37'),
(2, 'Vibrant Culture', 'Experience Royal Rajasthan', 'india_jaipur.jpg', 'View Packages', 'packages.php', 2, 1, '2026-09-11 06:21:37'),
(3, 'Nature\'s Paradise', 'Tranquility in Kerala Backwaters', 'india_kerala.jpg', 'View Packages', 'packages.php', 3, 1, '2026-09-11 06:21:37'),
(4, 'Beach Look', 'Goa The Beauty of Beach', '1790742471_india_goa.jpg', 'View Packages', 'packages.php', 3, 1, '2026-09-30 04:27:51');

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `best_time` varchar(255) DEFAULT NULL,
  `estimated_budget` varchar(100) DEFAULT NULL,
  `popular_food` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `name`, `description`, `best_time`, `estimated_budget`, `popular_food`, `image`) VALUES
(1, 'Andhra Pradesh', 'Explore the beautiful destinations in Andhra Pradesh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(2, 'Arunachal Pradesh', 'Explore the beautiful destinations in Arunachal Pradesh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(3, 'Assam', 'Explore the beautiful destinations in Assam.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(4, 'Bihar', 'Explore the beautiful destinations in Bihar.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(5, 'Chhattisgarh', 'Explore the beautiful destinations in Chhattisgarh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(6, 'Goa', 'Explore the beautiful destinations in Goa.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(7, 'Gujarat', 'Explore the beautiful destinations in Gujarat.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(8, 'Haryana', 'Explore the beautiful destinations in Haryana.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(9, 'Himachal Pradesh', 'Explore the beautiful destinations in Himachal Pradesh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(10, 'Jharkhand', 'Explore the beautiful destinations in Jharkhand.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(11, 'Karnataka', 'Explore the beautiful destinations in Karnataka.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(12, 'Kerala', 'Explore the beautiful destinations in Kerala.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(13, 'Madhya Pradesh', 'Explore the beautiful destinations in Madhya Pradesh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(14, 'Maharashtra', 'Explore the beautiful destinations in Maharashtra.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(15, 'Manipur', 'Explore the beautiful destinations in Manipur.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(16, 'Meghalaya', 'Explore the beautiful destinations in Meghalaya.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(17, 'Mizoram', 'Explore the beautiful destinations in Mizoram.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(18, 'Nagaland', 'Explore the beautiful destinations in Nagaland.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(19, 'Odisha', 'Explore the beautiful destinations in Odisha.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(20, 'Punjab', 'Explore the beautiful destinations in Punjab.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(21, 'Rajasthan', 'Explore the beautiful destinations in Rajasthan.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(22, 'Sikkim', 'Explore the beautiful destinations in Sikkim.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(23, 'Tamil Nadu', 'Explore the beautiful destinations in Tamil Nadu.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(24, 'Telangana', 'Explore the beautiful destinations in Telangana.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(25, 'Tripura', 'Explore the beautiful destinations in Tripura.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(26, 'Uttar Pradesh', 'Explore the beautiful destinations in Uttar Pradesh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(27, 'Uttarakhand', 'Explore the beautiful destinations in Uttarakhand.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(28, 'West Bengal', 'Explore the beautiful destinations in West Bengal.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(29, 'Andaman and Nicobar Islands', 'Explore the beautiful destinations in Andaman and Nicobar Islands.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(30, 'Chandigarh', 'Explore the beautiful destinations in Chandigarh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(31, 'Dadra and Nagar Haveli and Daman and Diu', 'Explore the beautiful destinations in Dadra and Nagar Haveli and Daman and Diu.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(32, 'Delhi', 'Explore the beautiful destinations in Delhi.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(33, 'Jammu and Kashmir', 'Explore the beautiful destinations in Jammu and Kashmir.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(34, 'Ladakh', 'Explore the beautiful destinations in Ladakh.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(35, 'Lakshadweep', 'Explore the beautiful destinations in Lakshadweep.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL),
(36, 'Puducherry', 'Explore the beautiful destinations in Puducherry.', 'October to March', '₹2000-₹5000', 'Traditional Local Cuisine', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tours`
--

CREATE TABLE `tours` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` varchar(50) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `showers` int(11) NOT NULL,
  `beds` int(11) NOT NULL,
  `feature_tag` varchar(50) NOT NULL,
  `feature_icon` varchar(50) NOT NULL DEFAULT 'flaticon-mountains',
  `image` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `transportation_cost` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tours`
--

INSERT INTO `tours` (`id`, `title`, `location`, `description`, `price`, `duration_days`, `showers`, `beds`, `feature_tag`, `feature_icon`, `image`, `status`, `transportation_cost`) VALUES
(1, 'Golden Triangle Tour', 'Delhi', NULL, '$450/person', 5, 2, 2, 'Cultural', 'flaticon-route', 'india_taj.jpg', 1, 0),
(2, 'Royal Rajasthan Retreat', 'Rajasthan', NULL, '$550/person', 7, 2, 3, 'Heritage', 'flaticon-mountains', 'india_jaipur.jpg', 1, 0),
(3, 'Tranquil Kerala Houseboat', 'Kerala', NULL, '$350/person', 4, 1, 1, 'Relaxing', 'flaticon-sun-umbrella', 'india_kerala.jpg', 1, 0),
(4, 'Goa Package', 'Goa', NULL, '$300/person', 6, 2, 2, 'Near Beach', 'flaticon-sun-umbrella', 'india_goa.jpg', 1, 0),
(5, 'Leh Ladakh Expedition', 'Ladakh', NULL, '$650/person', 8, 1, 2, 'Near Mountain', 'flaticon-mountains', 'india_ladakh.jpg', 1, 0),
(6, 'Spiritual Varanasi Journey', 'Varanasi', NULL, '$260/person', 3, 1, 1, 'Spiritual', 'flaticon-route', 'india_varanasi.jpg', 1, 0),
(9, 'Taj Mahal, Agra Package', 'Agra', 'Experience the majestic beauty of the Taj Mahal. This package includes a guided tour of the iconic monument and nearby historical sites.', '$200/person', 2, 1, 1, 'Iconic', 'flaticon-route', 'dest_taj_new.jpg', 1, 0),
(12, 'Uttar Pradesh Package', 'Uttar Pradesh', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_ayodhya_11.jpg', 1, 0),
(13, 'Himachal Pradesh Package', 'Himachal Pradesh', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_kasol_23.jpg', 1, 0),
(14, 'Jammu & Kashmir Package', 'Jammu & Kashmir', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_srinagar_25.JPG', 1, 0),
(15, 'Tamil Nadu Package', 'Tamil Nadu', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_rameswaram_76.jpg', 1, 0),
(16, 'Karnataka Package', 'Karnataka', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_bengaluru_78.jpg', 1, 0),
(17, 'Andhra Pradesh Package', 'Andhra Pradesh', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_visakhapatnam_84.jpg', 1, 0),
(18, 'Telangana Package', 'Telangana', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_warangal_89.jpg', 1, 0),
(19, 'Lakshadweep Package', 'Lakshadweep', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_kavaratti_94.jpg', 1, 0),
(20, 'West Bengal Package', 'West Bengal', NULL, '$300/person', 3, 1, 1, 'Scenic', 'flaticon-mountains', 'dest_kolkata_98.jpg', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'testuser', 'test@test.com', '$2y$10$EcArGMO06iUzTGQrgzpPheMK0P.KWYthRX7B7pCpaol6jwVTiLIny', '2026-09-11 03:39:11'),
(2, 'Prince', 'princechauhan5342@gmail.com', '$2y$10$tAgKq5L09yr9XLCPIVgs4.OR76OnlmD/YztrJ6ZDuj/HmORupxv36', '2026-09-11 03:43:40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_section`
--
ALTER TABLE `about_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cta_section`
--
ALTER TABLE `cta_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_banner`
--
ALTER TABLE `hero_banner`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hotels`
--
ALTER TABLE `hotels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inquiries`
--
ALTER TABLE `inquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `saved_trips`
--
ALTER TABLE `saved_trips`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tours`
--
ALTER TABLE `tours`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_section`
--
ALTER TABLE `about_section`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cta_section`
--
ALTER TABLE `cta_section`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=155;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `hero_banner`
--
ALTER TABLE `hero_banner`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hotels`
--
ALTER TABLE `hotels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `inquiries`
--
ALTER TABLE `inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saved_trips`
--
ALTER TABLE `saved_trips`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `slider`
--
ALTER TABLE `slider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tours`
--
ALTER TABLE `tours`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
