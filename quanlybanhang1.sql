-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 30, 2023 at 07:49 AM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 7.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `quanlybanhang1`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_act`
--

CREATE TABLE `tbl_act` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_act`
--

INSERT INTO `tbl_act` (`id`, `name`, `slug`, `status`, `created_ad`) VALUES
(1, 'Nhập kho', 'nhap-kho', 1, '2023-01-10 06:09:23'),
(2, 'Xuất kho', 'xuat-kho', 1, '2023-01-10 06:09:23'),
(3, 'Hủy kệ', 'huy-ke', 1, '2023-01-10 06:09:23');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_brand`
--

CREATE TABLE `tbl_brand` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) CHARACTER SET utf8 NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_brand`
--

INSERT INTO `tbl_brand` (`id`, `name`, `address`, `status`, `created_ad`) VALUES
(1, 'Cơ sở 1', '61/8 30 Tháng 4, Hồ Chí Minh', 1, '2023-01-09 16:23:55'),
(2, 'Cơ sở 2', '120 Võ Văn Tần, Hồ Chí Minh', 1, '2023-01-09 16:23:55'),
(3, 'Cơ sở 3', 'chưa mở', 1, '2023-03-08 13:34:30');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_classify`
--

CREATE TABLE `tbl_classify` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_classify`
--

INSERT INTO `tbl_classify` (`id`, `name`, `slug`, `title`, `status`, `created_at`) VALUES
(1, 'Bánh quy & Bánh bông lan', NULL, NULL, 1, '2023-01-10 09:34:52'),
(2, 'Kẹo dẻo & Kẹo cứng', NULL, NULL, 1, '2023-01-10 09:34:52'),
(3, 'Sô cô la', NULL, NULL, 1, '2023-01-10 09:34:52'),
(4, 'Thạch rau câu', NULL, NULL, 1, '2023-01-10 09:34:52'),
(5, 'Bánh quy bơ', NULL, NULL, 1, '2023-01-10 09:34:52'),
(6, 'Bánh ngọt & Macaron', NULL, NULL, 1, '2023-01-10 09:34:52'),
(7, 'Bánh Mochi', NULL, NULL, 1, '2023-01-10 09:34:52'),
(8, 'Kẹo mút & Bánh nướng', NULL, NULL, 1, '2023-01-10 09:34:52'),
(9, 'Bánh que & Kẹo xốp', NULL, NULL, 1, '2023-01-10 09:34:52'),
(10, 'Kẹo sữa & Kẹo viên', NULL, NULL, 1, '2023-01-10 09:34:52'),
(11, 'Quà tặng & Bánh theo mùa', NULL, NULL, 1, '2023-01-10 09:34:52'),
(12, 'Kẹo cao su & Ăn vặt khác', NULL, NULL, 1, '2023-01-10 17:30:31');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_from_where`
--

CREATE TABLE `tbl_from_where` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `note` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_from_where`
--

INSERT INTO `tbl_from_where` (`id`, `name`, `slug`, `note`, `status`, `created_ad`) VALUES
(1, 'Thấy trực tiếp', 'NV', 'Mua tại shop', 1, '2023-01-10 06:03:55'),
(2, 'Page chị Linh', 'NV', 'Đơn từ page chị Linh', 1, '2023-01-10 06:03:55'),
(3, 'CTV', 'CTV', 'Đơn từ CTV', 1, '2023-01-10 06:03:55'),
(4, 'Page', 'NV', 'Đơn từ page', 1, '2023-01-10 06:03:55'),
(5, 'Page shop', 'NV', 'Đơn từ zalo, sđt và page shop', 1, '2023-01-10 06:03:55'),
(6, 'CTV Nam', 'CTV', 'Đơn từ CTV Nam', 1, '2023-02-23 11:28:25'),
(7, 'CTV A Ngọc', 'CTV', 'Đơn từ CTV A Ngọc', 1, '2023-02-23 11:28:25'),
(8, 'Page Minh', 'NV', 'Đơn từ page Minh', 1, '2023-02-23 11:29:26');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_payment_status`
--

CREATE TABLE `tbl_payment_status` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_ad` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_payment_status`
--

INSERT INTO `tbl_payment_status` (`id`, `name`, `type`, `status`, `created_ad`, `updated_ad`) VALUES
(1, 'Tiền mặt', 'OK', 1, '2023-01-10 06:06:19', NULL),
(2, 'Chuyển khoản', 'OK', 1, '2023-01-10 06:06:19', NULL),
(3, 'COD Viettel', 'COD', 1, '2023-01-10 06:06:19', NULL),
(4, 'COD GHTK', 'COD', 1, '2023-01-10 06:06:19', NULL),
(5, 'Tặng khách', 'TANG', 1, '2023-01-10 06:06:44', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_product`
--

CREATE TABLE `tbl_product` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) CHARACTER SET utf8 NOT NULL,
  `detail` varchar(255) CHARACTER SET utf8 NOT NULL,
  `id_classify` bigint(20) NOT NULL,
  `id_unit` bigint(20) NOT NULL,
  `num_unit` int(11) NOT NULL,
  `price` bigint(20) NOT NULL,
  `quantity` int(20) DEFAULT 0,
  `note` longtext DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `id_user` bigint(20) NOT NULL,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_product`
--

INSERT INTO `tbl_product` (`id`, `name`, `detail`, `id_classify`, `id_unit`, `num_unit`, `price`, `quantity`, `note`, `status`, `id_user`, `created_ad`) VALUES
(2, 'Bánh Chocopie Orion', 'Bánh Chocopie Orion vị truyền thống', 1, 5, 1, 130000, 0, 'xx', 1, 2, '2023-01-10 17:45:02'),
(3, 'Bánh Chocopie Dark', 'Bánh Chocopie vị cacao đậm đà', 1, 5, 1, 90000, 0, '', 1, 2, '2023-01-10 17:45:02'),
(4, 'Bánh Custas kem trứng', 'Bánh bông lan Custas nhân kem trứng', 1, 1, 10, 110000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(5, 'Bánh Custas kem phô mai', 'Bánh bông lan Custas nhân phô mai dâu', 1, 1, 1, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(6, 'Bánh Goute hạt mè', 'Bánh lát mỏng Goute hạt mè giòn rụm', 1, 1, 10, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(7, 'Bánh Goute hạt mè lẻ', 'Bánh lát mỏng Goute hạt mè (bán lẻ)', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(8, 'Bánh Goute cà phê', 'Bánh lát mỏng Goute vị cà phê', 1, 1, 10, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(9, 'Bánh Goute cà phê lẻ', 'Bánh lát mỏng Goute vị cà phê (bán lẻ)', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(10, 'Bánh Oreo Vani', 'Bánh quy kẹp kem Oreo vị Vani', 1, 1, 12, 160000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(11, 'Bánh Oreo Socola', 'Bánh quy kẹp kem Oreo vị Socola', 1, 1, 12, 90000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(12, 'Bánh Oreo Dâu', 'Bánh quy kẹp kem Oreo vị Dâu tây', 1, 1, 12, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(13, 'Bánh Cosy Marie H3', 'Bánh quy Cosy Marie ngọt dịu hộp 3', 1, 1, 3, 70000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(14, 'Bánh Cosy Marie H12', 'Bánh quy Cosy Marie ngọt dịu hộp 12', 1, 1, 12, 230000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(15, 'Bánh Cosy quy bơ H3', 'Bánh quy bơ Cosy truyền thống hộp 3', 1, 1, 3, 70000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(16, 'Bánh Cosy quy bơ H12', 'Bánh quy bơ Cosy truyền thống hộp 12', 1, 1, 12, 230000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(17, 'Bánh Cosy socola H3', 'Bánh quy Cosy rắc hạt socola hộp 3', 1, 1, 3, 75000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(18, 'Bánh Cosy dừa H3', 'Bánh quy Cosy nhân mứt dừa hộp 3', 1, 1, 3, 60000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(19, 'Bánh AFC rau cải', 'Bánh quy mặn AFC vị rau cải', 1, 1, 3, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(20, 'Bánh AFC lúa mì', 'Bánh quy mặn AFC vị lúa mì', 1, 1, 10, 120000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(21, 'Bánh AFC bò bít tết', 'Bánh quy mặn AFC vị bò bít tết', 1, 1, 12, 120000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(22, 'Bánh xốp Nabati phô mai H3', 'Bánh xốp Nabati nhân phô mai hộp 3', 1, 1, 3, 55000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(23, 'Bánh xốp Nabati phô mai H10', 'Bánh xốp Nabati nhân phô mai hộp 10', 1, 1, 10, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(24, 'Bánh xốp Nabati socola', 'Bánh xốp Nabati nhân socola', 1, 1, 1, 15000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(25, 'Bánh xốp Calcheese', 'Bánh xốp Calcheese siêu phô mai', 1, 1, 2, 50000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(26, 'Bánh Tipo bánh mì sấy', 'Bánh Tipo bánh mì sấy vị tỏi', 1, 1, 1, 30000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(27, 'Bánh Tipo trứng nướng', 'Bánh Tipo trứng nướng giòn', 1, 1, 6, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(28, 'Bánh Danisa nhỏ', 'Bánh quy bơ Danisa hộp nhỏ', 1, 1, 12, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(29, 'Bánh Danisa lẻ', 'Bánh quy bơ Danisa (bán lẻ)', 1, 5, 1, 5000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(30, 'Bánh LU Pháp', 'Bánh quy LU vị bơ Pháp', 1, 1, 12, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(31, 'Bánh Ritz kẹp phô mai', 'Bánh quy Ritz nhân phô mai', 1, 5, 1, 10000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(32, 'Bánh Ritz kẹp phô mai lẻ', 'Bánh quy Ritz lẻ', 1, 5, 1, 20000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(33, 'Bánh Magic nhân kem', 'Bánh mặn kẹp kem Magic', 1, 1, 1, 90000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(34, 'Bánh Solite cuộn', 'Bánh bông lan cuộn Solite', 1, 1, 1, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(35, 'Bánh Solite tầng', 'Bánh bông lan tầng Solite', 1, 1, 1, 80000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(36, 'Bánh Hura deli dâu', 'Bánh bông lan Hura nhân dâu', 1, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(37, 'Bánh Hura deli cam', 'Bánh bông lan Hura nhân cam', 1, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(38, 'Bánh Hura deli cốm', 'Bánh bông lan Hura nhân cốm', 1, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(39, 'Bánh Karo trứng tươi', 'Bánh sợi gà trứng tươi Karo', 1, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(40, 'Bánh Hura deli cốm lẻ', 'Bánh bông lan Hura cốm lẻ', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(41, 'Bánh Hura deli dâu lẻ', 'Bánh bông lan Hura dâu lẻ', 1, 7, 1, 50000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(42, 'Bánh Hura deli cam lẻ', 'Bánh bông lan Hura cam lẻ', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(43, 'Bánh Karo lốc 6', 'Bánh sợi gà trứng tươi Karo lốc 6', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(44, 'Bánh Karo lốc 10', 'Bánh sợi gà trứng tươi Karo lốc 10', 1, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(45, 'Bánh gạo One One ngọt', 'Bánh gạo One One vị ngọt hộp 10', 1, 1, 1, 170000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(46, 'Bánh gạo One One lẻ', 'Bánh gạo One One bán lẻ', 1, 5, 1, 20000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(47, 'Bánh gạo Ichi tẩm mật ong', 'Bánh gạo Ichi mật ong gói nhỏ', 1, 5, 1, 20000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(48, 'Bánh gạo Richy bơ tỏi', 'Bánh gạo Richy bơ tỏi hộp 10', 1, 1, 1, 80000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(49, 'Bánh gạo nướng vị tảo biển', 'Bánh gạo nướng rong biển', 1, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(50, 'Bánh gạo rong biển lẻ', 'Bánh gạo nướng rong biển bán lẻ', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(51, 'Bánh gạo phô mai lẻ', 'Bánh gạo nướng phô mai bán lẻ', 1, 5, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(52, 'Bánh chocopie dưa hấu', 'Bánh chocopie vị dưa hấu', 1, 1, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(53, 'Bánh chocopie matcha', 'Bánh chocopie nhân matcha trà xanh', 1, 1, 10, 130000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(54, 'Kẹo dẻo Haribo Goldbears', 'Kẹo dẻo gấu Haribo Goldbears', 2, 2, 1, 65000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(55, 'Kẹo dẻo Haribo Happy Cola', 'Kẹo dẻo Haribo vị Cola', 2, 2, 1, 330000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(56, 'Kẹo dẻo Chupa Chups dâu', 'Kẹo dẻo hương dâu ống dài', 2, 2, 1, 230000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(57, 'Kẹo dẻo Chupa Chups cầu vồng', 'Kẹo dẻo thanh cầu vồng', 2, 2, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(58, 'Kẹo dẻo Trolli sâu', 'Kẹo dẻo hình con sâu Trolli', 2, 2, 1, 170000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(59, 'Kẹo dẻo Trolli burger', 'Kẹo dẻo hình bánh burger', 2, 2, 1, 210000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(60, 'Kẹo dẻo Sugus dâu', 'Kẹo dẻo Sugus vị dâu', 2, 2, 1, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(61, 'Kẹo dẻo Sugus chanh', 'Kẹo dẻo Sugus vị chanh', 2, 2, 1, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(62, 'Kẹo dẻo Sugus cam', 'Kẹo dẻo Sugus vị cam', 2, 2, 1, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(63, 'Kẹo dẻo Sugus táo', 'Kẹo dẻo Sugus vị táo xanh', 2, 2, 1, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(64, 'Kẹo dẻo LOTTE trái cây', 'Kẹo dẻo trái cây hỗn hợp LOTTE', 2, 2, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(65, 'Kẹo nhai Mentos trái cây', 'Kẹo nhai Mentos thỏi nhỏ', 2, 6, 1, 25000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(66, 'Kẹo nhai Mentos bạc hà', 'Kẹo nhai Mentos vị bạc hà the mát', 2, 2, 1, 230000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(67, 'Kẹo cứng Alpenliebe dâu', 'Kẹo cứng Alpenliebe dâu kem', 2, 2, 1, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(68, 'Kẹo cứng Alpenliebe sữa', 'Kẹo cứng Alpenliebe sữa caramen', 2, 2, 1, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(69, 'Kẹo cứng Alpenliebe cà phê', 'Kẹo cứng Alpenliebe vị cà phê', 2, 2, 1, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(70, 'Kẹo Oishi ổi', 'Kẹo cứng Oishi vị ổi', 2, 2, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(71, 'Kẹo Oishi bạc hà', 'Kẹo cứng Oishi vị bạc hà', 2, 2, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(72, 'Kẹo Oishi chanh', 'Kẹo cứng Oishi vị chanh đá', 2, 2, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(73, 'Sô cô la KitKat Trà Xanh', 'Sô cô la KitKat phủ trà xanh Nhật', 3, 2, 1, 600000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(74, 'Sô cô la KitKat truyền thống', 'Sô cô la KitKat lúa mạch', 3, 3, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(75, 'Sô cô la KitKat lẻ', 'Sô cô la KitKat thanh lẻ', 3, 4, 1, 50000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(76, 'Sô cô la Snickers', 'Sô cô la Snickers đậu phộng dẻo', 3, 3, 1, 300000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(77, 'Sô cô la Snickers lẻ', 'Sô cô la Snickers thanh lẻ', 3, 4, 1, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(78, 'Sô cô la M&M đậu phộng', 'Sô cô la M&M nhân đậu phộng gói vàng', 3, 3, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(79, 'Sô cô la M&M đậu phộng lẻ', 'Sô cô la M&M viên lẻ', 3, 4, 1, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(80, 'Sô cô la M&M truyền thống', 'Sô cô la M&M vị truyền thống gói nâu', 3, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(81, 'Sô cô la Ferrero Rocher', 'Sô cô la bọc hạt dẻ Ferrero Rocher', 3, 3, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(82, 'Sô cô la Ferrero lẻ', 'Sô cô la Ferrero Rocher viên lẻ', 3, 4, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(83, 'Sô cô la Kinder Bueno', 'Sô cô la sữa Kinder Bueno', 3, 3, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(84, 'Sô cô la Kinder Bueno lẻ', 'Sô cô la sữa Kinder Bueno thanh lẻ', 3, 4, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(85, 'Thạch rau câu Long Hải dâu', 'Thạch rau câu vị dâu tây Long Hải', 4, 2, 1, 500000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(86, 'Thạch rau câu Long Hải dưa', 'Thạch rau câu vị dưa lưới', 4, 2, 1, 600000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(87, 'Thạch rau câu Long Hải cam', 'Thạch rau câu vị cam tươi', 4, 2, 1, 500000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(88, 'Thạch Zai Zai khoai môn', 'Thạch dẻo Zai Zai vị khoai môn', 4, 2, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(89, 'Thạch Zai Zai xoài', 'Thạch dẻo Zai Zai vị xoài', 4, 2, 1, 110000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(90, 'Thạch Zai Zai táo', 'Thạch dẻo Zai Zai vị táo', 4, 6, 1, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(91, 'Thạch Zai Zai đào', 'Thạch dẻo Zai Zai vị đào', 4, 2, 1, 270000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(92, 'Thạch Zai Zai việt quất', 'Thạch dẻo Zai Zai vị việt quất', 4, 2, 1, 220000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(93, 'Thạch dừa xiêm', 'Thạch dừa xiêm tráng miệng', 4, 2, 1, 90000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(94, 'Thạch dừa trân châu', 'Thạch dừa kèm trân châu đen', 4, 2, 1, 240000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(95, 'Pudding trứng', 'Pudding vị trứng sữa', 4, 1, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(96, 'Kẹo mút Chupa Chups sữa dâu', 'Kẹo mút vị sữa dâu', 8, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(97, 'Kẹo mút Chupa Chups cola', 'Kẹo mút vị cola', 8, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(98, 'Kẹo mút Chupa Chups cam', 'Kẹo mút vị cam', 8, 5, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(99, 'Kẹo mút Chupa Chups nho', 'Kẹo mút vị nho', 8, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(100, 'Kẹo mút nhân kẹo cao su', 'Kẹo mút có nhân bubble gum', 8, 5, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(101, 'Kẹo mút trái cây mix', 'Kẹo mút hỗn hợp trái cây', 8, 5, 1, 450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(102, 'Kẹo mút socola sữa', 'Kẹo mút vị socola sữa', 8, 5, 1, 450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(103, 'Kẹo mút khổng lồ', 'Kẹo mút size khổng lồ', 8, 5, 1, 660000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(104, 'Kẹo mút mini', 'Kẹo mút size mini', 8, 5, 1, 450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(105, 'Kẹo mút cầu vồng cuộn', 'Kẹo mút cầu vồng lốc xoáy', 8, 5, 1, 600000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(106, 'Kẹo mút phát sáng', 'Kẹo mút dạ quang phát sáng', 8, 5, 1, 500000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(107, 'Kẹo mút hình thú', 'Kẹo mút tạo hình động vật dễ thương', 8, 5, 1, 400000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(108, 'Kẹo mút hương vani', 'Kẹo mút hương vani ngọt ngào', 8, 5, 1, 600000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(109, 'Kẹo mút chua ngọt', 'Kẹo mút phủ bột chua', 8, 5, 1, 440000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(110, 'Kẹo que marshmallow', 'Kẹo que dẻo xốp marshmallow', 8, 5, 1, 300000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(111, 'Bánh Mochi đậu đỏ', 'Bánh Mochi Nhật Bản nhân đậu đỏ', 7, 5, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(112, 'Bánh Mochi trà xanh', 'Bánh Mochi Nhật Bản nhân matcha', 7, 5, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(113, 'Bánh Mochi mè đen', 'Bánh Mochi Nhật Bản nhân mè đen', 7, 5, 1, 650000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(114, 'Bánh Mochi kem lạnh dâu', 'Bánh Mochi nhân kem lạnh vị dâu', 7, 5, 1, 850000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(115, 'Bánh Mochi kem lạnh socola', 'Bánh Mochi nhân kem lạnh socola', 7, 5, 1, 750000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(116, 'Bánh Mochi sầu riêng', 'Bánh Mochi Nhật Bản nhân sầu riêng', 7, 5, 1, 850000, 0, '', 0, 3, '2023-01-10 17:45:02'),
(117, 'Bánh Mochi chuối', 'Bánh Mochi tạo hình trái chuối', 7, 5, 1, 900000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(118, 'Bánh Mochi nhân dừa', 'Bánh Mochi phủ dừa nạo', 7, 5, 1, 600000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(119, 'Bánh Mochi khoai môn', 'Bánh Mochi nhân khoai môn', 7, 5, 1, 500000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(120, 'Bánh Mochi việt quất', 'Bánh Mochi nhân mứt việt quất', 7, 5, 1, 450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(121, 'Bánh Mochi dẻo truyền thống', 'Bánh Mochi vỏ mỏng truyền thống', 7, 5, 1, 700000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(122, 'Bánh Mochi hộp quà biếu', 'Hộp Mochi cao cấp biếu Tết', 11, 5, 1, 1450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(123, 'Bánh Mochi hạt sen', 'Bánh Mochi nhân hạt sen bùi béo', 7, 5, 1, 650000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(124, 'Bánh Mochi xoài', 'Bánh Mochi nhân mứt xoài', 7, 5, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(125, 'Bánh Mochi nước', 'Bánh Mochi giọt nước thanh mát', 7, 5, 1, 1450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(126, 'Bánh Mochi nướng', 'Bánh Mochi nướng thơm lừng', 7, 5, 1, 1600000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(127, 'Bánh Mochi tam sắc', 'Bánh Mochi 3 màu truyền thống', 7, 5, 1, 660000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(128, 'Bánh Mochi trà ô long', 'Bánh Mochi nhân trà ô long', 7, 5, 1, 1860000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(129, 'Bánh Mochi phô mai', 'Bánh Mochi nhân phô mai chảy', 7, 5, 1, 980000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(130, 'Bánh Mochi size đại', 'Bánh Mochi khổng lồ', 7, 5, 1, 990000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(131, 'Bánh Mochi hoa anh đào', 'Bánh Mochi vị hoa anh đào hồng', 7, 5, 1, 650000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(132, 'Bánh Mochi chanh leo', 'Bánh Mochi vị chanh leo chua ngọt', 7, 5, 1, 850000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(133, 'Bánh Macaron dâu', 'Bánh Macaron Pháp nhân dâu', 6, 5, 1, 400000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(134, 'Bánh Macaron socola', 'Bánh Macaron nhân socola đắng', 6, 5, 1, 800000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(135, 'Bánh Macaron vani', 'Bánh Macaron nhân kem vani', 6, 5, 1, 550000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(136, 'Hộp Macaron cao cấp', 'Hộp quà Bánh Macaron 12 cái', 6, 5, 1, 1850000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(137, 'Bánh Macaron caramel', 'Bánh Macaron nhân caramel muối', 6, 5, 1, 1000000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(138, 'Bánh Macaron trà xanh', 'Bánh Macaron nhân matcha', 6, 5, 1, 900000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(139, 'Bánh Macaron việt quất', 'Bánh Macaron nhân mứt việt quất', 6, 5, 1, 950000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(140, 'Bánh Macaron hình tim', 'Bánh Macaron tạo hình trái tim', 6, 5, 1, 700000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(141, 'Bánh Macaron chanh', 'Bánh Macaron nhân kem chanh', 6, 5, 1, 980000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(142, 'Bánh Macaron mini', 'Bánh Macaron size nhỏ', 6, 5, 1, 240000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(143, 'Bánh Macaron xoài', 'Bánh Macaron nhân xoài chua ngọt', 6, 5, 1, 800000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(144, 'Bánh Macaron dừa', 'Bánh Macaron phủ dừa nạo', 6, 1, 1, 1400000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(145, 'Bánh Macaron hộp thiếc', 'Bánh Macaron bảo quản hộp thiếc sang trọng', 6, 5, 1, 1550000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(146, 'Bánh Macaron mix 6 vị', 'Hộp Macaron 6 vị hỗn hợp', 6, 5, 1, 1950000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(147, 'Kẹo dẻo cuộn tròn', 'Kẹo dẻo trái cây cuộn xoắn', 9, 5, 1, 800000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(148, 'Kẹo dẻo 2 lớp', 'Kẹo dẻo 2 lớp trái cây và marshmallow', 9, 5, 1, 1450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(149, 'Kẹo dẻo thanh dài', 'Kẹo dẻo thanh dài dai dai', 9, 5, 1, 880000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(150, 'Kẹo dẻo hình gấu', 'Kẹo dẻo gấu mini', 9, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(151, 'Bánh quy bơ hạt dưa', 'Bánh quy bơ rắc hạt dưa', 5, 5, 1, 120000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(152, 'Bánh quy bơ cao cấp', 'Bánh quy bơ hoàng gia cao cấp', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(153, 'Bánh quy bơ mứt dâu', 'Bánh quy bơ có mứt dâu ở giữa', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(154, 'Bánh quy bơ sô cô la', 'Bánh quy bơ nhân sô cô la', 5, 5, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(155, 'Bánh quy bơ hộp lớn', 'Bánh quy bơ hộp thiếc size lớn', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(156, 'Bánh quy bơ hạt hạnh nhân', 'Bánh quy bơ phủ hạt hạnh nhân', 5, 5, 1, 380000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(157, 'Bánh quy bơ trà xanh', 'Bánh quy bơ vị matcha', 5, 5, 1, 300000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(158, 'Bánh quy bơ mặn', 'Bánh quy bơ vị mặn nhẹ', 5, 5, 1, 200000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(159, 'Bánh quy bơ phô mai', 'Bánh quy bơ nướng phô mai', 5, 5, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(160, 'Bánh quy bơ xoắn', 'Bánh quy bơ tạo hình xoắn ốc', 5, 5, 1, 50000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(161, 'Bánh quy bơ ngón tay', 'Bánh quy bơ hình ngón tay thon', 5, 5, 1, 45000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(162, 'Bánh quy sữa Hokkaido', 'Bánh quy sữa tươi Hokkaido', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(163, 'Bánh quy yến mạch', 'Bánh quy yến mạch ăn kiêng', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(164, 'Bánh quy ngũ cốc', 'Bánh quy trộn hạt ngũ cốc', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(165, 'Bánh quy lúa mạch đen', 'Bánh quy lúa mạch đen tốt sức khỏe', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(166, 'Set 6 hộp bánh quy', 'Bộ quà tặng 6 hộp bánh quy các loại', 5, 1, 6, 220000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(167, 'Bánh quy bơ đậu phộng', 'Bánh quy kẹp bơ đậu phộng béo ngậy', 5, 5, 1, 300000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(168, 'Kẹo mút trái cây hũ', 'Kẹo mút trái cây đóng hũ thủy tinh', 10, 2, 1, 400000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(169, 'Kẹo sô cô la viên', 'Kẹo sô cô la viên bọc đường vỉ 4', 10, 3, 4, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(170, 'Kẹo sô cô la viên lẻ', 'Kẹo sô cô la viên bọc đường', 10, 4, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(171, 'Kẹo chỉ dâu tây', 'Kẹo chỉ bông đường vị dâu', 10, 2, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(172, 'Kẹo dẻo mochi nho', 'Kẹo dẻo mochi nhân nho tím', 10, 2, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(173, 'Kẹo sâm Hàn Quốc', 'Kẹo hồng sâm Hàn Quốc', 3, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(174, 'Kẹo ngậm bạc hà Thái', 'Kẹo ngậm the mát thảo mộc Thái Lan', 12, 1, 1, 195000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(175, 'Kẹo cao su Doublemint', 'Kẹo cao su hương bạc hà', 12, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(176, 'Giỏ quà bánh kẹo Tết', 'Giỏ quà bánh kẹo tổng hợp biếu Tết', 11, 5, 1, 800000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(177, 'Bánh bông lan sô cô la lỏng', 'Bánh bông lan nhân sô cô la tan chảy', 12, 2, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(178, 'Bánh quy trà xanh kẹp kem', 'Bánh quy matcha kẹp kem', 12, 2, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(179, 'Combo bánh xốp kẹo dẻo', 'Gói combo bánh xốp và kẹo dẻo', 12, 6, 2, 70000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(180, 'Hộp bánh Trung Thu', 'Hộp bánh Trung Thu thập cẩm và đậu xanh', 11, 5, 1, 750000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(181, 'Combo bánh Mochi trứng', 'Hộp combo Mochi và bánh trứng', 8, 5, 1, 620000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(182, 'Bánh vòng kẹo đường 3 chiếc', 'Bánh vòng Donut phủ kẹo 3 cái', 5, 5, 1, 120000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(183, 'Bánh quy hình vòng', 'Bánh quy tạo hình vòng tròn xỏ dây', 5, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(184, 'Bánh Macaron khổng lồ', 'Bánh Macaron size đại hộp cao cấp', 6, 5, 1, 2050000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(185, 'Bánh xốp phô mai Boss', 'Bánh xốp nhân phô mai thượng hạng', 1, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(186, 'Kẹo dẻo việt quất Blue', 'Kẹo dẻo mềm vị việt quất chua ngọt', 10, 2, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(187, 'Kẹo dẻo ngọc bích Jade', 'Kẹo dẻo hương táo xanh', 10, 2, 1, 400000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(188, 'Thạch trái cây dừa', 'Thạch trái cây mát lạnh vị cốt dừa', 2, 2, 1, 240000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(189, 'Bánh bao đào tiên', 'Bánh bao ngọt hình trái đào tiên', 6, 5, 1, 820000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(190, 'Bánh quy bi tròn', 'Bánh quy viên tròn bọc đường', 8, 5, 1, 630000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(191, 'Bánh mì gậy giòn', 'Bánh mì gậy nướng giòn rụm', 8, 5, 1, 780000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(192, 'Bánh sừng trâu nướng', 'Bánh sừng trâu croissant mới nướng', 8, 5, 1, 800000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(193, 'Hộp bánh quế tổng hợp', 'Hộp bánh quế nhiều vị 7 loại', 8, 5, 1, 1370000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(194, 'Bánh cuộn mứt dứa', 'Bánh xốp cuộn mứt dứa ngọt dịu', 7, 5, 1, 1480000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(195, 'Kẹo xốp ngón tay', 'Kẹo xốp marshmallow hình nón', 8, 5, 1, 700000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(196, 'Kẹo dẻo thạch trái cây', 'Kẹo dẻo thạch mềm dẻo, dai dai', 7, 5, 1, 260000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(197, 'Kẹo dẻo lưỡi bò', 'Kẹo dẻo chua hình dải ruy băng', 7, 5, 1, 1350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(198, 'Bánh quy hộp thiếc Dibe', 'Bánh quy bơ hộp thiếc nắp vàng', 7, 5, 1, 1550000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(199, 'Kẹo dẻo hoa anh đào', 'Kẹo dẻo thơm mùi hoa anh đào', 2, 2, 1, 220000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(200, 'Bánh quy tai thỏ', 'Bánh quy bơ tạo hình tai thỏ dễ thương', 8, 5, 1, 850000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(201, 'Bánh trứng nướng 4 cái', 'Bánh tart trứng nướng hộp 4', 8, 5, 1, 1250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(202, 'Thạch sữa chua 200ml', 'Thạch sữa chua đóng chai 200ml', 2, 2, 1, 130000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(203, 'Bánh kem dâu hồng', 'Bánh kem tươi phủ mứt dâu hồng', 6, 5, 1, 1350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(204, 'Bánh gato phô mai nướng', 'Bánh gato phô mai tan chảy', 7, 5, 1, 1150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(205, 'Bánh quy than tre', 'Bánh quy tinh than tre đen tuyền', 4, 2, 1, 450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(206, 'Bánh nhung đỏ Red Velvet', 'Bánh Red Velvet cốt xốp mịn', 4, 2, 1, 250000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(207, 'Bánh xốp Boss H3', 'Bánh xốp hộp 3 cái giòn tan', 1, 1, 1, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(208, 'Kẹo dẻo trong suốt', 'Kẹo dẻo pha lê trong suốt mọng nước', 7, 5, 1, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(209, 'Hộp kẹo 10 vị', 'Hộp kẹo trái cây 10 hương vị', 8, 5, 1, 870000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(210, 'Kẹo dẻo hình tròn', 'Kẹo dẻo marshmallow vòng tròn', 5, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(211, 'Bánh đồng tiền vàng', 'Bánh quy nhỏ hình đồng tiền', 1, 1, 1, 50000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(212, 'Bánh chocopie socola đen', 'Bánh chocopie phủ socola đen', 1, 1, 1, 70000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(213, 'Bánh chocopie nhân dâu', 'Bánh chocopie phủ dâu tằm', 1, 1, 1, 70000, 0, '', 1, 3, '2023-01-10 17:45:02'),
(214, 'Bánh ngũ cốc 6in1', 'Bánh dinh dưỡng ngũ cốc hạt 6in1', 1, 1, 10, 120000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(215, 'Kẹo thổi bóng', 'Kẹo cao su thổi bóng trái cây', 11, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(216, 'Thạch tảo biển', 'Thạch rau câu tảo biển giòn sần sật', 2, 2, 1, 80000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(217, 'Kẹo sữa dừa mềm', 'Kẹo sữa dừa dẻo mềm béo ngậy', 2, 2, 1, 260000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(218, 'Kẹo mút dâu sữa hồng', 'Kẹo mút dâu tây sữa xoắn', 7, 5, 1, 500000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(219, 'Bánh quy cam cao cấp', 'Bánh quy kẹp mứt cam thượng hạng', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(220, 'Bánh quy nhân hạt', 'Bánh quy nướng giòn nhân hạt', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(221, 'Bánh quy vảy hạnh nhân', 'Bánh quy phủ vảy hạnh nhân nướng', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(222, 'Bánh quy hạt điều', 'Bánh quy nướng hạt điều béo ngậy', 5, 5, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(223, 'Bánh quy mặn 100k', 'Hộp bánh quy mặn tổng hợp 100k', 5, 5, 1, 100000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(224, 'Hộp bánh xốp nhỏ', 'Hộp bánh xốp nhân kem vani nhỏ', 5, 5, 1, 120000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(225, 'Kẹo cà phê sâm', 'Kẹo ngậm tinh chất sâm cà phê', 3, 2, 10, 350000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(226, 'Bánh đào nướng', 'Bánh nướng hình trái đào có hoa', 6, 5, 1, 1150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(227, 'Bánh su kem dài', 'Bánh su kem dáng dài phủ socola', 9, 5, 1, 1450000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(228, 'Bánh su kem lớn', 'Bánh su kem vỏ giòn khổng lồ', 7, 5, 1, 1550000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(229, 'Bánh lava trứng muối', 'Bánh lava nhân trứng muối chảy', 7, 5, 1, 1560000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(230, 'Bánh tiramisu Ý', 'Bánh tiramisu cacao chuẩn vị Ý', 6, 5, 1, 1650000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(231, 'Bánh cupcake kem sữa', 'Bánh cupcake trang trí kem sữa', 6, 5, 1, 1400000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(232, 'Bánh que phủ socola', 'Bánh que giòn Pocky phủ socola', 9, 5, 1, 660000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(233, 'Kẹo ngậm bạc hà lạnh', 'Kẹo ngậm the mát lạnh họng', 2, 2, 1, 90000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(234, 'Kẹo ngậm gừng nóng', 'Kẹo ngậm gừng ấm cổ họng', 2, 2, 1, 90000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(235, 'Bánh quy INNO H3', 'Bánh quy bơ INNO hộp 3 gói', 1, 1, 3, 30000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(236, 'Kẹo bông gòn', 'Kẹo bông gòn xốp mềm ngọt lịm', 12, 2, 1, 150000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(237, 'Bánh bi socola vàng', 'Bánh xốp viên phủ socola bọc giấy vàng', 1, 1, 1, 50000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(238, 'Kẹo cà phê đen mạnh', 'Kẹo cà phê đen giúp tỉnh táo', 4, 2, 1, 390000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(239, 'Kẹo socola nhân rượu', 'Kẹo socola nhân rượu vang cao cấp', 4, 2, 1, 270000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(240, 'Bánh que matcha', 'Bánh que giòn phủ trà xanh', 9, 5, 1, 720000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(241, 'Bánh tart trái cây', 'Bánh tart trứng nhân hoa quả', 7, 5, 1, 630000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(242, 'Bánh yến mạch 5in1 H3', 'Bánh dinh dưỡng yến mạch hộp 3 gói', 1, 1, 3, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(243, 'Bánh ngũ cốc 5in1 H3', 'Bánh dinh dưỡng ngũ cốc hạt hộp 3 gói', 1, 1, 3, 40000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(244, 'Bánh yến mạch 5in1 H12', 'Bánh dinh dưỡng yến mạch hộp 12 gói', 1, 1, 12, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(245, 'Bánh ngũ cốc 5in1 H12', 'Bánh dinh dưỡng ngũ cốc hạt hộp 12 gói', 1, 1, 12, 140000, 0, NULL, 1, 2, '2023-01-10 17:45:02'),
(246, 'Bánh mì nướng lạt', 'Bánh mì nướng lạt sấy giòn xuất xứ Mã Lai', 1, 1, 12, 140000, 0, '', 1, 2, '2023-02-19 07:42:47'),
(247, 'Kẹo sữa tăng lực', 'Kẹo sữa béo bổ sung năng lượng', 10, 2, 1, 400000, 0, '', 1, 3, '2023-02-24 13:41:34'),
(248, 'Kẹo trái cây vitamin', 'Kẹo dẻo bổ sung vitamin trái cây', 10, 1, 1, 300000, 0, '', 1, 3, '2023-02-24 13:44:24'),
(249, 'Kẹo mút khổng lồ trong suốt', 'Kẹo mút pha lê trong suốt đựng hộp', 7, 1, 1, 350000, 0, '', 1, 3, '2023-02-24 13:46:52'),
(250, 'Thêm sản phẩm kẹo', 'kẹo xốp', 4, 4, 5, 670000, 0, 'xxx', 1, 2, '2023-05-30 04:40:44');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sale`
--

CREATE TABLE `tbl_sale` (
  `id` bigint(20) NOT NULL,
  `id_product` bigint(20) NOT NULL,
  `classify` tinyint(4) NOT NULL,
  `price_sale` bigint(20) DEFAULT NULL,
  `id_product_sale` bigint(20) DEFAULT NULL,
  `quantity` int(20) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `date_start` datetime NOT NULL,
  `date_end` datetime NOT NULL,
  `note` text DEFAULT NULL,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_sale`
--

INSERT INTO `tbl_sale` (`id`, `id_product`, `classify`, `price_sale`, `id_product_sale`, `quantity`, `image`, `date_start`, `date_end`, `note`, `created_ad`) VALUES
(8, 4, 1, 30000, 0, 0, './image/Giam-gia-30--sale-off-30--icon-30.png', '2023-05-30 00:00:00', '2023-06-01 00:00:00', 'Giảm giá tri ân khách hàng', '2023-05-30 04:09:50'),
(9, 6, 2, 0, 5, 5, './image/pngtree-amazing-sale-25-off-png-image-1059854.jpg', '2023-05-30 00:00:00', '2023-06-01 00:00:00', 'giảm giá sốc', '2023-05-30 04:10:35'),
(10, 7, 2, 0, 5, 8, './image/lovepik-hand-painted-e-commerce-discount-promotion-png-image-401558297-wh860.png', '2023-05-31 00:00:00', '2023-06-09 00:00:00', 'Mua hai tặng 1', '2023-05-30 04:13:40'),
(11, 5, 2, 0, 4, 8, './image/lovepik-hand-painted-e-commerce-discount-promotion-png-image-401558297-wh860.png', '2023-05-30 00:00:00', '2023-06-09 00:00:00', 'Mua 2 tặng 1', '2023-05-30 04:14:21'),
(12, 7, 2, 0, 4, 5, './image/pngtree-amazing-sale-25-off-png-image-1059854.jpg', '2023-05-31 00:00:00', '2023-06-08 00:00:00', 'xxx', '2023-05-30 04:42:47'),
(13, 5, 2, 0, 3, 1, './image/pngtree-amazing-sale-25-off-png-image-1059854.jpg', '2023-05-30 00:00:00', '2023-06-08 00:00:00', 'xx', '2023-05-30 04:43:11');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sell_manage`
--

CREATE TABLE `tbl_sell_manage` (
  `id` bigint(20) NOT NULL,
  `id_product` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `sale` bigint(20) DEFAULT NULL,
  `plus` bigint(20) DEFAULT NULL,
  `total` bigint(20) NOT NULL,
  `note` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `id_user` bigint(20) NOT NULL,
  `id_user_sell` bigint(20) NOT NULL,
  `id_brand` bigint(20) NOT NULL,
  `id_payment_status` bigint(20) NOT NULL,
  `id_from_where` bigint(20) NOT NULL,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_ad` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_sell_manage`
--

INSERT INTO `tbl_sell_manage` (`id`, `id_product`, `quantity`, `sale`, `plus`, `total`, `note`, `date`, `id_user`, `id_user_sell`, `id_brand`, `id_payment_status`, `id_from_where`, `created_ad`, `update_ad`) VALUES
(25, 76, 1, 0, 0, 300000, '', '2023-02-22', 6, 6, 2, 2, 5, '2023-02-25 01:58:04', NULL),
(26, 186, 1, 0, 0, 350000, '', '2023-02-22', 6, 6, 2, 1, 1, '2023-02-25 01:58:43', NULL),
(27, 98, 1, 0, 0, 350000, '', '2023-02-23', 6, 6, 2, 1, 2, '2023-02-25 02:05:23', NULL),
(28, 160, 1, 0, 0, 50000, '', '2023-02-23', 6, 6, 2, 1, 1, '2023-02-25 02:18:52', NULL),
(29, 59, 1, 0, 0, 210000, '', '2023-02-23', 6, 6, 2, 1, 1, '2023-02-25 02:19:34', NULL),
(30, 123, 1, 0, 0, 650000, '', '2023-02-23', 6, 6, 2, 2, 2, '2023-02-25 02:21:34', NULL),
(31, 233, 1, 0, 0, 90000, '', '2023-02-23', 6, 6, 2, 2, 2, '2023-02-25 02:22:07', NULL),
(33, 8, 1, 0, 0, 200000, '', '2023-02-24', 6, 6, 2, 1, 1, '2023-02-25 02:23:47', NULL),
(34, 76, 1, 0, 0, 300000, '', '2023-02-24', 6, 6, 2, 1, 1, '2023-02-25 02:24:07', NULL),
(35, 227, 1, 0, 0, 1450000, '', '2023-02-25', 6, 6, 2, 1, 2, '2023-02-25 05:48:22', NULL),
(36, 205, 1, 0, 0, 450000, '', '2023-02-22', 4, 4, 2, 2, 2, '2023-02-25 11:20:24', NULL),
(37, 185, 1, 0, 0, 100000, '', '2023-02-22', 4, 4, 2, 2, 1, '2023-02-25 11:20:53', NULL),
(38, 151, 1, 0, 0, 120000, '', '2023-02-23', 4, 4, 2, 1, 1, '2023-02-25 11:22:22', NULL),
(39, 39, 1, 0, 0, 200000, '', '2023-02-22', 4, 4, 2, 2, 1, '2023-02-25 11:23:00', NULL),
(40, 247, 1, 0, 0, 400000, '', '2023-02-24', 4, 4, 2, 2, 2, '2023-02-25 11:23:39', NULL),
(41, 159, 1, 0, 0, 250000, '', '2023-02-24', 4, 4, 2, 2, 2, '2023-02-25 11:24:08', NULL),
(42, 7, 4, 0, 0, 100000, '', '2023-02-24', 4, 4, 2, 2, 2, '2023-02-25 11:24:30', NULL),
(43, 239, 1, 0, 0, 270000, '', '2023-02-24', 4, 4, 2, 2, 2, '2023-02-25 11:24:59', NULL),
(44, 8, 1, 0, 0, 200000, '', '2023-02-24', 4, 4, 2, 2, 2, '2023-02-25 11:25:18', NULL),
(45, 87, 1, 0, 0, 500000, '', '2023-02-24', 4, 4, 2, 1, 2, '2023-02-25 11:25:52', NULL),
(46, 75, 1, 0, 0, 50000, '', '2023-02-24', 4, 4, 2, 1, 1, '2023-02-25 11:26:09', NULL),
(47, 160, 1, 0, 0, 50000, '', '2023-02-25', 4, 4, 2, 1, 1, '2023-02-25 13:19:07', NULL),
(48, 38, 1, 0, 0, 200000, '', '2023-02-25', 4, 4, 2, 1, 1, '2023-02-25 13:20:01', NULL),
(49, 173, 1, 0, 0, 100000, '', '2023-02-25', 4, 4, 2, 2, 1, '2023-02-25 13:20:22', NULL),
(50, 106, 1, 0, 0, 500000, '', '2023-02-25', 4, 4, 2, 2, 1, '2023-02-25 13:21:00', NULL),
(51, 207, 1, 0, 0, 40000, '', '2023-02-25', 4, 4, 2, 1, 1, '2023-02-25 13:21:45', NULL),
(52, 92, 1, 0, 0, 220000, '', '2023-02-22', 3, 3, 1, 3, 2, '2023-02-26 04:44:31', NULL),
(53, 56, 1, 0, 0, 230000, '', '2023-02-22', 3, 3, 1, 1, 2, '2023-02-26 04:45:08', NULL),
(54, 106, 1, 0, 0, 500000, '', '2023-02-22', 3, 3, 1, 1, 2, '2023-02-26 04:45:50', NULL),
(55, 19, 1, 0, 0, 40000, '', '2023-02-22', 3, 3, 1, 1, 2, '2023-02-26 04:46:18', NULL),
(56, 185, 1, 0, 0, 100000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:46:46', NULL),
(57, 4, 1, 0, 0, 110000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:47:59', NULL),
(58, 142, 1, 0, 0, 240000, '', '2023-02-22', 3, 3, 1, 1, 5, '2023-02-26 04:48:28', NULL),
(59, 29, 1, 0, 0, 5000, '', '2023-02-22', 3, 3, 1, 1, 4, '2023-02-26 04:49:35', NULL),
(60, 73, 1, 100000, 0, 500000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:50:56', NULL),
(61, 85, 1, 0, 0, 500000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:51:27', NULL),
(62, 23, 2, 0, 0, 300000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:51:57', NULL),
(63, 210, 1, 0, 0, 100000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:52:23', NULL),
(64, 40, 2, 0, 0, 50000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:53:16', NULL),
(65, 185, 1, 0, 0, 100000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:53:44', NULL),
(66, 40, 2, 0, 0, 50000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:54:10', NULL),
(67, 74, 1, 0, 0, 350000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:54:43', NULL),
(68, 92, 1, 0, 0, 220000, '', '2023-02-22', 3, 3, 1, 1, 1, '2023-02-26 04:55:09', NULL),
(69, 173, 1, 0, 0, 100000, '', '2023-02-23', 3, 3, 1, 1, 1, '2023-02-26 05:03:59', NULL),
(70, 74, 1, 0, 0, 350000, '', '2023-02-23', 3, 3, 1, 2, 3, '2023-02-26 05:04:34', NULL),
(71, 19, 1, 0, 0, 40000, '', '2023-02-23', 3, 3, 1, 1, 1, '2023-02-26 05:08:16', NULL),
(72, 111, 1, 0, 0, 250000, '', '2023-02-23', 3, 3, 1, 1, 1, '2023-02-26 05:08:49', NULL),
(73, 210, 3, 0, 0, 300000, '', '2023-02-23', 3, 3, 1, 2, 1, '2023-02-26 05:09:20', NULL),
(74, 83, 1, 0, 0, 350000, '', '2023-02-23', 3, 3, 1, 1, 5, '2023-02-26 05:10:32', NULL),
(75, 244, 2, 0, 0, 280000, '', '2023-02-23', 3, 3, 1, 4, 2, '2023-02-26 05:13:04', NULL),
(76, 244, 1, 0, 0, 140000, '', '2023-02-24', 3, 3, 1, 1, 2, '2023-02-26 05:13:56', NULL),
(77, 24, 10, 0, 0, 150000, '', '2023-02-24', 3, 3, 1, 1, 2, '2023-02-26 05:15:02', NULL),
(78, 24, 1, 0, 0, 0, '', '2023-02-24', 3, 3, 1, 5, 2, '2023-02-26 05:15:38', NULL),
(79, 42, 2, 0, 0, 50000, '', '2023-02-24', 3, 3, 1, 1, 3, '2023-02-26 05:16:15', NULL),
(80, 75, 2, 0, 0, 100000, '', '2023-02-24', 3, 3, 1, 1, 3, '2023-02-26 05:16:50', NULL),
(81, 85, 1, 0, 0, 500000, '', '2023-02-24', 3, 3, 1, 1, 1, '2023-02-26 05:22:34', NULL),
(82, 54, 1, 0, 0, 65000, '', '2023-02-24', 3, 3, 1, 1, 1, '2023-02-26 05:23:24', NULL),
(83, 14, 1, 0, 5000, 230000, '', '2023-02-24', 3, 3, 1, 2, 2, '2023-02-26 05:25:07', NULL),
(84, 40, 2, 0, 0, 50000, '', '2023-02-24', 3, 3, 1, 2, 1, '2023-02-26 05:25:43', NULL),
(85, 232, 1, 0, 0, 660000, '', '2023-02-24', 3, 3, 1, 2, 3, '2023-02-26 05:26:53', NULL),
(86, 22, 1, 0, 0, 55000, '', '2023-02-25', 3, 3, 1, 1, 1, '2023-02-26 05:27:56', NULL),
(87, 6, 1, 0, 0, 200000, '', '2023-02-25', 3, 3, 1, 1, 1, '2023-02-26 05:29:26', NULL),
(88, 39, 1, 0, 0, 200000, '', '2023-02-25', 3, 3, 1, 1, 1, '2023-02-26 05:30:19', NULL),
(89, 74, 1, 0, 0, 350000, '', '2023-02-25', 3, 3, 1, 1, 1, '2023-02-26 05:31:14', NULL),
(90, 75, 1, 0, 0, 0, '', '2023-02-25', 3, 3, 1, 5, 1, '2023-02-26 05:31:52', NULL),
(91, 38, 1, 0, 0, 200000, '', '2023-02-25', 3, 3, 1, 2, 1, '2023-02-26 05:32:26', NULL),
(92, 74, 1, 0, 0, 350000, '', '2023-02-25', 3, 3, 1, 2, 1, '2023-02-26 05:33:00', NULL),
(93, 75, 1, 0, 0, 0, '', '2023-02-25', 3, 3, 1, 5, 1, '2023-02-26 05:33:34', NULL),
(94, 74, 1, 0, 0, 350000, '', '2023-02-26', 3, 3, 1, 1, 1, '2023-02-26 05:34:28', NULL),
(95, 75, 1, 0, 0, 0, '', '2023-02-26', 3, 3, 1, 5, 1, '2023-02-26 05:35:33', NULL),
(96, 173, 1, 0, 0, 100000, '', '2023-02-23', 6, 6, 2, 1, 3, '2023-02-26 05:44:35', NULL),
(97, 88, 1, 0, 0, 150000, '', '2023-02-26', 6, 6, 2, 1, 2, '2023-02-26 05:50:54', NULL),
(98, 39, 1, 0, 0, 200000, '', '2023-02-26', 6, 6, 2, 1, 1, '2023-02-26 05:51:18', NULL),
(99, 44, 1, 0, 0, 200000, '', '2023-02-26', 6, 6, 2, 2, 2, '2023-02-26 09:02:40', NULL),
(100, 80, 1, 0, 0, 150000, '', '2023-02-26', 6, 6, 2, 2, 2, '2023-02-26 09:02:58', NULL),
(101, 174, 1, 15000, 0, 180000, '', '2023-02-26', 6, 6, 2, 1, 1, '2023-02-26 10:54:00', NULL),
(102, 22, 1, 0, 0, 55000, '', '2023-02-26', 4, 4, 2, 2, 2, '2023-02-26 14:01:15', NULL),
(103, 59, 1, 0, 0, 210000, 'ca minh bán', '2023-02-26', 3, 4, 1, 2, 1, '2023-02-27 01:37:35', NULL),
(104, 174, 1, 15000, 0, 180000, '', '2023-02-26', 3, 3, 1, 1, 5, '2023-02-27 01:38:30', NULL),
(105, 24, 2, 0, 0, 30000, '', '2023-02-26', 3, 3, 1, 1, 1, '2023-02-27 01:38:55', NULL),
(106, 23, 1, 0, 0, 150000, '', '2023-02-26', 3, 3, 1, 1, 1, '2023-02-27 01:39:15', NULL),
(107, 138, 1, 0, 0, 900000, 'ca minh bán', '2023-02-26', 3, 3, 1, 1, 5, '2023-02-27 01:40:12', NULL),
(108, 215, 1, 0, 0, 100000, 'ca minh bán', '2023-02-22', 3, 3, 1, 4, 8, '2023-02-27 01:42:51', NULL),
(109, 88, 1, 0, 0, 150000, 'ca minh bán', '2023-02-23', 3, 3, 1, 1, 2, '2023-02-27 01:43:34', NULL),
(110, 74, 1, 0, 0, 350000, 'ca minh bán', '2023-02-25', 3, 3, 1, 1, 1, '2023-02-27 01:44:55', NULL),
(111, 75, 1, 0, 0, 0, 'ca minh bán\r\n', '2023-02-25', 3, 3, 1, 5, 1, '2023-02-27 01:45:24', NULL),
(112, 88, 1, 0, 0, 150000, 'ca minh bán\r\n', '2023-02-25', 3, 3, 1, 1, 1, '2023-02-27 01:45:54', NULL),
(113, 203, 1, 0, 0, 1350000, '', '2023-02-27', 6, 6, 2, 2, 1, '2023-02-27 06:10:45', NULL),
(114, 62, 1, 0, 0, 110000, '', '2023-02-27', 6, 6, 2, 1, 5, '2023-02-27 10:37:30', NULL),
(115, 173, 1, 0, 0, 100000, '', '2023-02-27', 6, 6, 2, 1, 1, '2023-02-27 10:37:49', NULL),
(116, 8, 1, 0, 0, 200000, '', '2023-02-27', 6, 6, 2, 2, 1, '2023-02-27 10:38:12', NULL),
(117, 51, 2, 0, 0, 50000, '', '2023-02-27', 6, 6, 2, 2, 1, '2023-02-27 10:38:34', NULL),
(118, 44, 2, 50000, 0, 350000, '', '2023-02-27', 6, 6, 2, 2, 3, '2023-02-27 10:44:20', NULL),
(119, 221, 1, 0, 0, 150000, '', '2023-02-27', 4, 4, 2, 1, 1, '2023-02-27 11:39:34', NULL),
(120, 88, 1, 0, 0, 150000, '', '2023-02-27', 4, 4, 2, 1, 1, '2023-02-27 11:39:49', NULL),
(121, 142, 1, 0, 0, 240000, '', '2023-02-27', 3, 3, 1, 1, 2, '2023-02-27 13:28:37', NULL),
(122, 54, 1, 0, 0, 65000, '', '2023-02-27', 3, 3, 1, 1, 2, '2023-02-27 13:29:27', NULL),
(123, 44, 4, 100000, 0, 700000, '', '2023-02-27', 3, 3, 1, 1, 1, '2023-02-27 13:30:35', NULL),
(124, 213, 1, 0, 0, 70000, '', '2023-02-27', 3, 3, 1, 1, 1, '2023-02-27 13:31:34', NULL),
(125, 89, 2, 0, 0, 220000, '', '2023-02-27', 3, 3, 1, 1, 1, '2023-02-27 13:32:25', NULL),
(126, 20, 2, 0, 0, 240000, '', '2023-02-27', 3, 3, 1, 2, 5, '2023-02-27 13:33:16', NULL),
(127, 225, 1, 0, 0, 350000, 'ca minh bán', '2023-02-27', 3, 3, 1, 1, 1, '2023-02-27 13:34:51', NULL),
(128, 23, 1, 0, 0, 150000, '', '2023-02-27', 3, 3, 1, 1, 1, '2023-02-27 13:35:12', NULL),
(129, 4, 1, 0, 0, 110000, '', '2023-02-27', 3, 3, 1, 1, 1, '2023-02-27 13:36:04', NULL),
(130, 15, 1, 0, 0, 70000, '', '2023-02-27', 3, 3, 1, 2, 2, '2023-02-27 13:36:28', NULL),
(131, 24, 10, 0, 0, 150000, '', '2023-02-27', 3, 3, 1, 4, 3, '2023-02-27 13:37:22', NULL),
(132, 24, 1, 0, 0, 0, '', '2023-02-27', 3, 3, 1, 5, 3, '2023-02-27 13:37:56', NULL),
(133, 235, 1, 0, 0, 30000, '', '2023-02-27', 3, 3, 1, 1, 4, '2023-02-28 03:00:42', NULL),
(134, 58, 1, 0, 0, 170000, '', '2023-02-27', 3, 3, 1, 1, 4, '2023-02-28 03:04:12', NULL),
(136, 154, 1, 30000, 0, 170000, '', '2023-02-28', 6, 6, 2, 2, 2, '2023-02-28 06:29:24', NULL),
(137, 211, 1, 0, 0, 50000, '', '2023-02-28', 6, 6, 2, 1, 1, '2023-02-28 10:41:43', NULL),
(138, 77, 3, 0, 0, 120000, '', '2023-02-28', 4, 4, 2, 1, 1, '2023-02-28 13:04:28', NULL),
(139, 56, 1, 0, 0, 230000, '', '2023-02-28', 4, 4, 2, 1, 2, '2023-02-28 13:04:49', NULL),
(140, 210, 1, 0, 0, 100000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:52:33', NULL),
(141, 203, 1, 0, 0, 1350000, '', '2023-02-28', 3, 3, 1, 1, 2, '2023-02-28 13:52:48', NULL),
(142, 93, 1, 0, 0, 90000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:53:07', NULL),
(143, 24, 1, 0, 0, 15000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:53:26', NULL),
(144, 238, 1, 0, 0, 390000, '', '2023-02-28', 3, 3, 1, 4, 2, '2023-02-28 13:57:44', NULL),
(145, 185, 1, 0, 0, 100000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:58:35', NULL),
(146, 52, 1, 0, 0, 150000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:58:56', NULL),
(147, 15, 1, 0, 0, 70000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:59:17', NULL),
(148, 213, 1, 0, 0, 70000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 13:59:40', NULL),
(149, 9, 3, 0, 0, 75000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 14:00:13', NULL),
(150, 24, 2, 0, 0, 30000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 14:00:34', NULL),
(151, 92, 1, 0, 0, 220000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 14:01:12', NULL),
(152, 211, 1, 0, 0, 50000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-02-28 14:02:15', NULL),
(153, 30, 2, 0, 0, 220000, 'khách  phúc binh phước', '2023-02-28', 3, 3, 1, 4, 2, '2023-02-28 14:03:02', NULL),
(154, 103, 1, 0, 0, 660000, '', '2023-03-01', 6, 6, 2, 2, 2, '2023-03-01 02:11:02', NULL),
(155, 80, 1, 0, 0, 150000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-03-01 02:20:38', NULL),
(156, 22, 1, 0, 0, 55000, '', '2023-02-28', 3, 3, 1, 1, 1, '2023-03-01 02:24:03', NULL),
(157, 106, 1, 0, 0, 500000, '', '2023-02-28', 4, 4, 2, 1, 2, '2023-03-01 07:13:11', NULL),
(158, 92, 1, 0, 0, 220000, '', '2023-02-28', 4, 4, 2, 2, 3, '2023-03-01 07:13:35', NULL),
(159, 92, 1, 0, 0, 220000, '', '2023-03-01', 6, 6, 2, 2, 2, '2023-03-01 07:48:21', NULL),
(160, 86, 1, 0, 0, 600000, '', '2023-03-01', 6, 6, 2, 2, 2, '2023-03-01 09:30:47', NULL),
(161, 38, 1, 0, 0, 200000, '', '2023-03-01', 6, 6, 2, 2, 3, '2023-03-01 10:37:02', NULL),
(162, 24, 5, 0, 0, 75000, '', '2023-03-01', 6, 6, 2, 2, 3, '2023-03-01 10:37:20', NULL),
(163, 102, 1, 0, 0, 450000, '', '2023-03-01', 6, 6, 2, 1, 3, '2023-03-01 11:11:08', NULL),
(164, 173, 3, 0, 0, 300000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-01 14:36:04', NULL),
(165, 15, 1, 0, 0, 70000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-01 14:36:21', NULL),
(166, 75, 2, 0, 0, 100000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-01 14:36:46', NULL),
(167, 89, 1, 0, 0, 110000, 'ca minh bán', '2023-03-01', 3, 3, 1, 1, 2, '2023-03-01 14:37:37', NULL),
(168, 74, 1, 0, 0, 350000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-01 14:38:09', NULL),
(169, 75, 1, 0, 0, 0, '', '2023-03-01', 3, 3, 1, 5, 1, '2023-03-01 14:38:33', NULL),
(170, 23, 1, 0, 0, 150000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-01 14:38:51', NULL),
(171, 181, 1, 0, 0, 620000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-01 14:39:14', NULL),
(172, 37, 1, 0, 0, 200000, 'ctv tú  nhỏ', '2023-03-01', 3, 3, 1, 2, 3, '2023-03-02 02:01:11', NULL),
(173, 86, 1, 0, 0, 600000, 'ctv tú  nhỏ', '2023-03-01', 3, 3, 1, 4, 3, '2023-03-02 02:01:37', NULL),
(174, 5, 1, 0, 0, 110000, '', '2023-03-01', 3, 3, 1, 1, 1, '2023-03-02 02:01:57', NULL),
(175, 5, 1, 0, 0, 110000, '', '2023-03-02', 6, 6, 2, 1, 1, '2023-03-02 09:05:42', NULL),
(177, 4, 1, 0, 0, 110000, '', '2023-03-02', 6, 6, 2, 1, 1, '2023-03-02 09:06:55', NULL),
(180, 20, 1, 0, 0, 120000, '', '2023-03-02', 4, 4, 2, 2, 1, '2023-03-02 12:51:16', NULL),
(181, 185, 1, 0, 0, 100000, '', '2023-03-02', 4, 4, 2, 2, 1, '2023-03-02 13:08:59', NULL),
(182, 56, 1, 0, 0, 230000, '', '2023-03-02', 3, 3, 1, 4, 5, '2023-03-02 13:55:33', NULL),
(183, 57, 1, 0, 0, 150000, '', '2023-03-02', 3, 3, 1, 1, 1, '2023-03-02 13:55:53', NULL),
(184, 74, 1, 0, 0, 350000, '', '2023-03-02', 3, 3, 1, 1, 1, '2023-03-02 13:56:10', NULL),
(185, 75, 1, 0, 0, 0, '', '2023-03-02', 3, 3, 1, 5, 1, '2023-03-02 13:56:24', NULL),
(186, 213, 1, 0, 0, 70000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:31:51', NULL),
(187, 23, 1, 0, 0, 150000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:32:12', NULL),
(188, 40, 2, 0, 0, 50000, '', '2023-03-02', 3, 3, 1, 1, 1, '2023-03-02 14:32:32', NULL),
(189, 23, 1, 0, 0, 150000, '', '2023-03-02', 3, 3, 1, 1, 1, '2023-03-02 14:32:52', NULL),
(190, 43, 2, 0, 0, 50000, '', '2023-03-02', 3, 3, 1, 1, 1, '2023-03-02 14:33:23', NULL),
(191, 125, 1, 0, 0, 1450000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:35:55', NULL),
(192, 23, 1, 0, 0, 150000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:36:15', NULL),
(193, 182, 1, 0, 0, 120000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:36:35', NULL),
(194, 7, 3, 0, 0, 75000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:36:57', NULL),
(195, 217, 1, 0, 0, 260000, '', '2023-03-02', 3, 3, 1, 2, 1, '2023-03-02 14:37:31', NULL),
(196, 65, 1, 0, 0, 0, '', '2023-03-02', 3, 3, 1, 5, 1, '2023-03-02 14:38:02', NULL),
(197, 24, 1, 0, 0, 0, '', '2023-03-02', 3, 3, 1, 5, 1, '2023-03-02 14:38:23', NULL),
(198, 54, 1, 0, 0, 0, '', '2023-03-02', 3, 3, 1, 5, 1, '2023-03-02 14:38:54', NULL),
(199, 80, 1, 0, 0, 150000, '', '2023-03-02', 4, 4, 2, 1, 1, '2023-03-02 14:52:41', NULL),
(200, 4, 1, -2, 0, 110002, 's', '2023-05-30', 2, 2, 1, 1, 4, '2023-05-30 04:21:48', NULL),
(201, 2, 1, 2000, 5000, 133000, 'abcd', '2023-05-30', 2, 2, 1, 1, 4, '2023-05-30 04:27:01', NULL),
(202, 2, 1, 3000, 4000, 131000, 'abcde', '2023-05-30', 2, 2, 1, 3, 4, '2023-05-30 04:31:47', NULL),
(203, 7, 2, 4000, 7000, 53000, 'abcde', '2023-05-30', 2, 2, 1, 4, 4, '2023-05-30 04:37:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_timekeeping`
--

CREATE TABLE `tbl_timekeeping` (
  `id` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `morning` tinyint(4) DEFAULT 0,
  `noon` tinyint(4) DEFAULT 0,
  `afternoon` tinyint(4) DEFAULT 0,
  `evening` tinyint(4) DEFAULT 0,
  `id_brand` bigint(20) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_timekeeping`
--

INSERT INTO `tbl_timekeeping` (`id`, `date`, `morning`, `noon`, `afternoon`, `evening`, `id_brand`, `note`, `created_at`) VALUES
(29, '2023-02-23', 6, 6, 6, 4, 2, '/./././.', '2023-02-23 12:28:29'),
(31, '2023-02-22', 6, 6, 6, 4, 2, '/././.', '2023-02-23 12:35:43'),
(32, '2023-02-22', 3, 3, 4, 3, 1, '/././.', '2023-02-23 12:47:38'),
(33, '2023-02-23', 3, 3, 4, 3, 1, '/././.', '2023-02-23 12:47:44'),
(34, '2023-02-14', 3, 3, 3, 3, 1, NULL, '2023-02-23 12:55:25'),
(35, '2023-02-15', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:55:25'),
(36, '2023-02-16', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:57:37'),
(37, '2023-02-17', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:57:37'),
(38, '2023-02-18', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:57:37'),
(39, '2023-02-19', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:57:37'),
(40, '2023-02-20', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:57:37'),
(41, '2023-02-21', 3, 3, 4, 3, 1, NULL, '2023-02-23 12:57:37'),
(42, '2023-02-24', 3, 3, 4, 3, 1, '/././.', '2023-02-24 08:51:23'),
(43, '2023-02-24', 4, 4, 6, 4, 2, '/././.', '2023-02-24 09:02:56'),
(44, '2023-02-25', 6, 6, 6, 4, 2, '/././.', '2023-02-25 13:15:25'),
(45, '2023-02-25', 3, 3, 4, 3, 1, '/././.', '2023-02-26 02:27:16'),
(46, '2023-02-26', 3, 3, 4, 3, 1, '/././.', '2023-02-26 02:27:51'),
(47, '2023-02-26', 6, 6, 6, 4, 2, '/././.', '2023-02-26 10:54:14'),
(48, '2023-02-27', 3, 3, 4, 3, 1, '/./././.', '2023-02-27 01:47:40'),
(49, '2023-02-27', 6, 6, 6, 4, 2, '/././.', '2023-02-27 06:14:26'),
(50, '2023-02-28', 6, 6, 6, 4, 2, '/././.', '2023-02-28 10:43:09'),
(51, '2023-02-28', 3, 3, 4, 3, 1, '/././.', '2023-02-28 13:03:52'),
(52, '2023-03-01', 6, 6, 6, 4, 2, '/./././.', '2023-03-01 10:37:45'),
(53, '2023-03-01', 3, 3, 4, 3, 1, '', '2023-03-01 14:47:44'),
(54, '2023-03-02', 0, 0, 0, 4, 2, '', '2023-03-02 12:51:26'),
(55, '2023-03-02', 3, 3, 4, 3, 1, '', '2023-03-02 13:12:54'),
(56, '2023-05-30', 0, 2, 0, 0, 1, 'xx', '2023-05-30 04:41:14'),
(57, '2023-05-30', 0, 0, 2, 0, 2, 'xx', '2023-05-30 04:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_timekepping_story`
--

CREATE TABLE `tbl_timekepping_story` (
  `id` bigint(20) NOT NULL,
  `Id_timekeping` bigint(20) NOT NULL,
  `id_user` bigint(20) NOT NULL,
  `time` tinyint(4) NOT NULL DEFAULT 0,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_unit`
--

CREATE TABLE `tbl_unit` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_unit`
--

INSERT INTO `tbl_unit` (`id`, `name`, `status`, `created_ad`) VALUES
(1, 'Hộp', 1, '2023-01-10 09:47:13'),
(2, 'Lọ', 1, '2023-01-10 09:47:13'),
(3, 'Vỉ', 1, '2023-01-10 09:47:13'),
(4, 'Viên', 1, '2023-01-10 09:47:13'),
(5, 'Cái', 1, '2023-01-10 09:47:13'),
(6, 'Gói', 1, '2023-01-10 09:47:13'),
(7, 'Một cặp', 1, '2023-01-10 17:33:46');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id` bigint(20) NOT NULL,
  `username` varchar(255) CHARACTER SET utf8 NOT NULL,
  `password` varchar(255) NOT NULL,
  `fullname` varchar(255) CHARACTER SET utf8 NOT NULL,
  `power` tinyint(4) NOT NULL DEFAULT 3,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `id_brand` bigint(20) NOT NULL,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_ad` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`id`, `username`, `password`, `fullname`, `power`, `status`, `id_brand`, `created_ad`, `update_ad`) VALUES
(2, 'admin', '$2y$10$An0KdWoqcI1JK8Fj7Db2burUfxtf2xbNSnLDr.4mbsUqvlR7E954.', 'admin', 1, 1, 1, '2023-01-09 17:24:58', '2023-01-09 17:24:58'),
(3, 'tuto', '$2y$10$HOF4nnueQBkWB/9xNlsFyuraMKPfn0DXwRYH.VvgHRPECLVlHSd4e', 'Tú To', 2, 1, 1, '2023-01-10 02:49:01', '2023-01-10 02:49:01'),
(4, 'minh', '$2y$10$xw0jAHdXKiFnnX14AdvxS.T73a5GgnX/gJ8oWnb0yhxNKwgmeyfEu', 'Minh', 3, 1, 2, '2023-01-11 12:58:02', '2023-01-11 12:58:02'),
(5, 'tunho', '$2y$10$SKM9EnsxawMhmNV84yAMJObQgfyJPTVci6IGaENxY1pomt34Toxki', 'Tú nhỏ', 2, 1, 1, '2023-01-12 08:59:35', '2023-01-12 08:59:35'),
(6, 'quy', '$2y$10$B0UXZ9k0tuzPhIx/JEfY9.rlPxnKUrzBN3XKZfGWzJeIy3CLqSxXy', 'Quý', 3, 1, 2, '2023-01-12 08:59:55', '2023-01-12 08:59:55'),
(8, 'ssss', '$2y$10$FIWxQeZijCCeu0AcxzX0wexbn7l6L3xrASdfB9SKDdhRYCTaZPEgC', 'ssss', 3, 1, 2, '2023-05-30 04:41:52', '2023-05-30 04:41:52');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_warehouse`
--

CREATE TABLE `tbl_warehouse` (
  `id` bigint(20) NOT NULL,
  `id_product` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `id_user` bigint(20) NOT NULL,
  `id_brand` bigint(20) NOT NULL,
  `id_act` bigint(20) NOT NULL,
  `note` longtext DEFAULT NULL,
  `created_ad` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_ad` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbl_warehouse`
--

INSERT INTO `tbl_warehouse` (`id`, `id_product`, `quantity`, `id_user`, `id_brand`, `id_act`, `note`, `created_ad`, `update_ad`) VALUES
(81, 2, 5, 3, 2, 1, '', '2023-02-24 11:49:56', NULL),
(82, 3, 1, 3, 2, 1, '', '2023-02-24 11:50:39', NULL),
(83, 4, 10, 3, 2, 1, '', '2023-02-24 11:50:56', NULL),
(84, 5, 6, 3, 2, 1, '', '2023-02-24 11:51:11', NULL),
(85, 6, 8, 3, 2, 1, '', '2023-02-24 11:51:27', NULL),
(86, 7, 5, 3, 2, 1, '', '2023-02-24 11:51:42', NULL),
(87, 8, 4, 3, 2, 1, '', '2023-02-24 11:52:06', NULL),
(88, 9, 8, 3, 2, 1, '', '2023-02-24 11:52:23', NULL),
(89, 12, 2, 3, 2, 1, '', '2023-02-24 11:53:25', NULL),
(90, 13, 2, 3, 2, 1, '', '2023-02-24 11:53:42', NULL),
(91, 14, 2, 3, 2, 1, '', '2023-02-24 11:54:02', NULL),
(92, 15, 4, 3, 2, 1, '', '2023-02-24 11:54:20', '2023-02-24 11:55:05'),
(93, 16, 1, 3, 2, 1, '', '2023-02-24 11:54:36', NULL),
(94, 19, 6, 3, 2, 1, '', '2023-02-24 12:01:10', NULL),
(95, 20, 6, 3, 2, 1, '', '2023-02-24 12:02:08', NULL),
(96, 21, 2, 3, 2, 1, '', '2023-02-24 12:02:42', NULL),
(97, 22, 16, 3, 2, 1, '', '2023-02-24 12:03:08', NULL),
(98, 23, 8, 3, 2, 1, '', '2023-02-24 12:03:21', NULL),
(99, 24, 14, 3, 2, 1, '', '2023-02-24 12:03:40', NULL),
(100, 29, 42, 3, 2, 1, '', '2023-02-24 12:13:01', NULL),
(101, 30, 4, 3, 2, 1, '', '2023-02-24 12:13:22', NULL),
(102, 31, 2, 3, 2, 1, '', '2023-02-24 12:13:52', NULL),
(103, 33, 6, 3, 2, 1, '', '2023-02-24 12:14:07', NULL),
(104, 34, 2, 3, 2, 1, '', '2023-02-24 12:17:20', NULL),
(105, 37, 5, 3, 2, 1, '', '2023-02-24 12:17:42', NULL),
(106, 38, 4, 3, 2, 1, '', '2023-02-24 12:18:07', NULL),
(107, 39, 4, 3, 2, 1, '', '2023-02-24 12:18:34', '2023-02-24 12:19:10'),
(108, 42, 9, 3, 2, 1, '', '2023-02-24 12:19:42', NULL),
(109, 43, 6, 3, 2, 1, '', '2023-02-24 12:20:00', NULL),
(110, 44, 3, 3, 2, 1, '', '2023-02-24 12:20:24', NULL),
(111, 45, 3, 3, 2, 1, '', '2023-02-24 12:20:39', NULL),
(112, 46, 9, 3, 2, 1, '', '2023-02-24 12:20:53', NULL),
(113, 47, 4, 3, 2, 1, '', '2023-02-24 12:21:11', NULL),
(114, 49, 3, 3, 2, 1, '', '2023-02-24 12:21:29', NULL),
(115, 51, 7, 3, 2, 1, '', '2023-02-24 12:21:44', NULL),
(116, 54, 3, 3, 2, 1, '', '2023-02-24 12:22:01', NULL),
(117, 55, 3, 3, 2, 1, '', '2023-02-24 12:22:16', NULL),
(118, 56, 2, 3, 2, 1, '', '2023-02-24 12:22:33', NULL),
(119, 57, 2, 3, 2, 1, '', '2023-02-24 12:22:55', NULL),
(120, 58, 3, 3, 2, 1, '', '2023-02-24 12:23:11', NULL),
(121, 59, 3, 3, 2, 1, '', '2023-02-24 12:23:26', '2023-02-24 12:29:09'),
(122, 61, 2, 3, 2, 1, '', '2023-02-24 12:23:43', NULL),
(124, 63, 3, 3, 2, 1, '', '2023-02-24 12:24:09', NULL),
(125, 64, 1, 3, 2, 1, '', '2023-02-24 12:24:24', NULL),
(126, 65, 14, 3, 2, 1, '', '2023-02-24 12:24:41', NULL),
(127, 67, 1, 3, 2, 1, '', '2023-02-24 12:26:44', NULL),
(128, 69, 2, 3, 2, 1, '', '2023-02-24 12:27:08', NULL),
(129, 70, 3, 3, 2, 1, '', '2023-02-24 12:27:23', NULL),
(130, 71, 1, 3, 2, 1, '', '2023-02-24 12:27:40', NULL),
(131, 72, 1, 3, 2, 1, '', '2023-02-24 12:28:02', NULL),
(132, 73, 1, 3, 2, 1, '', '2023-02-24 12:28:20', NULL),
(133, 74, 5, 3, 2, 1, '', '2023-02-24 12:28:41', NULL),
(134, 75, 5, 3, 2, 1, '', '2023-02-24 12:29:39', NULL),
(135, 76, 3, 3, 2, 1, '', '2023-02-24 12:30:01', NULL),
(136, 77, 3, 3, 2, 1, '', '2023-02-24 12:30:22', NULL),
(137, 79, 7, 3, 2, 1, '', '2023-02-24 12:30:53', NULL),
(138, 80, 11, 3, 2, 1, '', '2023-02-24 12:31:08', NULL),
(139, 81, 1, 3, 2, 1, '', '2023-02-24 12:31:27', NULL),
(140, 82, 1, 3, 2, 1, '', '2023-02-24 12:31:41', NULL),
(141, 83, 2, 3, 2, 1, '', '2023-02-24 12:31:53', NULL),
(142, 85, 1, 3, 2, 1, '', '2023-02-24 12:32:06', NULL),
(143, 86, 4, 3, 2, 1, '', '2023-02-24 12:32:23', NULL),
(144, 87, 4, 3, 2, 1, '', '2023-02-24 12:32:39', NULL),
(145, 88, 4, 3, 2, 1, '', '2023-02-24 12:32:52', NULL),
(146, 89, 8, 3, 2, 1, '', '2023-02-24 12:33:04', NULL),
(147, 92, 2, 3, 2, 1, '', '2023-02-24 12:33:21', NULL),
(148, 93, 4, 3, 2, 1, '', '2023-02-24 12:33:33', NULL),
(149, 96, 5, 3, 2, 1, '', '2023-02-24 12:33:50', NULL),
(150, 98, 2, 3, 2, 1, '', '2023-02-24 12:34:11', '2023-02-24 12:37:25'),
(151, 99, 2, 3, 2, 1, '', '2023-02-24 12:34:29', NULL),
(152, 100, 1, 3, 2, 1, '', '2023-02-24 12:34:43', NULL),
(153, 101, 1, 3, 2, 1, '', '2023-02-24 12:35:04', NULL),
(154, 102, 1, 3, 2, 1, '', '2023-02-24 12:35:23', NULL),
(155, 103, 1, 3, 2, 1, '', '2023-02-24 12:35:40', NULL),
(156, 104, 1, 3, 2, 1, '', '2023-02-24 12:36:01', NULL),
(157, 105, 1, 3, 2, 1, '', '2023-02-24 12:36:16', NULL),
(158, 106, 2, 3, 2, 1, '', '2023-02-24 12:36:32', NULL),
(159, 108, 1, 3, 2, 1, '', '2023-02-24 12:39:39', NULL),
(160, 111, 2, 3, 2, 1, '', '2023-02-24 12:40:05', NULL),
(161, 112, 1, 3, 2, 1, '', '2023-02-24 12:40:20', NULL),
(162, 117, 1, 3, 2, 1, '', '2023-02-24 12:42:11', NULL),
(163, 119, 1, 3, 2, 1, '', '2023-02-24 12:42:29', NULL),
(164, 120, 2, 3, 2, 1, '', '2023-02-24 12:42:43', NULL),
(165, 121, 1, 3, 2, 1, '', '2023-02-24 12:43:00', NULL),
(166, 123, 1, 3, 2, 1, '', '2023-02-24 12:43:19', NULL),
(167, 125, 1, 3, 2, 1, '', '2023-02-24 12:43:35', NULL),
(168, 127, 1, 3, 2, 1, '', '2023-02-24 12:44:06', NULL),
(169, 128, 1, 3, 2, 1, '', '2023-02-24 12:44:22', NULL),
(170, 132, 1, 3, 2, 1, '', '2023-02-24 12:47:11', NULL),
(171, 135, 2, 3, 2, 1, '', '2023-02-24 12:47:36', NULL),
(172, 137, 1, 3, 2, 1, '', '2023-02-24 12:47:53', NULL),
(173, 141, 1, 3, 2, 1, '', '2023-02-24 12:48:17', NULL),
(174, 142, 3, 3, 2, 1, '', '2023-02-24 12:48:37', NULL),
(175, 146, 1, 3, 2, 1, '', '2023-02-24 12:49:10', NULL),
(176, 147, 1, 3, 2, 1, '', '2023-02-24 13:09:59', NULL),
(177, 149, 1, 3, 2, 1, '', '2023-02-24 13:11:36', NULL),
(178, 150, 3, 3, 2, 1, '', '2023-02-24 13:11:51', NULL),
(184, 152, 3, 3, 2, 1, '', '2023-02-24 13:14:02', NULL),
(186, 154, 3, 3, 2, 1, '', '2023-02-24 13:15:02', NULL),
(187, 157, 2, 3, 2, 1, '', '2023-02-24 13:16:25', NULL),
(188, 158, 2, 3, 2, 1, '', '2023-02-24 13:16:47', NULL),
(189, 159, 2, 3, 2, 1, '', '2023-02-24 13:16:58', NULL),
(190, 160, 8, 3, 2, 1, '', '2023-02-24 13:17:33', NULL),
(191, 162, 2, 3, 2, 1, '', '2023-02-24 13:17:56', NULL),
(192, 163, 2, 3, 2, 1, '', '2023-02-24 13:18:17', NULL),
(193, 164, 2, 3, 2, 1, '', '2023-02-24 13:18:40', NULL),
(195, 165, 1, 3, 2, 1, '', '2023-02-24 13:19:08', NULL),
(196, 166, 2, 3, 2, 1, '', '2023-02-24 13:19:33', NULL),
(197, 167, 4, 3, 2, 1, '', '2023-02-24 13:19:57', NULL),
(198, 171, 3, 3, 2, 1, '', '2023-02-24 13:20:14', NULL),
(199, 172, 3, 3, 2, 1, '', '2023-02-24 13:21:04', NULL),
(201, 173, 35, 3, 2, 1, '', '2023-02-24 13:21:30', NULL),
(202, 174, 2, 3, 2, 1, '', '2023-02-24 13:21:46', NULL),
(204, 176, 1, 3, 2, 1, '', '2023-02-24 13:25:12', NULL),
(205, 178, 1, 3, 2, 1, '', '2023-02-24 13:25:33', NULL),
(207, 180, 1, 3, 2, 1, '', '2023-02-24 13:26:23', NULL),
(208, 181, 1, 3, 2, 1, '', '2023-02-24 13:26:44', NULL),
(209, 182, 2, 3, 2, 1, '', '2023-02-24 13:26:56', NULL),
(210, 185, 3, 3, 2, 1, '', '2023-02-24 13:27:17', NULL),
(211, 186, 2, 3, 2, 1, '', '2023-02-24 13:27:33', NULL),
(212, 188, 3, 3, 2, 1, '', '2023-02-24 13:27:53', NULL),
(213, 190, 2, 3, 2, 1, '', '2023-02-24 13:28:15', NULL),
(214, 192, 2, 3, 2, 1, '', '2023-02-24 13:28:32', NULL),
(215, 196, 1, 3, 2, 1, '', '2023-02-24 13:28:53', NULL),
(216, 197, 1, 3, 2, 1, '', '2023-02-24 13:29:08', NULL),
(217, 199, 1, 3, 2, 1, '', '2023-02-24 13:29:21', NULL),
(218, 202, 3, 3, 2, 1, '', '2023-02-24 13:29:37', NULL),
(219, 203, 1, 3, 2, 1, '', '2023-02-24 13:29:49', NULL),
(220, 204, 1, 3, 2, 1, '', '2023-02-24 13:30:02', NULL),
(221, 205, 3, 3, 2, 1, '', '2023-02-24 13:30:18', NULL),
(222, 206, 2, 3, 2, 1, '', '2023-02-24 13:30:34', NULL),
(223, 207, 4, 3, 2, 1, '', '2023-02-24 13:30:48', NULL),
(224, 208, 2, 3, 2, 1, '', '2023-02-24 13:31:04', NULL),
(225, 210, 4, 3, 2, 1, '', '2023-02-24 13:31:21', NULL),
(226, 211, 8, 3, 2, 1, '', '2023-02-24 13:31:37', NULL),
(227, 212, 2, 3, 2, 1, '', '2023-02-24 13:31:52', NULL),
(228, 213, 3, 3, 2, 1, '', '2023-02-24 13:32:26', NULL),
(229, 214, 5, 3, 2, 1, '', '2023-02-24 13:32:49', NULL),
(230, 215, 3, 3, 2, 1, '', '2023-02-24 13:33:05', NULL),
(231, 217, 1, 3, 2, 1, '', '2023-02-24 13:33:21', NULL),
(232, 218, 1, 3, 2, 1, '', '2023-02-24 13:33:36', NULL),
(233, 219, 1, 3, 2, 1, '', '2023-02-24 13:33:59', NULL),
(234, 220, 1, 3, 2, 1, '', '2023-02-24 13:34:15', NULL),
(235, 221, 2, 3, 2, 1, '', '2023-02-24 13:34:24', NULL),
(236, 222, 2, 3, 2, 1, '', '2023-02-24 13:34:45', NULL),
(237, 223, 1, 3, 2, 1, '', '2023-02-24 13:35:00', NULL),
(238, 225, 2, 3, 2, 1, '', '2023-02-24 13:35:12', NULL),
(239, 227, 1, 3, 2, 1, '', '2023-02-24 13:35:39', NULL),
(240, 228, 1, 3, 2, 1, '', '2023-02-24 13:35:52', NULL),
(241, 230, 1, 3, 2, 1, '', '2023-02-24 13:36:06', NULL),
(242, 232, 1, 3, 2, 1, '', '2023-02-24 13:36:22', NULL),
(243, 233, 1, 3, 2, 1, '', '2023-02-24 13:36:40', NULL),
(244, 235, 5, 3, 2, 1, '', '2023-02-24 13:36:55', NULL),
(245, 236, 6, 3, 2, 1, '', '2023-02-24 13:37:08', NULL),
(246, 237, 1, 3, 2, 1, '', '2023-02-24 13:37:24', NULL),
(247, 238, 1, 3, 2, 1, '', '2023-02-24 13:37:41', NULL),
(248, 239, 1, 3, 2, 1, '', '2023-02-24 13:37:55', NULL),
(249, 240, 1, 3, 2, 1, '', '2023-02-24 13:38:16', NULL),
(250, 241, 1, 3, 2, 1, '', '2023-02-24 13:38:27', NULL),
(251, 242, 1, 3, 2, 1, '', '2023-02-24 13:39:03', NULL),
(252, 243, 1, 3, 2, 1, '', '2023-02-24 13:39:19', NULL),
(253, 244, 4, 3, 2, 1, '', '2023-02-24 13:39:54', NULL),
(254, 245, 3, 3, 2, 1, '', '2023-02-24 13:40:09', NULL),
(255, 247, 6, 3, 2, 1, '', '2023-02-24 13:47:43', NULL),
(256, 248, 4, 3, 2, 1, '', '2023-02-24 13:47:54', NULL),
(257, 249, 2, 3, 2, 1, '', '2023-02-24 13:48:11', NULL),
(258, 2, 5, 3, 2, 2, '', '2023-02-24 13:50:16', NULL),
(259, 3, 1, 3, 2, 2, '', '2023-02-24 13:50:27', NULL),
(260, 4, 10, 3, 2, 2, '', '2023-02-24 13:50:39', NULL),
(261, 5, 6, 3, 2, 2, '', '2023-02-24 13:57:14', NULL),
(262, 6, 8, 3, 2, 2, '', '2023-02-24 13:57:38', NULL),
(263, 7, 5, 3, 2, 2, '', '2023-02-24 13:57:56', NULL),
(264, 8, 4, 3, 2, 2, '', '2023-02-24 13:58:13', NULL),
(265, 9, 8, 3, 2, 2, '', '2023-02-24 13:58:29', NULL),
(266, 12, 2, 3, 2, 2, '', '2023-02-24 13:58:43', NULL),
(267, 13, 2, 3, 2, 2, '', '2023-02-24 13:58:56', NULL),
(268, 14, 2, 3, 2, 2, '', '2023-02-24 13:59:17', NULL),
(269, 15, 4, 3, 2, 2, '', '2023-02-24 13:59:34', NULL),
(270, 16, 1, 3, 2, 2, '', '2023-02-24 13:59:46', NULL),
(271, 19, 6, 3, 2, 2, '', '2023-02-24 14:00:03', NULL),
(272, 20, 6, 3, 2, 2, '', '2023-02-24 14:01:01', NULL),
(273, 21, 2, 3, 2, 2, '', '2023-02-24 14:01:15', NULL),
(274, 22, 16, 3, 2, 2, '', '2023-02-24 14:01:30', NULL),
(275, 23, 8, 3, 2, 2, '', '2023-02-24 14:01:46', NULL),
(276, 24, 14, 3, 2, 2, '', '2023-02-24 14:02:02', NULL),
(277, 25, 0, 3, 2, 2, '', '2023-02-24 14:02:17', '2023-02-24 14:04:23'),
(278, 29, 42, 3, 2, 2, '', '2023-02-24 14:02:38', NULL),
(279, 30, 4, 3, 2, 2, '', '2023-02-24 14:02:50', NULL),
(281, 25, 6, 3, 2, 1, '', '2023-02-24 14:04:43', NULL),
(282, 25, 6, 3, 2, 2, '', '2023-02-24 14:06:15', NULL),
(283, 33, 6, 3, 2, 2, '', '2023-02-24 14:06:50', NULL),
(284, 34, 2, 3, 2, 2, '', '2023-02-24 14:15:18', NULL),
(285, 37, 5, 3, 2, 2, '', '2023-02-24 14:15:32', NULL),
(286, 38, 4, 3, 2, 2, '', '2023-02-24 14:15:48', NULL),
(287, 39, 4, 3, 2, 2, '', '2023-02-24 14:16:02', '2023-02-24 14:16:23'),
(288, 42, 9, 3, 2, 2, '', '2023-02-24 14:17:05', NULL),
(289, 43, 6, 3, 2, 2, '', '2023-02-24 14:17:17', NULL),
(290, 44, 3, 3, 2, 2, '', '2023-02-24 14:17:30', NULL),
(291, 45, 3, 3, 2, 2, '', '2023-02-24 14:17:41', NULL),
(292, 46, 9, 3, 2, 2, '', '2023-02-24 14:17:51', NULL),
(293, 47, 4, 3, 2, 2, '', '2023-02-24 14:18:04', NULL),
(294, 49, 3, 3, 2, 2, '', '2023-02-24 14:18:20', NULL),
(295, 51, 7, 3, 2, 2, '', '2023-02-24 14:18:31', NULL),
(296, 54, 3, 3, 2, 2, '', '2023-02-24 14:18:48', NULL),
(297, 55, 3, 3, 2, 2, '', '2023-02-24 14:18:59', NULL),
(298, 56, 2, 3, 2, 2, '', '2023-02-24 14:19:25', NULL),
(299, 57, 2, 3, 2, 2, '', '2023-02-24 14:19:39', NULL),
(300, 58, 3, 3, 2, 2, '', '2023-02-24 14:20:08', NULL),
(301, 59, 3, 3, 2, 2, '', '2023-02-24 14:20:24', NULL),
(302, 61, 2, 3, 2, 2, '', '2023-02-24 14:20:42', NULL),
(304, 63, 3, 3, 2, 2, '', '2023-02-24 14:21:10', NULL),
(305, 64, 1, 3, 2, 2, '', '2023-02-24 14:21:23', NULL),
(306, 65, 14, 3, 2, 2, '', '2023-02-24 14:21:36', NULL),
(307, 67, 1, 3, 2, 2, '', '2023-02-24 14:21:50', NULL),
(308, 69, 2, 3, 2, 2, '', '2023-02-24 14:22:06', NULL),
(309, 70, 3, 3, 2, 2, '', '2023-02-24 14:22:22', NULL),
(310, 71, 1, 3, 2, 2, '', '2023-02-24 14:22:41', NULL),
(311, 72, 1, 3, 2, 2, '', '2023-02-24 14:22:57', NULL),
(312, 73, 1, 3, 2, 2, '', '2023-02-24 14:23:10', NULL),
(313, 74, 5, 3, 2, 2, '', '2023-02-24 14:23:24', NULL),
(314, 75, 5, 3, 2, 2, '', '2023-02-24 14:23:38', NULL),
(315, 76, 3, 3, 2, 2, '', '2023-02-24 14:23:53', NULL),
(316, 77, 3, 3, 2, 2, '', '2023-02-24 14:24:09', NULL),
(317, 79, 7, 3, 2, 2, '', '2023-02-24 14:24:20', NULL),
(318, 80, 11, 3, 2, 2, '', '2023-02-24 14:24:37', NULL),
(319, 81, 1, 3, 2, 2, '', '2023-02-24 14:24:47', NULL),
(320, 82, 1, 3, 2, 2, '', '2023-02-24 14:25:00', NULL),
(321, 83, 2, 3, 2, 2, '', '2023-02-24 14:25:15', NULL),
(322, 85, 1, 3, 2, 2, '', '2023-02-24 14:25:29', NULL),
(323, 86, 4, 3, 2, 2, '', '2023-02-24 14:25:41', NULL),
(324, 87, 4, 3, 2, 2, '', '2023-02-24 14:25:54', NULL),
(325, 88, 4, 3, 2, 2, '', '2023-02-24 14:26:06', NULL),
(326, 89, 8, 3, 2, 2, '', '2023-02-24 14:26:16', NULL),
(327, 92, 2, 3, 2, 2, '', '2023-02-24 14:26:29', NULL),
(328, 93, 4, 3, 2, 2, '', '2023-02-24 14:26:43', NULL),
(329, 96, 5, 3, 2, 2, '', '2023-02-24 14:26:56', NULL),
(330, 98, 2, 3, 2, 2, '', '2023-02-24 14:28:37', '2023-02-24 14:28:53'),
(331, 99, 2, 3, 2, 2, '', '2023-02-24 14:29:17', NULL),
(332, 100, 1, 3, 2, 2, '', '2023-02-24 14:29:31', NULL),
(333, 101, 1, 3, 2, 2, '', '2023-02-24 14:29:41', NULL),
(334, 102, 1, 3, 2, 2, '', '2023-02-24 14:29:52', NULL),
(335, 103, 1, 3, 2, 2, '', '2023-02-24 14:30:03', NULL),
(336, 104, 1, 3, 2, 2, '', '2023-02-24 14:30:17', NULL),
(337, 105, 1, 3, 2, 2, '', '2023-02-24 14:30:34', NULL),
(338, 106, 2, 3, 2, 2, '', '2023-02-24 14:30:50', NULL),
(339, 108, 1, 3, 2, 2, '', '2023-02-24 14:31:13', NULL),
(340, 111, 2, 3, 2, 2, '', '2023-02-24 14:31:29', NULL),
(341, 112, 1, 3, 2, 2, '', '2023-02-24 14:31:42', NULL),
(342, 117, 1, 3, 2, 2, '', '2023-02-24 14:31:53', NULL),
(343, 119, 1, 3, 2, 2, '', '2023-02-24 14:32:05', NULL),
(344, 120, 2, 3, 2, 2, '', '2023-02-24 14:32:27', NULL),
(345, 121, 1, 3, 2, 2, '', '2023-02-24 14:32:49', NULL),
(346, 123, 1, 3, 2, 2, '', '2023-02-24 14:33:03', NULL),
(347, 125, 1, 3, 2, 2, '', '2023-02-24 14:33:20', NULL),
(348, 127, 1, 3, 2, 2, '', '2023-02-24 14:33:41', NULL),
(349, 128, 1, 3, 2, 2, '', '2023-02-24 14:33:51', NULL),
(350, 132, 1, 3, 2, 2, '', '2023-02-24 14:34:04', NULL),
(351, 135, 2, 3, 2, 2, '', '2023-02-24 14:34:21', NULL),
(352, 137, 1, 3, 2, 2, '', '2023-02-24 14:34:56', NULL),
(353, 141, 1, 3, 2, 2, '', '2023-02-24 14:35:10', NULL),
(354, 142, 3, 3, 2, 2, '', '2023-02-24 14:35:20', NULL),
(355, 146, 1, 3, 2, 2, '', '2023-02-24 14:35:35', NULL),
(356, 147, 1, 3, 2, 2, '', '2023-02-24 14:35:48', NULL),
(357, 149, 1, 3, 2, 2, '', '2023-02-24 14:36:20', NULL),
(358, 150, 3, 3, 2, 2, '', '2023-02-24 14:36:30', NULL),
(361, 154, 3, 3, 2, 2, '', '2023-02-24 14:37:06', NULL),
(362, 157, 2, 3, 2, 2, '', '2023-02-24 14:37:32', NULL),
(363, 158, 2, 3, 2, 2, '', '2023-02-24 14:37:47', NULL),
(364, 159, 2, 3, 2, 2, '', '2023-02-24 14:38:04', NULL),
(365, 160, 8, 3, 2, 2, '', '2023-02-24 14:38:19', NULL),
(366, 162, 2, 3, 2, 2, '', '2023-02-24 14:38:34', NULL),
(367, 163, 2, 3, 2, 2, '', '2023-02-24 14:38:50', NULL),
(368, 164, 2, 3, 2, 2, '', '2023-02-24 14:39:04', NULL),
(370, 166, 2, 3, 2, 2, '', '2023-02-24 14:39:26', NULL),
(371, 167, 4, 3, 2, 2, '', '2023-02-24 14:39:49', NULL),
(372, 171, 3, 3, 2, 2, '', '2023-02-24 14:40:06', NULL),
(373, 172, 3, 3, 2, 2, '', '2023-02-24 14:40:23', NULL),
(374, 173, 35, 3, 2, 2, '', '2023-02-24 14:40:37', NULL),
(375, 174, 2, 3, 2, 2, '', '2023-02-24 14:40:48', NULL),
(376, 176, 1, 3, 2, 2, '', '2023-02-24 14:41:03', NULL),
(377, 178, 1, 3, 2, 2, '', '2023-02-24 14:41:21', NULL),
(379, 179, 2, 3, 2, 1, '', '2023-02-24 14:42:16', NULL),
(380, 179, 2, 3, 2, 2, '', '2023-02-24 14:42:58', NULL),
(381, 180, 1, 3, 2, 2, '', '2023-02-24 14:43:34', NULL),
(382, 181, 1, 3, 2, 2, '', '2023-02-24 14:43:46', NULL),
(383, 182, 2, 3, 2, 2, '', '2023-02-24 14:44:02', NULL),
(384, 185, 3, 3, 2, 2, '', '2023-02-24 14:44:19', NULL),
(385, 186, 2, 3, 2, 2, '', '2023-02-24 14:44:31', NULL),
(386, 188, 3, 3, 2, 2, '', '2023-02-24 14:44:45', NULL),
(387, 190, 2, 3, 2, 2, '', '2023-02-24 14:44:59', NULL),
(388, 192, 2, 3, 2, 2, '', '2023-02-24 14:45:16', NULL),
(389, 196, 1, 3, 2, 2, '', '2023-02-24 14:45:42', NULL),
(390, 197, 1, 3, 2, 2, '', '2023-02-24 14:45:57', NULL),
(391, 199, 1, 3, 2, 2, '', '2023-02-24 14:46:16', NULL),
(392, 202, 3, 3, 2, 2, '', '2023-02-24 14:46:31', NULL),
(393, 203, 1, 3, 2, 2, '', '2023-02-24 14:46:44', NULL),
(394, 204, 1, 3, 2, 2, '', '2023-02-24 14:46:57', NULL),
(395, 205, 3, 3, 2, 2, '', '2023-02-24 14:47:10', NULL),
(396, 206, 2, 3, 2, 2, '', '2023-02-24 14:47:23', NULL),
(397, 207, 4, 3, 2, 2, '', '2023-02-24 14:47:36', NULL),
(398, 208, 2, 3, 2, 2, '', '2023-02-24 14:47:52', NULL),
(399, 210, 4, 3, 2, 2, '', '2023-02-24 14:48:10', NULL),
(400, 211, 8, 3, 2, 2, '', '2023-02-24 14:48:32', NULL),
(401, 212, 2, 3, 2, 2, '', '2023-02-24 14:48:46', NULL),
(402, 213, 3, 3, 2, 2, '', '2023-02-24 14:49:10', NULL),
(404, 214, 5, 3, 2, 2, '', '2023-02-24 14:54:43', NULL),
(405, 215, 3, 3, 2, 2, '', '2023-02-24 14:55:28', NULL),
(406, 217, 1, 3, 2, 2, '', '2023-02-24 14:55:42', NULL),
(407, 218, 1, 3, 2, 2, '', '2023-02-24 14:55:55', NULL),
(408, 219, 1, 3, 2, 2, '', '2023-02-24 14:56:16', NULL),
(409, 220, 1, 3, 2, 2, '', '2023-02-24 14:56:28', NULL),
(410, 221, 2, 3, 2, 2, '', '2023-02-24 14:56:42', NULL),
(411, 222, 2, 3, 2, 2, '', '2023-02-24 14:56:53', NULL),
(412, 223, 1, 3, 2, 2, '', '2023-02-24 14:57:05', NULL),
(413, 225, 2, 3, 2, 2, '', '2023-02-24 14:57:17', NULL),
(414, 227, 1, 3, 2, 2, '', '2023-02-24 14:57:33', NULL),
(415, 228, 1, 3, 2, 2, '', '2023-02-24 14:57:49', NULL),
(416, 230, 1, 3, 2, 2, '', '2023-02-24 14:58:01', NULL),
(417, 232, 1, 3, 2, 2, '', '2023-02-24 14:58:13', NULL),
(418, 233, 1, 3, 2, 2, '', '2023-02-24 14:58:39', NULL),
(419, 235, 5, 3, 2, 2, '', '2023-02-24 14:58:52', NULL),
(420, 236, 6, 3, 2, 2, '', '2023-02-24 14:59:05', NULL),
(421, 237, 1, 3, 2, 2, '', '2023-02-24 14:59:17', NULL),
(422, 238, 1, 3, 2, 2, '', '2023-02-24 14:59:30', NULL),
(423, 239, 1, 3, 2, 2, '', '2023-02-24 14:59:42', NULL),
(424, 240, 1, 3, 2, 2, '', '2023-02-24 15:00:00', NULL),
(425, 241, 1, 3, 2, 2, '', '2023-02-24 15:00:09', NULL),
(426, 242, 1, 3, 2, 2, '', '2023-02-24 15:00:30', NULL),
(427, 243, 1, 3, 2, 2, '', '2023-02-24 15:00:43', NULL),
(428, 244, 4, 3, 2, 2, '', '2023-02-24 15:01:04', NULL),
(429, 245, 3, 3, 2, 2, '', '2023-02-24 15:01:19', NULL),
(430, 247, 6, 3, 2, 2, '', '2023-02-24 15:01:31', NULL),
(431, 248, 4, 3, 2, 2, '', '2023-02-24 15:01:45', NULL),
(432, 249, 2, 3, 2, 2, '', '2023-02-24 15:01:59', NULL),
(434, 62, 1, 3, 2, 1, '', '2023-02-24 15:09:15', NULL),
(435, 62, 1, 3, 2, 2, '', '2023-02-24 15:09:29', NULL),
(436, 151, 12, 3, 2, 1, '', '2023-02-24 15:13:17', NULL),
(437, 151, 12, 3, 2, 2, '', '2023-02-24 15:13:31', NULL),
(438, 152, 3, 3, 2, 2, '', '2023-02-25 01:27:58', NULL),
(439, 165, 1, 3, 2, 2, '', '2023-02-25 01:29:38', NULL),
(440, 138, 1, 3, 2, 1, '', '2023-02-25 01:49:28', NULL),
(441, 138, 1, 3, 2, 2, '', '2023-02-25 01:49:59', NULL),
(442, 6, 4, 6, 2, 1, '', '2023-02-25 09:04:15', NULL),
(443, 38, 4, 6, 2, 1, '', '2023-02-25 09:04:29', NULL),
(444, 39, 4, 6, 2, 1, '', '2023-02-25 09:04:42', NULL),
(445, 44, 4, 6, 2, 1, '', '2023-02-25 09:04:57', NULL),
(446, 6, 4, 6, 2, 2, '', '2023-02-25 09:05:13', NULL),
(447, 38, 4, 6, 2, 2, '', '2023-02-25 09:05:24', NULL),
(448, 39, 4, 6, 2, 2, '', '2023-02-25 09:05:35', NULL),
(449, 44, 4, 6, 2, 2, '', '2023-02-25 09:05:49', NULL),
(450, 38, 1, 6, 2, 3, 'Huỷ kệ xuất 10 cái lẻ ', '2023-02-25 10:14:25', NULL),
(451, 40, 10, 6, 2, 1, '', '2023-02-25 10:14:57', NULL),
(453, 40, 10, 6, 2, 2, '', '2023-02-25 10:15:57', NULL),
(454, 2, 4, 3, 1, 1, '', '2023-02-25 14:29:44', NULL),
(455, 3, 2, 3, 1, 1, '', '2023-02-25 14:29:54', NULL),
(456, 4, 4, 3, 1, 1, '', '2023-02-25 14:30:13', NULL),
(457, 5, 7, 3, 1, 1, '', '2023-02-25 14:30:28', NULL),
(458, 6, 6, 3, 1, 1, '', '2023-02-25 14:31:15', NULL),
(459, 7, 7, 3, 1, 1, '', '2023-02-25 14:31:36', NULL),
(460, 8, 18, 3, 1, 1, '', '2023-02-25 14:34:10', NULL),
(461, 9, 7, 3, 1, 1, '', '2023-02-25 14:34:32', NULL),
(462, 12, 19, 3, 1, 1, '', '2023-02-25 14:34:46', NULL),
(463, 14, 14, 3, 1, 1, '', '2023-02-25 14:44:02', NULL),
(464, 15, 7, 3, 1, 1, '', '2023-02-25 14:44:26', NULL),
(465, 16, 2, 3, 1, 1, '', '2023-02-25 14:44:58', NULL),
(466, 19, 5, 3, 1, 1, '', '2023-02-25 14:46:09', NULL),
(467, 20, 17, 3, 1, 1, '', '2023-02-25 14:46:32', NULL),
(468, 21, 2, 3, 1, 1, '', '2023-02-25 14:46:46', NULL),
(469, 22, 12, 3, 1, 1, '', '2023-02-25 14:47:04', NULL),
(470, 23, 18, 3, 1, 1, '', '2023-02-25 14:47:23', NULL),
(471, 24, 124, 3, 1, 1, '', '2023-02-25 14:47:50', NULL),
(472, 25, 14, 3, 1, 1, '', '2023-02-25 14:48:03', NULL),
(473, 29, 80, 3, 1, 1, '', '2023-02-25 14:48:46', '2023-02-26 03:19:48'),
(474, 30, 4, 3, 1, 1, '', '2023-02-25 14:49:01', NULL),
(475, 33, 20, 3, 1, 1, '', '2023-02-25 14:49:20', NULL),
(476, 34, 1, 3, 1, 1, '', '2023-02-25 14:50:12', NULL),
(477, 37, 9, 3, 1, 1, '', '2023-02-25 14:50:39', NULL),
(478, 38, 11, 3, 1, 1, '', '2023-02-25 14:50:53', NULL),
(479, 39, 4, 3, 1, 1, '', '2023-02-25 14:51:38', NULL),
(480, 40, 10, 3, 1, 1, '', '2023-02-25 14:52:52', NULL),
(481, 42, 10, 3, 1, 1, '', '2023-02-25 14:53:09', NULL),
(482, 43, 4, 3, 1, 1, '', '2023-02-25 14:53:34', NULL),
(483, 44, 7, 3, 1, 1, '', '2023-02-25 14:53:49', NULL),
(484, 45, 3, 3, 1, 1, '', '2023-02-25 14:54:26', NULL),
(485, 46, 4, 3, 1, 1, '', '2023-02-25 14:54:43', NULL),
(486, 47, 5, 3, 1, 1, '', '2023-02-25 14:55:01', NULL),
(487, 49, 10, 3, 1, 1, '', '2023-02-25 14:55:42', NULL),
(488, 50, 9, 3, 1, 1, '', '2023-02-25 14:55:58', NULL),
(489, 52, 1, 3, 1, 1, '', '2023-02-26 01:55:02', NULL),
(490, 53, 9, 3, 1, 1, '', '2023-02-26 01:55:40', NULL),
(491, 54, 19, 3, 1, 1, '', '2023-02-26 01:56:27', NULL),
(492, 55, 4, 3, 1, 1, '', '2023-02-26 01:56:42', NULL),
(493, 56, 4, 3, 1, 1, '', '2023-02-26 01:57:04', NULL),
(494, 57, 12, 3, 1, 1, '', '2023-02-26 01:57:21', NULL),
(495, 58, 7, 3, 1, 1, '', '2023-02-26 01:57:44', NULL),
(496, 59, 3, 3, 1, 1, '', '2023-02-26 01:57:58', NULL),
(497, 60, 1, 3, 1, 1, '', '2023-02-26 01:58:08', NULL),
(498, 61, 2, 3, 1, 1, '', '2023-02-26 01:58:21', NULL),
(499, 62, 1, 3, 1, 1, '', '2023-02-26 01:58:33', NULL),
(500, 63, 7, 3, 1, 1, '', '2023-02-26 01:58:46', NULL),
(501, 64, 1, 3, 1, 1, '', '2023-02-26 01:58:59', NULL),
(502, 65, 43, 3, 1, 1, '', '2023-02-26 01:59:29', NULL),
(503, 69, 2, 3, 1, 1, '', '2023-02-26 01:59:46', NULL),
(504, 70, 9, 3, 1, 1, '', '2023-02-26 02:00:31', NULL),
(505, 71, 6, 3, 1, 1, '', '2023-02-26 02:01:09', NULL),
(506, 72, 2, 3, 1, 1, '', '2023-02-26 02:01:20', NULL),
(507, 73, 2, 3, 1, 1, '', '2023-02-26 02:01:36', NULL),
(508, 74, 21, 3, 1, 1, '', '2023-02-26 02:01:54', NULL),
(509, 75, 31, 3, 1, 1, '', '2023-02-26 02:02:12', NULL),
(510, 76, 10, 3, 1, 1, '', '2023-02-26 02:02:28', NULL),
(511, 77, 6, 3, 1, 1, '', '2023-02-26 02:03:08', NULL),
(512, 79, 2, 3, 1, 1, '', '2023-02-26 02:03:34', NULL),
(513, 80, 40, 3, 1, 1, '', '2023-02-26 02:03:47', NULL),
(514, 81, 1, 3, 1, 1, '', '2023-02-26 02:04:11', NULL),
(515, 82, 1, 3, 1, 1, '', '2023-02-26 02:04:23', NULL),
(516, 83, 3, 3, 1, 1, '', '2023-02-26 02:04:35', NULL),
(517, 85, 2, 3, 1, 1, '', '2023-02-26 02:04:44', NULL),
(518, 86, 7, 3, 1, 1, '', '2023-02-26 02:05:01', NULL),
(519, 87, 3, 3, 1, 1, '', '2023-02-26 02:05:11', NULL),
(520, 88, 11, 3, 1, 1, '', '2023-02-26 02:05:33', NULL),
(521, 89, 3, 3, 1, 1, '', '2023-02-26 02:05:50', NULL),
(522, 92, 14, 3, 1, 1, '', '2023-02-26 02:06:06', NULL),
(523, 93, 22, 3, 1, 1, '', '2023-02-26 02:06:20', NULL),
(524, 96, 5, 3, 1, 1, '', '2023-02-26 02:06:36', NULL),
(525, 98, 2, 3, 1, 1, '', '2023-02-26 02:07:01', NULL),
(526, 99, 2, 3, 1, 1, '', '2023-02-26 02:07:18', NULL),
(527, 100, 2, 3, 1, 1, '', '2023-02-26 02:07:50', NULL),
(528, 101, 4, 3, 1, 1, '', '2023-02-26 02:10:51', NULL),
(529, 102, 3, 3, 1, 1, '', '2023-02-26 02:11:04', NULL),
(530, 105, 1, 3, 1, 1, '', '2023-02-26 02:11:19', NULL),
(531, 106, 5, 3, 1, 1, '', '2023-02-26 02:11:40', NULL),
(532, 108, 3, 3, 1, 1, '', '2023-02-26 02:11:51', NULL),
(533, 111, 11, 3, 1, 1, '', '2023-02-26 02:12:04', NULL),
(534, 112, 3, 3, 1, 1, '', '2023-02-26 02:12:15', NULL),
(535, 132, 5, 3, 1, 1, '', '2023-02-26 02:22:42', NULL),
(536, 117, 1, 3, 1, 1, '', '2023-02-26 02:22:57', NULL),
(537, 120, 2, 3, 1, 1, '', '2023-02-26 02:23:12', NULL),
(538, 121, 3, 3, 1, 1, '', '2023-02-26 02:23:31', NULL),
(539, 123, 2, 3, 1, 1, '', '2023-02-26 02:23:56', NULL),
(540, 124, 1, 3, 1, 1, '', '2023-02-26 02:24:12', NULL),
(541, 125, 1, 3, 1, 1, '', '2023-02-26 02:24:27', NULL),
(542, 127, 1, 3, 1, 1, '', '2023-02-26 02:24:55', NULL),
(543, 131, 1, 3, 1, 1, '', '2023-02-26 02:25:20', NULL),
(544, 135, 3, 3, 1, 1, '', '2023-02-26 02:25:44', NULL),
(545, 137, 1, 3, 1, 1, '', '2023-02-26 02:25:58', NULL),
(546, 138, 2, 3, 1, 1, '', '2023-02-26 02:26:10', NULL),
(547, 141, 1, 3, 1, 1, '', '2023-02-26 02:26:25', NULL),
(548, 142, 6, 3, 1, 1, '', '2023-02-26 02:33:49', NULL),
(549, 146, 1, 3, 1, 1, '', '2023-02-26 02:34:15', NULL),
(550, 147, 1, 3, 1, 1, '', '2023-02-26 02:34:30', NULL),
(551, 149, 1, 3, 1, 1, '', '2023-02-26 02:35:02', NULL),
(552, 150, 5, 3, 1, 1, '', '2023-02-26 02:35:17', NULL),
(553, 151, 9, 3, 1, 1, '', '2023-02-26 02:35:37', NULL),
(554, 152, 4, 3, 1, 1, '', '2023-02-26 02:35:48', NULL),
(555, 154, 4, 3, 1, 1, '', '2023-02-26 02:36:06', NULL),
(556, 155, 2, 3, 1, 1, '', '2023-02-26 02:36:23', NULL),
(557, 157, 7, 3, 1, 1, '', '2023-02-26 02:37:01', NULL),
(558, 158, 2, 3, 1, 1, '', '2023-02-26 02:37:13', NULL),
(559, 159, 3, 3, 1, 1, '', '2023-02-26 02:37:27', NULL),
(560, 160, 27, 3, 1, 1, '', '2023-02-26 02:37:41', NULL),
(561, 162, 8, 3, 1, 1, '', '2023-02-26 02:37:57', NULL),
(562, 163, 4, 3, 1, 1, '', '2023-02-26 02:38:33', NULL),
(563, 164, 1, 3, 1, 1, '', '2023-02-26 02:38:52', NULL),
(564, 165, 3, 3, 1, 1, '', '2023-02-26 02:40:07', NULL),
(565, 166, 7, 3, 1, 1, '', '2023-02-26 02:40:24', NULL),
(566, 167, 2, 3, 1, 1, '', '2023-02-26 02:40:43', NULL),
(567, 171, 15, 3, 1, 1, '', '2023-02-26 02:41:01', NULL),
(568, 172, 2, 3, 1, 1, '', '2023-02-26 02:41:19', NULL),
(569, 173, 49, 3, 1, 1, '', '2023-02-26 02:42:03', NULL),
(570, 174, 14, 3, 1, 1, '', '2023-02-26 02:42:14', NULL),
(571, 176, 2, 3, 1, 1, '', '2023-02-26 02:42:24', NULL),
(572, 177, 1, 3, 1, 1, '', '2023-02-26 02:42:47', NULL),
(573, 178, 2, 3, 1, 1, '', '2023-02-26 02:42:59', NULL),
(574, 179, 1, 3, 1, 1, '', '2023-02-26 02:43:11', NULL),
(575, 181, 1, 3, 1, 1, '', '2023-02-26 02:43:37', NULL),
(576, 182, 10, 3, 1, 1, '', '2023-02-26 02:43:52', NULL),
(577, 185, 14, 3, 1, 1, '', '2023-02-26 02:44:30', NULL),
(578, 186, 2, 3, 1, 1, '', '2023-02-26 02:46:28', NULL),
(579, 188, 3, 3, 1, 1, '', '2023-02-26 02:47:58', NULL),
(580, 189, 1, 3, 1, 1, '', '2023-02-26 02:48:10', NULL),
(581, 190, 2, 3, 1, 1, '', '2023-02-26 02:48:24', NULL),
(582, 192, 2, 3, 1, 1, '', '2023-02-26 02:48:39', NULL),
(583, 196, 2, 3, 1, 1, '', '2023-02-26 02:48:52', NULL),
(584, 197, 2, 3, 1, 1, '', '2023-02-26 02:49:09', NULL),
(585, 199, 2, 3, 1, 1, '', '2023-02-26 02:49:20', NULL),
(586, 201, 1, 3, 1, 1, '', '2023-02-26 02:49:29', NULL),
(587, 202, 10, 3, 1, 1, '', '2023-02-26 02:49:55', NULL),
(588, 203, 3, 3, 1, 1, '', '2023-02-26 02:50:07', NULL),
(589, 204, 2, 3, 1, 1, '', '2023-02-26 02:50:18', NULL),
(590, 205, 3, 3, 1, 1, '', '2023-02-26 02:50:41', NULL),
(591, 206, 5, 3, 1, 1, '', '2023-02-26 02:50:55', NULL),
(592, 207, 10, 3, 1, 1, '', '2023-02-26 02:51:10', NULL),
(593, 208, 3, 3, 1, 1, '', '2023-02-26 02:51:24', NULL),
(594, 210, 22, 3, 1, 1, '', '2023-02-26 02:51:42', NULL),
(595, 211, 20, 3, 1, 1, '', '2023-02-26 02:54:23', NULL),
(596, 213, 10, 3, 1, 1, '', '2023-02-26 02:54:43', NULL),
(597, 215, 6, 3, 1, 1, '', '2023-02-26 02:55:01', NULL),
(598, 214, 3, 3, 1, 1, '', '2023-02-26 02:58:00', NULL),
(599, 217, 2, 3, 1, 1, '', '2023-02-26 02:58:17', NULL),
(600, 220, 4, 3, 1, 1, '', '2023-02-26 02:58:33', NULL),
(601, 221, 12, 3, 1, 1, '', '2023-02-26 02:58:48', NULL),
(602, 222, 2, 3, 1, 1, '', '2023-02-26 02:58:59', NULL),
(603, 223, 1, 3, 1, 1, '', '2023-02-26 02:59:11', NULL),
(604, 224, 1, 3, 1, 1, '', '2023-02-26 02:59:23', NULL),
(605, 225, 3, 3, 1, 1, '', '2023-02-26 02:59:32', NULL),
(606, 227, 1, 3, 1, 1, '', '2023-02-26 02:59:58', NULL),
(607, 230, 2, 3, 1, 1, '', '2023-02-26 03:00:10', NULL),
(608, 232, 1, 3, 1, 1, '', '2023-02-26 03:02:09', NULL),
(609, 233, 2, 3, 1, 1, '', '2023-02-26 03:02:24', NULL),
(610, 234, 1, 3, 1, 1, '', '2023-02-26 03:02:39', NULL),
(611, 235, 20, 3, 1, 1, '', '2023-02-26 03:02:53', NULL),
(612, 236, 3, 3, 1, 1, '', '2023-02-26 03:03:04', NULL),
(613, 237, 2, 3, 1, 1, '', '2023-02-26 03:03:17', NULL),
(614, 238, 1, 3, 1, 1, '', '2023-02-26 03:03:27', NULL),
(615, 240, 1, 3, 1, 1, '', '2023-02-26 03:03:40', NULL),
(616, 241, 1, 3, 1, 1, '', '2023-02-26 03:03:51', NULL),
(617, 245, 2, 3, 1, 1, '', '2023-02-26 03:04:13', NULL),
(618, 244, 3, 3, 1, 1, '', '2023-02-26 03:04:26', NULL),
(619, 247, 6, 3, 1, 1, '', '2023-02-26 03:04:37', NULL),
(620, 248, 6, 3, 1, 1, '', '2023-02-26 03:04:48', NULL),
(621, 249, 2, 3, 1, 1, '', '2023-02-26 03:05:00', NULL),
(622, 2, 4, 3, 1, 2, '', '2023-02-26 03:11:11', NULL),
(623, 3, 2, 3, 1, 2, '', '2023-02-26 03:11:39', NULL),
(624, 4, 3, 3, 1, 2, '', '2023-02-26 03:11:46', '2023-02-26 03:12:54'),
(625, 5, 7, 3, 1, 2, '', '2023-02-26 03:11:55', '2023-02-26 03:13:12'),
(626, 6, 4, 3, 1, 2, '', '2023-02-26 03:13:50', NULL),
(627, 7, 7, 3, 1, 2, '', '2023-02-26 03:13:58', NULL),
(628, 8, 5, 3, 1, 2, '', '2023-02-26 03:14:13', NULL),
(629, 9, 7, 3, 1, 2, '', '2023-02-26 03:14:18', NULL),
(630, 12, 4, 3, 1, 2, '', '2023-02-26 03:14:32', NULL),
(631, 14, 5, 3, 1, 2, '', '2023-02-26 03:15:12', NULL),
(632, 15, 5, 3, 1, 2, '', '2023-02-26 03:15:23', NULL),
(633, 16, 2, 3, 1, 2, '', '2023-02-26 03:15:50', NULL),
(634, 19, 5, 3, 1, 2, '', '2023-02-26 03:16:06', NULL),
(635, 20, 6, 3, 1, 2, '', '2023-02-26 03:16:27', NULL),
(636, 21, 2, 3, 1, 2, '', '2023-02-26 03:16:44', NULL),
(637, 22, 12, 3, 1, 2, '', '2023-02-26 03:16:58', NULL),
(638, 23, 8, 3, 1, 2, '', '2023-02-26 03:17:08', NULL),
(639, 24, 25, 3, 1, 2, '', '2023-02-26 03:17:24', NULL),
(640, 25, 4, 3, 1, 2, '', '2023-02-26 03:17:33', NULL),
(641, 29, 80, 3, 1, 2, '', '2023-02-26 03:18:28', NULL),
(643, 30, 4, 3, 1, 2, '', '2023-02-26 03:21:09', NULL),
(644, 34, 1, 3, 1, 2, '', '2023-02-26 03:21:34', NULL),
(645, 37, 3, 3, 1, 2, '', '2023-02-26 03:21:44', NULL),
(646, 38, 3, 3, 1, 2, '', '2023-02-26 03:21:58', NULL),
(647, 39, 4, 3, 1, 2, '', '2023-02-26 03:22:09', NULL),
(648, 40, 10, 3, 1, 2, '', '2023-02-26 03:22:21', NULL),
(649, 42, 8, 3, 1, 2, '', '2023-02-26 03:22:31', NULL),
(650, 42, 2, 3, 1, 2, '', '2023-02-26 03:22:44', NULL),
(651, 43, 4, 3, 1, 2, '', '2023-02-26 03:22:58', NULL),
(652, 44, 2, 3, 1, 2, '', '2023-02-26 03:23:08', NULL),
(653, 45, 1, 3, 1, 2, '', '2023-02-26 03:23:46', NULL),
(654, 46, 4, 3, 1, 2, '', '2023-02-26 03:24:05', NULL),
(655, 47, 5, 3, 1, 2, '', '2023-02-26 03:24:23', NULL),
(656, 49, 4, 3, 1, 2, '', '2023-02-26 03:24:37', NULL),
(657, 50, 9, 3, 1, 2, '', '2023-02-26 03:24:50', NULL),
(658, 52, 1, 3, 1, 2, '', '2023-02-26 03:25:20', NULL),
(659, 53, 4, 3, 1, 2, '', '2023-02-26 03:25:35', NULL),
(660, 54, 9, 3, 1, 2, '', '2023-02-26 03:25:50', NULL),
(661, 55, 3, 3, 1, 2, '', '2023-02-26 03:28:47', NULL),
(662, 56, 2, 3, 1, 2, '', '2023-02-26 03:29:23', NULL),
(663, 57, 3, 3, 1, 2, '', '2023-02-26 03:34:41', NULL),
(664, 58, 3, 3, 1, 2, '', '2023-02-26 03:35:04', NULL),
(665, 59, 3, 3, 1, 2, '', '2023-02-26 03:35:17', NULL),
(666, 60, 1, 3, 1, 2, '', '2023-02-26 03:35:29', NULL),
(667, 61, 2, 3, 1, 2, '', '2023-02-26 03:35:43', NULL),
(668, 62, 1, 3, 1, 2, '', '2023-02-26 03:35:50', NULL),
(669, 63, 2, 3, 1, 2, '', '2023-02-26 03:36:02', NULL),
(670, 64, 1, 3, 1, 2, '', '2023-02-26 03:36:10', NULL),
(671, 65, 18, 3, 1, 2, '', '2023-02-26 03:36:25', NULL),
(672, 69, 2, 3, 1, 2, '', '2023-02-26 03:36:34', NULL),
(673, 70, 3, 3, 1, 2, '', '2023-02-26 03:36:59', NULL),
(674, 71, 1, 3, 1, 2, '', '2023-02-26 03:37:09', NULL),
(675, 72, 2, 3, 1, 2, '', '2023-02-26 03:37:26', NULL),
(676, 73, 2, 3, 1, 2, '', '2023-02-26 03:37:44', NULL),
(677, 74, 7, 3, 1, 2, '', '2023-02-26 03:37:52', NULL),
(678, 75, 31, 3, 1, 2, '', '2023-02-26 03:38:14', NULL),
(679, 76, 3, 3, 1, 2, '', '2023-02-26 03:38:24', NULL),
(680, 77, 6, 3, 1, 2, '', '2023-02-26 03:38:52', NULL),
(681, 79, 2, 3, 1, 2, '', '2023-02-26 03:39:08', NULL),
(682, 80, 10, 3, 1, 2, '', '2023-02-26 03:39:15', NULL),
(683, 81, 1, 3, 1, 2, '', '2023-02-26 03:39:26', NULL),
(684, 82, 1, 3, 1, 2, '', '2023-02-26 03:39:32', NULL),
(685, 85, 2, 3, 1, 2, '', '2023-02-26 03:40:28', NULL),
(686, 86, 3, 3, 1, 2, '', '2023-02-26 03:40:35', NULL),
(687, 87, 1, 3, 1, 2, '', '2023-02-26 03:40:43', NULL),
(688, 88, 3, 3, 1, 2, '', '2023-02-26 03:40:53', NULL),
(689, 89, 3, 3, 1, 2, '', '2023-02-26 03:41:03', NULL),
(690, 92, 4, 3, 1, 2, '', '2023-02-26 03:41:16', NULL),
(691, 93, 6, 3, 1, 2, '', '2023-02-26 03:41:24', NULL),
(692, 96, 5, 3, 1, 2, '', '2023-02-26 03:41:35', NULL),
(693, 98, 2, 3, 1, 2, '', '2023-02-26 03:41:45', NULL),
(694, 99, 2, 3, 1, 2, '', '2023-02-26 03:41:54', NULL),
(695, 100, 1, 3, 1, 2, '', '2023-02-26 03:42:04', NULL),
(696, 101, 1, 3, 1, 2, '', '2023-02-26 03:42:11', NULL),
(697, 102, 2, 3, 1, 2, '', '2023-02-26 03:42:39', NULL),
(698, 105, 1, 3, 1, 2, '', '2023-02-26 03:42:46', NULL),
(699, 106, 2, 3, 1, 2, '', '2023-02-26 03:42:57', NULL),
(700, 108, 2, 3, 1, 2, '', '2023-02-26 03:43:04', NULL),
(701, 111, 2, 3, 1, 2, '', '2023-02-26 03:43:14', NULL),
(702, 112, 2, 3, 1, 2, '', '2023-02-26 03:43:23', NULL),
(703, 132, 3, 3, 1, 2, '', '2023-02-26 03:43:32', NULL),
(704, 117, 1, 3, 1, 2, '', '2023-02-26 03:45:56', NULL),
(705, 119, 1, 3, 1, 2, '', '2023-02-26 03:46:06', NULL),
(706, 120, 2, 3, 1, 2, '', '2023-02-26 03:46:14', NULL),
(707, 121, 2, 3, 1, 2, '', '2023-02-26 03:46:23', NULL),
(708, 123, 1, 3, 1, 2, '', '2023-02-26 03:46:39', NULL),
(709, 124, 1, 3, 1, 2, '', '2023-02-26 03:46:48', NULL),
(710, 125, 1, 3, 1, 2, '', '2023-02-26 03:46:57', NULL),
(711, 127, 1, 3, 1, 2, '', '2023-02-26 03:48:05', NULL),
(712, 131, 1, 3, 1, 2, '', '2023-02-26 03:50:00', NULL),
(713, 135, 1, 3, 1, 2, '', '2023-02-26 03:50:11', NULL),
(714, 138, 1, 3, 1, 2, '', '2023-02-26 03:50:22', NULL),
(715, 142, 4, 3, 1, 2, '', '2023-02-26 03:50:31', NULL),
(716, 146, 1, 3, 1, 2, '', '2023-02-26 03:50:44', NULL),
(717, 147, 1, 3, 1, 2, '', '2023-02-26 03:50:53', NULL),
(718, 149, 1, 3, 1, 2, '', '2023-02-26 03:51:02', NULL),
(719, 150, 5, 3, 1, 2, '', '2023-02-26 03:51:09', NULL),
(720, 151, 7, 3, 1, 2, '', '2023-02-26 03:51:21', NULL),
(721, 152, 2, 3, 1, 2, '', '2023-02-26 03:53:06', NULL),
(722, 154, 4, 3, 1, 2, '', '2023-02-26 03:53:42', NULL),
(723, 155, 2, 3, 1, 2, '', '2023-02-26 03:53:55', NULL),
(724, 157, 2, 3, 1, 2, '', '2023-02-26 03:54:20', NULL),
(725, 158, 2, 3, 1, 2, '', '2023-02-26 03:54:31', NULL),
(726, 159, 3, 3, 1, 2, '', '2023-02-26 03:54:45', NULL),
(727, 160, 10, 3, 1, 2, '', '2023-02-26 03:54:54', NULL),
(728, 162, 3, 3, 1, 2, '', '2023-02-26 03:55:11', NULL),
(729, 163, 1, 3, 1, 2, '', '2023-02-26 03:55:26', NULL),
(730, 164, 1, 3, 1, 2, '', '2023-02-26 03:55:57', NULL),
(731, 165, 2, 3, 1, 2, '', '2023-02-26 03:56:13', NULL),
(732, 166, 2, 3, 1, 2, '', '2023-02-26 03:56:29', NULL),
(733, 167, 2, 3, 1, 2, '', '2023-02-26 03:56:43', NULL),
(734, 171, 9, 3, 1, 2, '', '2023-02-26 03:56:55', NULL),
(735, 172, 2, 3, 1, 2, '', '2023-02-26 03:57:12', NULL),
(736, 173, 15, 3, 1, 2, '', '2023-02-26 03:57:31', NULL),
(737, 174, 2, 3, 1, 2, '', '2023-02-26 03:57:39', NULL),
(738, 176, 2, 3, 1, 2, '', '2023-02-26 03:57:49', NULL),
(739, 177, 1, 3, 1, 2, '', '2023-02-26 03:58:06', NULL),
(740, 178, 2, 3, 1, 2, '', '2023-02-26 03:58:14', NULL),
(741, 179, 1, 3, 1, 2, '', '2023-02-26 03:58:26', NULL),
(742, 181, 1, 3, 1, 2, '', '2023-02-26 03:58:45', NULL),
(743, 182, 5, 3, 1, 2, '', '2023-02-26 03:58:57', NULL),
(744, 185, 6, 3, 1, 2, '', '2023-02-26 03:59:10', NULL),
(745, 186, 2, 3, 1, 2, '', '2023-02-26 03:59:21', NULL),
(746, 188, 3, 3, 1, 2, '', '2023-02-26 03:59:30', NULL),
(747, 189, 1, 3, 1, 2, '', '2023-02-26 03:59:49', NULL),
(748, 190, 2, 3, 1, 2, '', '2023-02-26 04:00:15', NULL),
(749, 192, 2, 3, 1, 2, '', '2023-02-26 04:00:24', NULL),
(750, 196, 2, 3, 1, 2, '', '2023-02-26 04:00:36', NULL),
(751, 197, 1, 3, 1, 2, '', '2023-02-26 04:00:49', NULL),
(752, 199, 2, 3, 1, 2, '', '2023-02-26 04:01:02', NULL),
(753, 201, 1, 3, 1, 2, '', '2023-02-26 04:01:10', NULL),
(754, 202, 1, 3, 1, 2, '', '2023-02-26 04:01:49', NULL),
(755, 203, 2, 3, 1, 2, '', '2023-02-26 04:02:01', NULL),
(756, 204, 1, 3, 1, 2, '', '2023-02-26 04:02:08', NULL),
(757, 205, 3, 3, 1, 2, '', '2023-02-26 04:02:18', NULL),
(758, 206, 2, 3, 1, 2, '', '2023-02-26 04:03:07', NULL),
(759, 207, 10, 3, 1, 2, '', '2023-02-26 04:03:45', NULL),
(760, 208, 3, 3, 1, 2, '', '2023-02-26 04:03:55', NULL),
(761, 210, 12, 3, 1, 2, '', '2023-02-26 04:04:05', NULL),
(762, 211, 8, 3, 1, 2, '', '2023-02-26 04:04:17', NULL),
(763, 213, 5, 3, 1, 2, '', '2023-02-26 04:04:33', NULL),
(764, 214, 3, 3, 1, 2, '', '2023-02-26 04:04:44', NULL),
(765, 215, 2, 3, 1, 2, '', '2023-02-26 04:05:06', NULL),
(766, 217, 2, 3, 1, 2, '', '2023-02-26 04:05:18', NULL),
(767, 220, 2, 3, 1, 2, '', '2023-02-26 04:05:30', NULL),
(768, 221, 2, 3, 1, 2, '', '2023-02-26 04:05:38', NULL),
(769, 222, 2, 3, 1, 2, '', '2023-02-26 04:05:54', NULL),
(770, 223, 1, 3, 1, 2, '', '2023-02-26 04:06:06', NULL),
(771, 224, 1, 3, 1, 2, '', '2023-02-26 04:06:12', NULL),
(772, 225, 3, 3, 1, 2, '', '2023-02-26 04:06:19', NULL),
(773, 227, 1, 3, 1, 2, '', '2023-02-26 04:06:35', NULL),
(774, 230, 1, 3, 1, 2, '', '2023-02-26 04:06:43', NULL),
(775, 232, 1, 3, 1, 2, '', '2023-02-26 04:06:54', NULL),
(776, 233, 2, 3, 1, 2, '', '2023-02-26 04:07:35', NULL),
(777, 234, 1, 3, 1, 2, '', '2023-02-26 04:07:49', NULL),
(778, 235, 6, 3, 1, 2, '', '2023-02-26 04:08:00', NULL),
(779, 236, 3, 3, 1, 2, '', '2023-02-26 04:08:13', NULL),
(780, 237, 2, 3, 1, 2, '', '2023-02-26 04:08:29', NULL),
(781, 238, 1, 3, 1, 2, '', '2023-02-26 04:08:41', NULL),
(782, 240, 1, 3, 1, 2, '', '2023-02-26 04:09:02', NULL),
(783, 241, 1, 3, 1, 2, '', '2023-02-26 04:09:10', NULL),
(784, 244, 3, 3, 1, 2, '', '2023-02-26 04:09:29', NULL),
(785, 245, 2, 3, 1, 2, '', '2023-02-26 04:09:38', NULL),
(786, 247, 6, 3, 1, 2, '', '2023-02-26 04:11:35', NULL),
(787, 248, 3, 3, 1, 2, '', '2023-02-26 04:11:47', NULL),
(788, 249, 2, 3, 1, 2, '', '2023-02-26 04:11:57', NULL),
(789, 119, 1, 3, 1, 1, '', '2023-02-26 04:16:52', NULL),
(790, 33, 4, 3, 1, 2, '', '2023-02-26 04:21:30', NULL),
(791, 83, 3, 3, 1, 2, '', '2023-02-26 04:31:07', NULL),
(792, 137, 1, 3, 1, 2, '', '2023-02-26 04:37:23', NULL),
(793, 141, 1, 3, 1, 2, '', '2023-02-26 04:38:23', NULL),
(794, 87, 2, 3, 1, 2, '', '2023-02-26 12:30:39', NULL),
(795, 92, 5, 3, 1, 2, '', '2023-02-26 12:30:50', NULL),
(796, 88, 4, 3, 1, 2, '', '2023-02-26 12:31:02', NULL),
(797, 74, 6, 3, 1, 2, '', '2023-02-26 12:31:13', NULL),
(798, 4, 1, 3, 1, 2, '', '2023-02-26 12:31:26', NULL),
(799, 8, 2, 3, 1, 2, '', '2023-02-26 12:31:35', NULL),
(800, 8, 2, 3, 1, 3, 'xuất lên cs2', '2023-02-26 12:31:59', NULL),
(801, 8, 6, 6, 2, 1, '', '2023-02-26 12:38:05', NULL),
(802, 8, 6, 6, 2, 2, '', '2023-02-26 12:38:21', NULL),
(803, 138, 1, 3, 1, 2, '', '2023-02-27 02:00:45', NULL),
(804, 213, 3, 3, 1, 2, '', '2023-02-27 03:20:22', NULL),
(805, 71, 3, 3, 1, 2, '', '2023-02-27 03:20:38', NULL),
(806, 92, 4, 3, 1, 2, '', '2023-02-27 03:20:50', NULL),
(807, 174, 5, 3, 1, 2, '', '2023-02-27 03:21:01', NULL),
(808, 171, 6, 3, 1, 2, '', '2023-02-27 03:21:14', NULL),
(809, 54, 4, 3, 1, 2, '', '2023-02-27 03:21:34', NULL),
(810, 111, 2, 3, 1, 2, '', '2023-02-27 03:21:45', NULL),
(811, 112, 1, 3, 1, 2, '', '2023-02-27 03:22:09', NULL),
(812, 132, 1, 3, 1, 2, '', '2023-02-27 03:22:21', NULL),
(813, 24, 29, 3, 1, 2, '', '2023-02-27 03:22:29', NULL),
(814, 123, 1, 3, 1, 2, '', '2023-02-27 03:23:02', NULL),
(815, 76, 3, 3, 1, 2, '', '2023-02-27 03:23:14', NULL),
(816, 244, 2, 3, 1, 1, '', '2023-02-27 03:23:45', NULL),
(817, 244, 2, 3, 1, 2, '', '2023-02-27 03:24:16', NULL),
(818, 213, 3, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:25:40', NULL),
(819, 24, 29, 6, 2, 1, '', '2023-02-27 03:25:56', NULL),
(820, 71, 3, 3, 1, 3, 'xuất lên cs2\r\n', '2023-02-27 03:25:59', NULL),
(821, 213, 3, 6, 2, 1, '', '2023-02-27 03:26:18', NULL),
(822, 92, 4, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:26:22', NULL),
(823, 12, 4, 6, 2, 1, '', '2023-02-27 03:26:34', NULL),
(824, 174, 5, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:26:42', NULL),
(825, 92, 4, 6, 2, 1, '', '2023-02-27 03:26:53', NULL),
(826, 171, 6, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:27:04', NULL),
(827, 76, 3, 6, 2, 1, '', '2023-02-27 03:27:04', NULL),
(828, 54, 4, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:27:20', NULL),
(829, 54, 4, 6, 2, 1, '', '2023-02-27 03:27:24', NULL),
(830, 111, 2, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:27:41', NULL),
(831, 71, 3, 6, 2, 1, '', '2023-02-27 03:27:51', NULL),
(832, 112, 1, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:27:57', NULL),
(833, 132, 1, 3, 1, 3, 'xuất len cs2', '2023-02-27 03:28:14', NULL),
(834, 123, 1, 6, 2, 1, '', '2023-02-27 03:28:32', NULL),
(835, 24, 29, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:28:34', NULL),
(836, 123, 1, 3, 1, 3, 'xuất lên cs2\r\n', '2023-02-27 03:28:53', NULL),
(837, 112, 1, 6, 2, 1, '', '2023-02-27 03:28:56', NULL),
(839, 76, 3, 3, 1, 3, 'xuất lên cs2', '2023-02-27 03:29:09', NULL),
(841, 174, 5, 6, 2, 1, '', '2023-02-27 03:30:09', NULL),
(843, 171, 6, 6, 2, 1, '', '2023-02-27 03:33:30', NULL),
(844, 24, 29, 6, 2, 2, '', '2023-02-27 03:34:30', NULL),
(845, 213, 3, 6, 2, 2, '', '2023-02-27 03:34:47', NULL),
(846, 12, 4, 6, 2, 2, '', '2023-02-27 03:35:11', NULL),
(847, 92, 4, 6, 2, 2, '', '2023-02-27 03:35:25', NULL),
(848, 76, 3, 6, 2, 2, '', '2023-02-27 03:35:38', NULL),
(849, 54, 4, 6, 2, 2, '', '2023-02-27 03:35:49', NULL),
(850, 71, 3, 6, 2, 2, '', '2023-02-27 03:36:03', NULL),
(851, 123, 1, 6, 2, 2, '', '2023-02-27 03:36:28', NULL),
(852, 112, 1, 6, 2, 2, '', '2023-02-27 03:36:39', NULL),
(853, 111, 2, 6, 2, 2, '', '2023-02-27 03:36:45', NULL),
(854, 132, 1, 6, 2, 2, '', '2023-02-27 03:37:00', NULL),
(855, 174, 5, 6, 2, 2, '', '2023-02-27 03:37:12', NULL),
(856, 171, 6, 6, 2, 2, '', '2023-02-27 03:37:21', NULL),
(857, 44, 5, 3, 1, 2, '', '2023-02-27 06:25:26', NULL),
(858, 6, 2, 3, 1, 2, '', '2023-02-27 06:26:35', NULL),
(859, 38, 4, 3, 1, 2, '', '2023-02-27 06:26:48', NULL),
(860, 37, 3, 3, 1, 2, '', '2023-02-27 06:27:02', NULL),
(861, 174, 5, 3, 1, 2, '', '2023-02-27 06:27:15', NULL),
(862, 142, 2, 3, 1, 2, '', '2023-02-27 06:27:25', NULL),
(863, 24, 30, 3, 1, 2, '', '2023-02-27 06:27:35', NULL),
(864, 203, 1, 6, 2, 1, '', '2023-02-28 06:26:31', NULL),
(865, 106, 1, 6, 2, 1, '', '2023-02-28 06:28:10', NULL),
(866, 203, 1, 6, 2, 2, '', '2023-02-28 06:29:39', NULL),
(867, 106, 1, 6, 2, 2, '', '2023-02-28 06:29:56', NULL),
(868, 203, 1, 3, 1, 2, '', '2023-02-28 13:27:15', NULL),
(869, 106, 1, 3, 1, 2, '', '2023-02-28 13:27:36', NULL),
(871, 203, 1, 3, 1, 3, 'xuất lên cs2', '2023-02-28 13:29:23', NULL),
(872, 106, 1, 3, 1, 3, 'xuất lên cs2', '2023-02-28 13:29:39', NULL),
(873, 89, 3, 4, 2, 3, 'Chuyển xuống cs1', '2023-03-01 14:47:03', NULL),
(874, 23, 10, 3, 1, 2, '', '2023-03-02 14:46:58', NULL),
(876, 4, 33, 2, 2, 1, 'xxxxxx', '2023-05-30 04:32:30', NULL),
(877, 6, 222, 2, 3, 1, 'xxx', '2023-05-30 04:32:39', NULL),
(878, 2, 44, 2, 1, 1, 'xxx', '2023-05-30 04:33:58', NULL),
(879, 4, 44, 2, 2, 1, 'abcd', '2023-05-30 04:38:19', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_act`
--
ALTER TABLE `tbl_act`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_classify`
--
ALTER TABLE `tbl_classify`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_from_where`
--
ALTER TABLE `tbl_from_where`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_payment_status`
--
ALTER TABLE `tbl_payment_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_product`
--
ALTER TABLE `tbl_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_classify` (`id_classify`);

--
-- Indexes for table `tbl_sale`
--
ALTER TABLE `tbl_sale`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_sell_manage`
--
ALTER TABLE `tbl_sell_manage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_brand` (`id_brand`),
  ADD KEY `id_from_where` (`id_from_where`),
  ADD KEY `id_payment_status` (`id_payment_status`),
  ADD KEY `id_product` (`id_product`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_user_sell` (`id_user_sell`);

--
-- Indexes for table `tbl_timekeeping`
--
ALTER TABLE `tbl_timekeeping`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_brand` (`id_brand`);

--
-- Indexes for table `tbl_timekepping_story`
--
ALTER TABLE `tbl_timekepping_story`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Id_timekeping` (`Id_timekeping`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `tbl_unit`
--
ALTER TABLE `tbl_unit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_branch` (`id_brand`);

--
-- Indexes for table `tbl_warehouse`
--
ALTER TABLE `tbl_warehouse`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_act` (`id_act`),
  ADD KEY `id_brand` (`id_brand`),
  ADD KEY `id_product` (`id_product`),
  ADD KEY `id_user` (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_act`
--
ALTER TABLE `tbl_act`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_classify`
--
ALTER TABLE `tbl_classify`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_from_where`
--
ALTER TABLE `tbl_from_where`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_payment_status`
--
ALTER TABLE `tbl_payment_status`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_product`
--
ALTER TABLE `tbl_product`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=251;

--
-- AUTO_INCREMENT for table `tbl_sale`
--
ALTER TABLE `tbl_sale`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_sell_manage`
--
ALTER TABLE `tbl_sell_manage`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=204;

--
-- AUTO_INCREMENT for table `tbl_timekeeping`
--
ALTER TABLE `tbl_timekeeping`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `tbl_timekepping_story`
--
ALTER TABLE `tbl_timekepping_story`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_unit`
--
ALTER TABLE `tbl_unit`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_warehouse`
--
ALTER TABLE `tbl_warehouse`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=882;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_product`
--
ALTER TABLE `tbl_product`
  ADD CONSTRAINT `tbl_product_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id`),
  ADD CONSTRAINT `tbl_product_ibfk_2` FOREIGN KEY (`id_classify`) REFERENCES `tbl_classify` (`id`);

--
-- Constraints for table `tbl_sell_manage`
--
ALTER TABLE `tbl_sell_manage`
  ADD CONSTRAINT `tbl_sell_manage_ibfk_1` FOREIGN KEY (`id_brand`) REFERENCES `tbl_brand` (`id`),
  ADD CONSTRAINT `tbl_sell_manage_ibfk_2` FOREIGN KEY (`id_from_where`) REFERENCES `tbl_from_where` (`id`),
  ADD CONSTRAINT `tbl_sell_manage_ibfk_3` FOREIGN KEY (`id_payment_status`) REFERENCES `tbl_payment_status` (`id`),
  ADD CONSTRAINT `tbl_sell_manage_ibfk_4` FOREIGN KEY (`id_product`) REFERENCES `tbl_product` (`id`),
  ADD CONSTRAINT `tbl_sell_manage_ibfk_5` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id`),
  ADD CONSTRAINT `tbl_sell_manage_ibfk_6` FOREIGN KEY (`id_user_sell`) REFERENCES `tbl_user` (`id`);

--
-- Constraints for table `tbl_timekeeping`
--
ALTER TABLE `tbl_timekeeping`
  ADD CONSTRAINT `tbl_timekeeping_ibfk_2` FOREIGN KEY (`id_brand`) REFERENCES `tbl_brand` (`id`);

--
-- Constraints for table `tbl_timekepping_story`
--
ALTER TABLE `tbl_timekepping_story`
  ADD CONSTRAINT `tbl_timekepping_story_ibfk_1` FOREIGN KEY (`Id_timekeping`) REFERENCES `tbl_timekeeping` (`id`),
  ADD CONSTRAINT `tbl_timekepping_story_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id`);

--
-- Constraints for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD CONSTRAINT `tbl_user_ibfk_1` FOREIGN KEY (`id_brand`) REFERENCES `tbl_brand` (`id`);

--
-- Constraints for table `tbl_warehouse`
--
ALTER TABLE `tbl_warehouse`
  ADD CONSTRAINT `tbl_warehouse_ibfk_1` FOREIGN KEY (`id_act`) REFERENCES `tbl_act` (`id`),
  ADD CONSTRAINT `tbl_warehouse_ibfk_2` FOREIGN KEY (`id_brand`) REFERENCES `tbl_brand` (`id`),
  ADD CONSTRAINT `tbl_warehouse_ibfk_3` FOREIGN KEY (`id_product`) REFERENCES `tbl_product` (`id`),
  ADD CONSTRAINT `tbl_warehouse_ibfk_4` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
