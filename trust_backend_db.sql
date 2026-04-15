-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 188.166.212.203:3306
-- Generation Time: Sep 01, 2025 at 06:58 AM
-- Server version: 8.0.43-0ubuntu0.22.04.1
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `trust_backend_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_notification`
--

DROP TABLE IF EXISTS `admin_notification`;
CREATE TABLE IF NOT EXISTS `admin_notification` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `type` enum('subscription','security','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'other',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `notification_for` enum('superadmin','admin','user') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'superadmin',
  `adminId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_notification`
--

INSERT INTO `admin_notification` (`id`, `title`, `message`, `type`, `is_read`, `created_at`, `notification_for`, `adminId`) VALUES
(1, 'New Subscription.', 'You have a new subscription.', 'subscription', 0, '2025-08-21 10:21:56', 'superadmin', NULL),
(2, 'New Subscription.', 'You have a new subscription.', 'subscription', 0, '2025-08-26 03:56:06', 'superadmin', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bank_details`
--

DROP TABLE IF EXISTS `bank_details`;
CREATE TABLE IF NOT EXISTS `bank_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userid` int NOT NULL,
  `full_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `routing_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_statements`
--

DROP TABLE IF EXISTS `bank_statements`;
CREATE TABLE IF NOT EXISTS `bank_statements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bank_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `account_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `statement_period` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `statement_period_start` date DEFAULT NULL,
  `statement_period_end` date DEFAULT NULL,
  `ending_balance` decimal(15,2) DEFAULT NULL,
  `account_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `upload_document` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `account_start_date` date DEFAULT NULL,
  `account_end_date` date DEFAULT NULL,
  `account_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `interest_rate` decimal(5,2) DEFAULT NULL,
  `client_id` int NOT NULL,
  `userId` int NOT NULL,
  `adminId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bank_statements`
--

INSERT INTO `bank_statements` (`id`, `date`, `user_name`, `bank_name`, `account_number`, `statement_period`, `statement_period_start`, `statement_period_end`, `ending_balance`, `account_details`, `upload_document`, `created_at`, `updated_at`, `account_start_date`, `account_end_date`, `account_description`, `interest_rate`, `client_id`, `userId`, `adminId`) VALUES
(12, '2025-08-28', 'Sinjan Chakraborty', 'JPMorgan Chase Bank', '778901000056341009', '2023-12-31_2024-02-01', '2023-12-31', '2024-02-01', 269791.88, 'California', 'src/uploads/1756388030112-231266753.pdf', '2025-08-28 13:34:03', '2025-08-28 13:34:03', '2023-12-31', '2024-02-01', NULL, 6.50, 2, 11, 7);

-- --------------------------------------------------------

--
-- Table structure for table `bank_transactions`
--

DROP TABLE IF EXISTS `bank_transactions`;
CREATE TABLE IF NOT EXISTS `bank_transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bank_statement_id` int NOT NULL,
  `date` date NOT NULL,
  `payee_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cheque_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `deposit_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `disbursement_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `daily_balance` int NOT NULL DEFAULT '0',
  `reconciled_to_journal` tinyint(1) NOT NULL DEFAULT '0',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=237 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_transactions`
--

INSERT INTO `bank_transactions` (`id`, `bank_statement_id`, `date`, `payee_name`, `transaction_method`, `cheque_number`, `purpose`, `deposit_amount`, `disbursement_amount`, `daily_balance`, `reconciled_to_journal`, `notes`, `adminId`, `userId`) VALUES
(236, 12, '2024-02-02', NULL, 'Electronic Transfer', NULL, 'Interest Payment', 597.40, 0.00, 0, 0, NULL, 7, 11),
(235, 12, '2024-02-02', NULL, 'Electronic Transfer', NULL, 'Ck% Payments Ck Payme SH-O4ACU1DE647 CCD ID 1800948568', 3000.00, 0.00, 0, 0, NULL, 7, 11),
(234, 12, '2024-01-31', NULL, 'Check', '1659', 'Check payment', 0.00, 4500.00, 0, 0, NULL, 7, 11),
(233, 12, '2024-01-28', NULL, 'Check', '1658', 'Check payment', 0.00, 2000.00, 0, 0, NULL, 7, 11),
(232, 12, '2024-01-27', NULL, 'Check', '1657', 'Check payment', 0.00, 2048.65, 0, 0, NULL, 7, 11),
(231, 12, '2024-01-26', NULL, 'Check', '1656', 'Check payment', 0.00, 4040.00, 0, 0, NULL, 7, 11),
(230, 12, '2024-01-26', NULL, 'Check', '1655', 'Check payment', 0.00, 8000.00, 0, 0, NULL, 7, 11),
(228, 12, '2024-01-25', NULL, 'Check', '1654', 'Check payment', 0.00, 7500.00, 0, 0, NULL, 7, 11),
(229, 12, '2024-01-25', NULL, 'Electronic Transfer', NULL, 'Remote Online Deposit', 74571.60, 0.00, 0, 0, NULL, 7, 11),
(227, 12, '2024-01-25', NULL, 'Check', '1653', 'Check payment', 0.00, 7500.00, 0, 0, NULL, 7, 11),
(226, 12, '2024-01-24', NULL, 'Check', '1652', 'Check payment', 0.00, 7500.00, 0, 0, NULL, 7, 11),
(224, 12, '2024-01-20', NULL, 'Check', '1650', 'Check payment', 0.00, 10000.00, 0, 0, NULL, 7, 11),
(225, 12, '2024-01-21', NULL, 'Check', '1651', 'Check payment', 0.00, 7500.00, 0, 0, NULL, 7, 11),
(223, 12, '2024-01-20', NULL, 'Check', '1649', 'Check payment', 0.00, 10000.00, 0, 0, NULL, 7, 11),
(220, 12, '2024-01-19', NULL, 'Check', '1647', 'Check payment', 0.00, 7500.00, 0, 0, NULL, 7, 11),
(221, 12, '2024-01-19', NULL, 'Check', '1648', 'Check payment', 0.00, 7500.00, 0, 0, NULL, 7, 11),
(222, 12, '2024-01-19', NULL, 'Electronic Transfer', NULL, 'Remote Online Deposit 3', 190000.00, 0.00, 0, 0, NULL, 7, 11),
(219, 12, '2024-01-18', NULL, 'Check', '1646', 'Check payment', 0.00, 8200.00, 0, 0, NULL, 7, 11);

-- --------------------------------------------------------

--
-- Table structure for table `client_matter`
--

DROP TABLE IF EXISTS `client_matter`;
CREATE TABLE IF NOT EXISTS `client_matter` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ledger_client_id` int NOT NULL,
  `matter` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lien_holder` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `opened_on` date NOT NULL,
  `closed_on` datetime DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `case_date` date DEFAULT NULL,
  `status` enum('Open','Resolved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Open',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `modified_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_trust_accounts`
--

DROP TABLE IF EXISTS `client_trust_accounts`;
CREATE TABLE IF NOT EXISTS `client_trust_accounts` (
  `clientId` int NOT NULL AUTO_INCREMENT,
  `firm_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bank_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `account_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `account_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `month` int DEFAULT NULL,
  `year` int DEFAULT NULL,
  `account_open_date` date DEFAULT NULL,
  `account_close_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`clientId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_trust_accounts`
--

INSERT INTO `client_trust_accounts` (`clientId`, `firm_name`, `bank_name`, `account_name`, `account_number`, `month`, `year`, `account_open_date`, `account_close_date`, `created_at`, `updated_at`, `adminId`, `userId`) VALUES
(1, 'QA Firm', 'JPMorgan Chase Bank', 'Anurag', '98765432100001', 8, 2025, '2022-08-21', NULL, '2025-08-21 09:19:57', '2025-08-21 09:19:57', 2, NULL),
(2, 'Test Firm', 'JPMorgan Chase Bank', 'William Jhonson', '778901000056341009', 8, 2025, '2019-08-22', NULL, '2025-08-21 10:23:04', '2025-08-22 13:21:56', 7, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `client_trust_entry`
--

DROP TABLE IF EXISTS `client_trust_entry`;
CREATE TABLE IF NOT EXISTS `client_trust_entry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `bank_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bank_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_path` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `adminId` int DEFAULT NULL,
  `userId` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `client_trust_entry`
--

INSERT INTO `client_trust_entry` (`id`, `date`, `bank_info`, `bank_name`, `document_path`, `adminId`, `userId`) VALUES
(1, '2025-08-22', 'California', 'JPMorgan Chase Bank', 'uploads/1755869090369-409603528.jpg', 7, 11),
(2, '2025-08-27', 'California', 'JPMorgan Chase Bank', 'uploads/1756272590242-509053015.pdf', 7, 11),
(3, '2025-08-27', '', 'JPMorgan Chase Bank', 'uploads/1756290763887-917814184.pdf', 7, 11),
(4, '2025-08-29', 'California', 'JPMorgan Chase Bank', 'uploads/1756448669545-644652536.pdf', 7, 11);

-- --------------------------------------------------------

--
-- Table structure for table `discard_reconciliation`
--

DROP TABLE IF EXISTS `discard_reconciliation`;
CREATE TABLE IF NOT EXISTS `discard_reconciliation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firm_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `account_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `account_number` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `journal_balance_q1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ledger_a_q1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ledger_a_q2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ledger_b_q1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bank_statement_q1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_journal_balance_q1_reconciled` tinyint(1) NOT NULL DEFAULT '0',
  `is_ledger_a_q1_reconciled` tinyint(1) NOT NULL DEFAULT '0',
  `is_ledger_a_q2_reconciled` tinyint(1) NOT NULL DEFAULT '0',
  `is_ledger_b_q1_reconciled` tinyint(1) NOT NULL DEFAULT '0',
  `is_bank_statement_q1_reconciled` tinyint(1) NOT NULL DEFAULT '0',
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `modified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `discard_reconciliation`
--

INSERT INTO `discard_reconciliation` (`id`, `firm_name`, `account_name`, `account_number`, `start_date`, `end_date`, `journal_balance_q1`, `ledger_a_q1`, `ledger_a_q2`, `ledger_b_q1`, `bank_statement_q1`, `is_journal_balance_q1_reconciled`, `is_ledger_a_q1_reconciled`, `is_ledger_a_q2_reconciled`, `is_ledger_b_q1_reconciled`, `is_bank_statement_q1_reconciled`, `adminId`, `userId`, `created_at`, `modified_at`) VALUES
(1, 'Test Firm', 'William Jhonson', '778901000056341009', '2024-01-01', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 1, 1, 1, 7, 11, '2025-08-22 13:27:44', '2025-08-22 13:27:44'),
(2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 2, 2, '2025-08-27 05:52:17', '2025-08-27 05:52:17'),
(3, 'Test Firm', 'William Jhonson', '778901000056341009', '2019-08-22', NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 1, 0, 0, 7, 11, '2025-08-29 10:46:07', '2025-08-29 10:46:07');

-- --------------------------------------------------------

--
-- Table structure for table `ledger_client`
--

DROP TABLE IF EXISTS `ledger_client`;
CREATE TABLE IF NOT EXISTS `ledger_client` (
  `id` int NOT NULL AUTO_INCREMENT,
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fee_type` decimal(15,2) DEFAULT NULL,
  `case_summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `case_open` date DEFAULT NULL,
  `case_close` date DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ledger_client`
--

INSERT INTO `ledger_client` (`id`, `client_name`, `fee_type`, `case_summary`, `case_open`, `case_close`, `client_id`, `created_at`, `adminId`, `userId`) VALUES
(3, 'test-1', NULL, NULL, NULL, NULL, 2, '2025-08-21 12:30:41', 7, 11),
(4, 'Sinjan Chakraborty', NULL, NULL, NULL, NULL, 2, '2025-08-28 13:22:40', 7, 11),
(8, 'Tester-1', NULL, NULL, NULL, NULL, 1, '2025-08-29 09:06:19', 2, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lien_transaction`
--

DROP TABLE IF EXISTS `lien_transaction`;
CREATE TABLE IF NOT EXISTS `lien_transaction` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lien_id` int NOT NULL,
  `ledger_client_id` int NOT NULL,
  `date` date NOT NULL,
  `payee` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deposit_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `disbursement_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `lien_balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lien_transaction`
--

INSERT INTO `lien_transaction` (`id`, `lien_id`, `ledger_client_id`, `date`, `payee`, `transaction_method`, `transaction_number`, `purpose`, `deposit_amount`, `disbursement_amount`, `lien_balance`, `adminId`, `userId`) VALUES
(1, 1, 3, '2025-08-27', 'test 1', 'Check', '87234', 'test1', 10000.00, 0.00, 10000.00, 7, 11),
(2, 1, 3, '2025-08-27', 'test', 'electronic_transfer', '54354', 'test', 0.00, 8000.00, 2000.00, 7, 11),
(3, 1, 3, '2025-08-27', 'test', 'Check', '6532', 'test', 0.00, 2000.00, 0.00, 7, 11);

-- --------------------------------------------------------

--
-- Table structure for table `manage_attorneys`
--

DROP TABLE IF EXISTS `manage_attorneys`;
CREATE TABLE IF NOT EXISTS `manage_attorneys` (
  `id` int NOT NULL AUTO_INCREMENT,
  `attorney_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `manage_firm`
--

DROP TABLE IF EXISTS `manage_firm`;
CREATE TABLE IF NOT EXISTS `manage_firm` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sign_up_date` date DEFAULT NULL,
  `assign_role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `subscription_type` int DEFAULT NULL,
  `access_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  `suspend_status` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manage_firm`
--

INSERT INTO `manage_firm` (`id`, `user_id`, `name`, `email`, `phone`, `sign_up_date`, `assign_role`, `subscription_type`, `access_status`, `created_at`, `updated_at`, `deleted_at`, `suspend_status`, `password`, `created_by`) VALUES
(1, 2, 'example77116', 'example77116@gmail.com', '9632587410', '2025-08-08', 'admin', 2, 'granted', '2025-08-08 06:05:38', '2025-08-11 07:31:48', NULL, 'active', NULL, NULL),
(6, 7, 'dev.sinjan', 'dev.sinjan@yopmail.com', '9804040213', '2025-08-08', 'admin', 2, 'granted', '2025-08-08 10:09:34', '2025-08-08 10:10:33', NULL, 'active', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `manage_firm_accounting`
--

DROP TABLE IF EXISTS `manage_firm_accounting`;
CREATE TABLE IF NOT EXISTS `manage_firm_accounting` (
  `id` int NOT NULL AUTO_INCREMENT,
  `client_id` int NOT NULL,
  `date` date DEFAULT NULL,
  `payee_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transaction_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cheque_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `purpose` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `deposit_amount` decimal(15,2) DEFAULT NULL,
  `disbursement_amount` decimal(15,2) DEFAULT NULL,
  `running_balance` decimal(15,2) DEFAULT NULL,
  `ledger_balance` decimal(15,2) DEFAULT '0.00',
  `bank_ledger_balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `reconciled_to_ledger` tinyint(1) DEFAULT '0',
  `reconciled_to_bank_statement` tinyint(1) DEFAULT '0',
  `reconcile_to_journal` tinyint DEFAULT '0',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ledger_client_id` int DEFAULT NULL,
  `matter_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `adminId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  `is_bank_charge` tinyint(1) DEFAULT '0',
  `is_lien` tinyint(1) NOT NULL DEFAULT '0',
  `lien_id` int DEFAULT NULL,
  `is_outstanding` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manage_firm_accounting`
--

INSERT INTO `manage_firm_accounting` (`id`, `client_id`, `date`, `payee_name`, `transaction_method`, `cheque_number`, `purpose`, `deposit_amount`, `disbursement_amount`, `running_balance`, `ledger_balance`, `bank_ledger_balance`, `notes`, `reconciled_to_ledger`, `reconciled_to_bank_statement`, `reconcile_to_journal`, `client_name`, `ledger_client_id`, `matter_id`, `created_at`, `updated_at`, `adminId`, `userId`, `is_bank_charge`, `is_lien`, `lien_id`, `is_outstanding`) VALUES
(27, 2, '2023-12-18', 'test', 'electronic_transfer', 'test000', 'Beginning Balance', 104910.13, 0.00, 104910.13, 104910.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:22:40', '2025-08-28 13:35:34', 7, 11, 0, 0, NULL, 0),
(28, 2, '2024-01-16', 'test', 'check', '1646', 'Check payment', 0.00, 8200.00, 96710.13, 96710.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:23:27', '2025-08-28 13:35:30', 7, 11, 0, 0, NULL, 0),
(29, 2, '2024-01-17', 'test', 'electronic_transfer', 'test001', ' Remote Online Deposit (3) ', 190000.00, 0.00, 286710.13, 286710.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:25:44', '2025-08-28 13:35:27', 7, 11, 0, 0, NULL, 0),
(30, 2, '2024-01-17', 'test', 'check', '1647', 'Check payment', 0.00, 7500.00, 279210.13, 279210.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:26:14', '2025-08-28 13:35:23', 7, 11, 0, 0, NULL, 0),
(31, 2, '2024-01-17', 'test', 'check', '1648', 'Check payment', 0.00, 7500.00, 271710.13, -7500.00, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:26:49', '2025-08-28 13:35:17', 7, 11, 0, 0, NULL, 0),
(32, 2, '2024-01-18', 'test', 'check', '1649', 'Check payment', 0.00, 10000.00, 261710.13, 269210.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:27:15', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(33, 2, '2024-01-18', 'test', 'check', '1650', 'Check payment', 0.00, 10000.00, 251710.13, 259210.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:27:41', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(34, 2, '2024-01-19', 'test', 'check', '1650', 'Check payment', 0.00, 7500.00, 244210.13, -15000.00, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:28:13', '2025-08-28 13:34:52', 7, 11, 0, 0, NULL, 0),
(35, 2, '2024-01-22', 'test', 'check', '1652', 'Check payment', 0.00, 7500.00, 236710.13, -22500.00, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:28:42', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(36, 2, '2024-01-23', 'test', 'check', '1653', 'Check payment', 0.00, 7500.00, 229210.13, -30000.00, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:29:07', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(37, 2, '2024-01-23', 'test', 'check', '1654', 'Check payment', 0.00, 7500.00, 221710.13, 251710.13, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:29:30', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(38, 2, '2024-01-24', 'test', 'check', '1655', 'Check payment', 0.00, 8000.00, 213710.13, -38000.00, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:29:51', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(39, 2, '2024-01-24', 'test', 'check', '1656', 'Check payment', 0.00, 4040.00, 209670.13, -42040.00, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:30:13', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(40, 2, '2024-01-23', 'test', 'electronic_transfer', 'test003', 'Remote Online Deposit ', 74571.60, 0.00, 284241.73, 32531.60, 0.00, '', 0, 1, 0, NULL, 3, NULL, '2025-08-28 13:30:50', '2025-08-28 13:34:40', 7, 11, 0, 0, NULL, 0),
(41, 2, '2024-01-25', 'test', 'check', '1657', 'Check payment', 0.00, 2048.65, 282193.08, 249661.48, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:31:30', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(42, 2, '2024-01-26', 'test', 'check', '1658', 'Check payment', 0.00, 2000.00, 280193.08, 247661.48, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:31:52', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(43, 2, '2024-01-29', 'test', 'check', '1659', 'Check payment', 0.00, 4500.00, 275693.08, 243161.48, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:32:15', '2025-08-28 13:34:03', 7, 11, 0, 0, NULL, 0),
(44, 2, '2024-01-31', 'test', 'check', '1800948568', 'Ck# Payments Ck# Payme SH-O4CU1DE647 CCD ID: 1800948568', 3000.00, 0.00, 278693.08, 246161.48, 0.00, '', 0, 1, 0, NULL, 4, NULL, '2025-08-28 13:32:54', '2025-08-28 13:34:34', 7, 11, 0, 0, NULL, 0),
(46, 2, '2024-02-02', '', 'Electronic Transfer', NULL, 'Interest Payment', 597.40, 0.00, 279887.88, 0.00, 1194.80, NULL, 0, 1, 0, NULL, NULL, NULL, '2025-08-28 13:34:03', '2025-08-28 13:34:03', 7, 11, 1, 0, NULL, 0),
(53, 2, '2025-08-29', 'Test', 'electronic_transfer', '15648964', 'Bank charges', 1000.00, 0.00, 280887.88, 247161.48, 0.00, '', 0, 0, 0, NULL, 4, NULL, '2025-08-29 07:35:20', '2025-08-29 07:35:20', 7, 11, 0, 0, NULL, 1),
(54, 1, '2025-08-29', 'Tester-1', 'check', '123', 'back charges', 9200.00, 0.00, 9200.00, 9200.00, 0.00, '', 0, 0, 0, NULL, 8, NULL, '2025-08-29 09:06:19', '2025-08-29 09:06:19', 2, NULL, 0, 0, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
CREATE TABLE IF NOT EXISTS `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `module` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_order` int NOT NULL DEFAULT '0',
  `is_sidebar_menu` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `modified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id`, `name`, `url`, `component`, `icon`, `module`, `display_order`, `is_sidebar_menu`, `created_at`, `modified_at`, `deleted_at`) VALUES
(1, 'Bank Statement', '/bank-statement', 'BankStatement', 'ds-side-icon-1.svg', 'BANK_STATEMENT', 0, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(2, 'Client Trust Entry', '/client-trust-entry', 'ClientTrustEntry', 'ds-side-icon-2.svg', 'BANK_STATEMENT', 1, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(3, 'Trust Account Journals', '/trust-account-journal', 'TrustAccountJournal', 'ds-side-icon-4.svg', 'JOURNAL', 2, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(4, 'Individual Client Ledger', '/individual-ledger', 'IndividualClientLedger', 'ds-side-icon-3.svg', 'LEDGER', 3, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(5, 'All Clients', '/all-clients', 'AllClients', 'ds-side-icon-5.svg', 'CLIENT', 4, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(6, 'Bank Charges Ledger', '/bank-charges-ledgers', 'BankChargesLedgers', 'ds-side-icon-6.svg', 'LEDGER', 5, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(7, 'Outstanding Deposits', '/outstanding-deposits', 'OutstandingDeposits', 'ds-side-icon-7.svg', 'OUTSTANDING', 6, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(8, 'Outstanding Disbursements', '/outstanding-disbursement', 'OutstandingDisbursements', 'ds-side-icon-8.svg', 'OUTSTANDING', 7, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(9, 'Reconciliation', '/reconciliation', 'Reconciliation', 'ds-side-icon-9.svg', 'RECONCILIATION', 8, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(10, 'Client Ledger Summary', '/client-leader-summary', 'ClientLeaderSummary', 'ds-side-icon-10.svg', 'CLIENT', 9, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(11, 'Lien Management', '/lien-management', 'LienManagement', 'ds-side-icon-11.svg', 'LIEN', 10, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(12, 'Scheduler or Report', '/scheduler-for-reports', 'SchedulerReports', 'Schedule.png', 'REPORT', 11, 1, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(13, 'Lien Transactions', '/lien-transactions', 'LienTransactionsTable', '', 'LIEN', 99, 0, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(14, 'My Profile', '/my-profile', 'MyProfile', '', 'USER', 99, 0, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL),
(15, 'My Subscriptions', '/subscription-plan', 'SubscriptionPlan', '', 'USER', 99, 0, '2025-07-03 06:43:55', '2025-07-03 06:43:55', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
CREATE TABLE IF NOT EXISTS `reports` (
  `id` int NOT NULL AUTO_INCREMENT,
  `month` int NOT NULL,
  `year` int NOT NULL,
  `date` date DEFAULT NULL,
  `doc_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `doc_path` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pdf_path` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `modified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `adminId` int NOT NULL,
  `userId` int DEFAULT NULL,
  `ledger_client_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `month`, `year`, `date`, `doc_key`, `doc_path`, `pdf_path`, `created_at`, `modified_at`, `adminId`, `userId`, `ledger_client_id`) VALUES
(1, 12, 2023, NULL, 'JOURNAL', 'downloads/JOURNAL/12_2023_7.csv', 'downloads/JOURNAL/12_2023_7.pdf', '2025-08-29 11:10:03', '2025-08-29 11:10:03', 7, NULL, NULL),
(2, 12, 2023, NULL, 'CLIENT', 'downloads/CLIENT/12_2023_7.csv', 'downloads/CLIENT/12_2023_7.pdf', '2025-08-29 11:10:05', '2025-08-29 11:10:05', 7, NULL, NULL),
(3, 12, 2023, NULL, 'CLIENT_LEDGER', 'downloads/CLIENT_LEDGER/12_2023_7.csv', 'downloads/CLIENT_LEDGER/12_2023_7.pdf', '2025-08-29 11:10:07', '2025-08-29 11:10:07', 7, NULL, 4),
(4, 12, 2023, NULL, 'CLIENT_LEDGER_SUMMARY', 'downloads/CLIENT_LEDGER_SUMMARY/12_2023_7.csv', 'downloads/CLIENT_LEDGER_SUMMARY/12_2023_7.pdf', '2025-08-29 11:10:09', '2025-08-29 11:10:09', 7, NULL, NULL),
(5, 1, 2024, NULL, 'BANK_STATEMENT', 'downloads/BANK_STATEMENT/1_2024_7.csv', 'downloads/BANK_STATEMENT/1_2024_7.pdf', '2025-08-29 11:10:11', '2025-08-29 11:10:11', 7, NULL, NULL),
(6, 1, 2024, NULL, 'JOURNAL', 'downloads/JOURNAL/1_2024_7.csv', 'downloads/JOURNAL/1_2024_7.pdf', '2025-08-29 11:10:12', '2025-08-29 11:10:12', 7, NULL, NULL),
(7, 1, 2024, NULL, 'CLIENT', 'downloads/CLIENT/1_2024_7.csv', 'downloads/CLIENT/1_2024_7.pdf', '2025-08-29 11:10:14', '2025-08-29 11:10:14', 7, NULL, NULL),
(8, 1, 2024, NULL, 'CLIENT_LEDGER', 'downloads/CLIENT_LEDGER/1_2024_7.csv', 'downloads/CLIENT_LEDGER/1_2024_7.pdf', '2025-08-29 11:10:16', '2025-08-29 11:10:16', 7, NULL, 3),
(9, 1, 2024, NULL, 'CLIENT_LEDGER', 'downloads/CLIENT_LEDGER/1_2024_7.csv', 'downloads/CLIENT_LEDGER/1_2024_7.pdf', '2025-08-29 11:10:17', '2025-08-29 11:10:17', 7, NULL, 4),
(10, 1, 2024, NULL, 'CLIENT_LEDGER_SUMMARY', 'downloads/CLIENT_LEDGER_SUMMARY/1_2024_7.csv', 'downloads/CLIENT_LEDGER_SUMMARY/1_2024_7.pdf', '2025-08-29 11:10:19', '2025-08-29 11:10:19', 7, NULL, NULL),
(11, 2, 2024, NULL, 'BANK_STATEMENT', 'downloads/BANK_STATEMENT/2_2024_7.csv', 'downloads/BANK_STATEMENT/2_2024_7.pdf', '2025-08-29 11:10:21', '2025-08-29 11:10:21', 7, NULL, NULL),
(12, 8, 2025, NULL, 'JOURNAL', 'downloads/JOURNAL/8_2025_2.csv', 'downloads/JOURNAL/8_2025_2.pdf', '2025-09-01 00:00:03', '2025-09-01 00:00:03', 2, NULL, NULL),
(13, 8, 2025, NULL, 'CLIENT', 'downloads/CLIENT/8_2025_2.csv', 'downloads/CLIENT/8_2025_2.pdf', '2025-09-01 00:00:06', '2025-09-01 00:00:06', 2, NULL, NULL),
(14, 8, 2025, NULL, 'OUTSTANDING_DEPOSIT', 'downloads/OUTSTANDING_DEPOSIT/8_2025_2.csv', 'downloads/OUTSTANDING_DEPOSIT/8_2025_2.pdf', '2025-09-01 00:00:07', '2025-09-01 00:00:07', 2, NULL, NULL),
(15, 8, 2025, NULL, 'CLIENT_LEDGER', 'downloads/CLIENT_LEDGER/8_2025_2.csv', 'downloads/CLIENT_LEDGER/8_2025_2.pdf', '2025-09-01 00:00:09', '2025-09-01 00:00:09', 2, NULL, 8),
(16, 8, 2025, NULL, 'CLIENT_LEDGER_SUMMARY', 'downloads/CLIENT_LEDGER_SUMMARY/8_2025_2.csv', 'downloads/CLIENT_LEDGER_SUMMARY/8_2025_2.pdf', '2025-09-01 00:00:10', '2025-09-01 00:00:10', 2, NULL, NULL),
(17, 8, 2025, NULL, 'JOURNAL', 'downloads/JOURNAL/8_2025_7.csv', 'downloads/JOURNAL/8_2025_7.pdf', '2025-09-01 00:00:12', '2025-09-01 00:00:12', 7, NULL, NULL),
(18, 8, 2025, NULL, 'CLIENT', 'downloads/CLIENT/8_2025_7.csv', 'downloads/CLIENT/8_2025_7.pdf', '2025-09-01 00:00:14', '2025-09-01 00:00:14', 7, NULL, NULL),
(19, 8, 2025, NULL, 'OUTSTANDING_DEPOSIT', 'downloads/OUTSTANDING_DEPOSIT/8_2025_7.csv', 'downloads/OUTSTANDING_DEPOSIT/8_2025_7.pdf', '2025-09-01 00:00:15', '2025-09-01 00:00:15', 7, NULL, NULL),
(20, 8, 2025, NULL, 'CLIENT_LEDGER', 'downloads/CLIENT_LEDGER/8_2025_7.csv', 'downloads/CLIENT_LEDGER/8_2025_7.pdf', '2025-09-01 00:00:17', '2025-09-01 00:00:17', 7, NULL, 4),
(21, 8, 2025, NULL, 'CLIENT_LEDGER_SUMMARY', 'downloads/CLIENT_LEDGER_SUMMARY/8_2025_7.csv', 'downloads/CLIENT_LEDGER_SUMMARY/8_2025_7.pdf', '2025-09-01 00:00:18', '2025-09-01 00:00:18', 7, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
CREATE TABLE IF NOT EXISTS `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `modified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `name`, `created_by`, `description`, `created_at`, `modified_at`, `deleted_at`) VALUES
(1, 'Super Admin', NULL, 'Super Admin', '2025-08-01 10:14:08', '2025-08-01 10:14:08', NULL),
(2, 'Admin', NULL, 'Admin', '2025-08-01 10:14:08', '2025-08-01 10:14:08', NULL),
(22, 'Lawyer', NULL, 'Lawyer', '2025-08-21 10:19:02', '2025-08-21 10:19:02', NULL),
(23, 'Role-1', 7, 'Role 1 Description', '2025-08-21 10:20:10', '2025-08-21 10:20:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_menu_map`
--

DROP TABLE IF EXISTS `role_menu_map`;
CREATE TABLE IF NOT EXISTS `role_menu_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `has_read_permission` tinyint(1) NOT NULL DEFAULT '1',
  `has_add_permission` tinyint(1) NOT NULL DEFAULT '0',
  `has_edit_permission` tinyint(1) NOT NULL DEFAULT '0',
  `has_delete_permission` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=382 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_menu_map`
--

INSERT INTO `role_menu_map` (`id`, `role_id`, `menu_id`, `has_read_permission`, `has_add_permission`, `has_edit_permission`, `has_delete_permission`) VALUES
(1, 1, 1, 1, 1, 1, 1),
(2, 1, 2, 1, 1, 1, 1),
(3, 1, 3, 1, 1, 1, 1),
(4, 1, 4, 1, 1, 1, 1),
(5, 1, 5, 1, 1, 1, 1),
(6, 1, 6, 1, 1, 1, 1),
(7, 1, 7, 1, 1, 1, 1),
(8, 1, 8, 1, 1, 1, 1),
(9, 1, 9, 1, 1, 1, 1),
(10, 1, 10, 1, 1, 1, 1),
(11, 1, 11, 1, 1, 1, 1),
(12, 1, 12, 1, 1, 1, 1),
(13, 1, 13, 1, 1, 1, 1),
(14, 1, 14, 1, 1, 1, 1),
(15, 1, 15, 1, 1, 1, 1),
(16, 2, 1, 1, 1, 1, 1),
(17, 2, 2, 1, 1, 1, 1),
(18, 2, 3, 1, 1, 1, 1),
(19, 2, 4, 1, 1, 1, 1),
(20, 2, 5, 1, 1, 1, 1),
(21, 2, 6, 1, 1, 1, 1),
(22, 2, 7, 1, 1, 1, 1),
(23, 2, 8, 1, 1, 1, 1),
(24, 2, 9, 1, 1, 1, 1),
(25, 2, 10, 1, 1, 1, 1),
(26, 2, 11, 1, 1, 1, 1),
(27, 2, 12, 1, 1, 1, 1),
(28, 2, 13, 1, 1, 1, 1),
(29, 2, 14, 1, 1, 1, 1),
(30, 2, 15, 1, 1, 1, 1),
(381, 23, 15, 1, 1, 1, 0),
(380, 23, 14, 1, 1, 1, 0),
(379, 23, 13, 1, 1, 1, 0),
(378, 23, 12, 1, 1, 1, 0),
(377, 23, 11, 1, 1, 1, 0),
(376, 23, 10, 1, 1, 1, 0),
(375, 23, 9, 1, 1, 1, 0),
(374, 23, 8, 1, 1, 1, 0),
(373, 23, 7, 1, 1, 1, 0),
(372, 23, 6, 1, 1, 1, 0),
(371, 23, 5, 1, 1, 1, 0),
(370, 23, 4, 1, 1, 1, 0),
(369, 23, 3, 1, 1, 1, 0),
(368, 23, 2, 1, 1, 1, 0),
(367, 23, 1, 1, 1, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

DROP TABLE IF EXISTS `subscriptions`;
CREATE TABLE IF NOT EXISTS `subscriptions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `plan_id` int NOT NULL,
  `stripe_product_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stripe_price_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_subscription_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stripe_invoice_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stripe_invoice_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `stripe_invoice_pdf` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `total_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('active','pending','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'usd',
  `cancelled_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `modified_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `user_id`, `plan_id`, `stripe_product_id`, `stripe_price_id`, `stripe_subscription_id`, `stripe_invoice_id`, `stripe_invoice_url`, `stripe_invoice_pdf`, `total_amount`, `start_date`, `end_date`, `status`, `currency`, `cancelled_at`, `created_at`, `modified_at`, `deleted_at`) VALUES
(1, 7, 2, NULL, 'price_1RrFyVK3ilKZQyySC7uN233m', 'sub_1RyVczK3ilKZQyySCnag9wOg', NULL, 'https://invoice.stripe.com/i/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdUtISEpLaDd0RFVjclJGclZlT2hESzgyTTQzWXN5LDE0NjMxMjUxNQ0200WhqME4Tq?s=ap', 'https://pay.stripe.com/invoice/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdUtISEpLaDd0RFVjclJGclZlT2hESzgyTTQzWXN5LDE0NjMxMjUxNQ0200WhqME4Tq/pdf?s=ap', 299.00, '2025-08-21', '2025-09-21', 'active', 'usd', NULL, '2025-08-21 10:21:56', NULL, NULL),
(2, 2, 2, NULL, 'price_1RrFyVK3ilKZQyySC7uN233m', 'sub_1S0DzMK3ilKZQyySRaVhjI62', NULL, 'https://invoice.stripe.com/i/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdzZCb0xxajdIdkdwWlVWZFIyY1FPcDdzaUEzeTFQLDE0NjcyMTM2Ng0200b2bNiRuC?s=ap', 'https://pay.stripe.com/invoice/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdzZCb0xxajdIdkdwWlVWZFIyY1FPcDdzaUEzeTFQLDE0NjcyMTM2Ng0200b2bNiRuC/pdf?s=ap', 299.00, '2025-08-26', '2025-09-26', 'active', 'usd', NULL, '2025-08-26 03:56:06', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subscription_features`
--

DROP TABLE IF EXISTS `subscription_features`;
CREATE TABLE IF NOT EXISTS `subscription_features` (
  `id` int NOT NULL AUTO_INCREMENT,
  `plan_id` int NOT NULL,
  `feature` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_features`
--

INSERT INTO `subscription_features` (`id`, `plan_id`, `feature`) VALUES
(1, 1, 'Includes core features such as client trust account management, reconciliations, and basic reporting.'),
(2, 1, 'Includes core features such as client trust account management, reconciliations, and basic reporting.'),
(3, 2, 'Includes advanced features like automated notifications, integration with other law practice management software, enhanced security features, and more comprehensive reporting and analytics.');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plan`
--

DROP TABLE IF EXISTS `subscription_plan`;
CREATE TABLE IF NOT EXISTS `subscription_plan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stripe_product_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `stripe_price_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` enum('day','week','month','year') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'month',
  `currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'usd',
  `display_order` int DEFAULT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `modified_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plan`
--

INSERT INTO `subscription_plan` (`id`, `stripe_product_id`, `name`, `price`, `stripe_price_id`, `duration`, `currency`, `display_order`, `note`, `is_featured`, `is_active`, `created_at`, `modified_at`) VALUES
(1, 'prod_Smpd00AFSETYUH', 'Basic', 100.00, 'price_1RrFyVK3ilKZQyyS4RC3EmFF', 'month', 'usd', 0, NULL, 0, 1, '2025-08-01 10:14:07', '2025-08-01 10:14:07'),
(2, 'prod_SmpdHyRfEvmJfH', 'Premium', 299.00, 'price_1RrFyVK3ilKZQyySC7uN233m', 'month', 'usd', 1, NULL, 1, 1, '2025-08-01 10:14:08', '2025-08-01 10:14:08');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `subscription_id` int DEFAULT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `transaction_type` enum('subscription','refund') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'subscription',
  `payment_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'usd',
  `stripe_invoice_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stripe_invoice_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `stripe_invoice_pdf` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `stripe_payment_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stripe_charge_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stripe_payment_method_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('paid','pending','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `override_payment_status` enum('Refunded','Paid','Override') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `subscription_id`, `total_amount`, `transaction_type`, `payment_method`, `currency`, `stripe_invoice_id`, `stripe_invoice_url`, `stripe_invoice_pdf`, `stripe_payment_id`, `stripe_charge_id`, `stripe_payment_method_id`, `status`, `override_payment_status`, `paid_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 299.00, 'subscription', 'Stripe', 'usd', 'in_1RyVcxK3ilKZQyySdTtoDRG8', 'https://invoice.stripe.com/i/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdUtISEpLaDd0RFVjclJGclZlT2hESzgyTTQzWXN5LDE0NjMxMjUxNQ0200WhqME4Tq?s=ap', 'https://pay.stripe.com/invoice/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdUtISEpLaDd0RFVjclJGclZlT2hESzgyTTQzWXN5LDE0NjMxMjUxNQ0200WhqME4Tq/pdf?s=ap', 'pi_3RyVcyK3ilKZQyyS18sXZ2Oa', 'ch_3RyVcyK3ilKZQyyS10tF7NZ5', 'pm_1RyVcxK3ilKZQyySYrWhjRaN', 'paid', NULL, '2025-08-21 10:21:52', '2025-08-21 10:21:56', NULL, NULL),
(2, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RythKK3ilKZQyyS11n5Oc43', 'ch_3RythKK3ilKZQyyS1wyVL4vi', 'pm_1RndyiK3ilKZQyySmxcPMPy2', 'paid', NULL, '2025-08-22 12:03:59', '2025-08-22 12:04:01', NULL, NULL),
(3, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RytrEK3ilKZQyyS0UURO9Fw', 'ch_3RytrEK3ilKZQyyS0PHpKm51', 'pm_1Rne7xK3ilKZQyySYq2FAVVs', 'paid', NULL, '2025-08-22 12:14:14', '2025-08-22 12:14:15', NULL, NULL),
(4, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3Rytx2K3ilKZQyyS17uSFclp', 'ch_3Rytx2K3ilKZQyyS1hRfR0dY', 'pm_1RneDyK3ilKZQyyStfOkn35E', 'paid', NULL, '2025-08-22 12:20:14', '2025-08-22 12:20:16', NULL, NULL),
(5, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3Rytz1K3ilKZQyyS01f9MurZ', 'ch_3Rytz1K3ilKZQyyS05BSn5kT', 'pm_1RneFwK3ilKZQyyS3Y5bsxc1', 'paid', NULL, '2025-08-22 12:22:17', '2025-08-22 12:22:19', NULL, NULL),
(6, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3Ryu4oK3ilKZQyyS1mmuueG0', 'ch_3Ryu4oK3ilKZQyyS1xMIE1Kr', 'pm_1RneL9K3ilKZQyySRfN5JQx5', 'paid', NULL, '2025-08-22 12:28:16', '2025-08-22 12:28:18', NULL, NULL),
(7, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3Ryu70K3ilKZQyyS0piiHcJD', 'ch_3Ryu70K3ilKZQyyS0BlMJIx8', 'pm_1RneKYK3ilKZQyyS61Ox0xOZ', 'paid', NULL, '2025-08-22 12:30:31', '2025-08-22 12:30:33', NULL, NULL),
(8, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzEe9K3ilKZQyyS1HLCJqTN', 'ch_3RzEe9K3ilKZQyyS1RUYWcCO', 'pm_1RnyugK3ilKZQyyS0g0r4OWL', 'paid', NULL, '2025-08-23 10:26:07', '2025-08-23 10:26:09', NULL, NULL),
(9, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzEiBK3ilKZQyyS054xXnDp', 'ch_3RzEiBK3ilKZQyyS0fofx8WT', 'pm_1RnyyjK3ilKZQyyS5n6B0tvN', 'paid', NULL, '2025-08-23 10:30:16', '2025-08-23 10:30:18', NULL, NULL),
(10, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzF6JK3ilKZQyyS1I1Zs2h6', 'ch_3RzF6JK3ilKZQyyS13FRgc5O', 'pm_1RnzMPK3ilKZQyySyUziMopY', 'paid', NULL, '2025-08-23 10:55:12', '2025-08-23 10:55:14', NULL, NULL),
(11, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzFFRK3ilKZQyyS0iHPN6oW', 'ch_3RzFFRK3ilKZQyyS0iT2nBcA', 'pm_1RnzWRK3ilKZQyyS7yGqnmVC', 'paid', NULL, '2025-08-23 11:04:38', '2025-08-23 11:04:40', NULL, NULL),
(12, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzFIjK3ilKZQyyS019YVNx5', 'ch_3RzFIjK3ilKZQyyS0cFalPxO', 'pm_1RnzZqK3ilKZQyyS6K9YcWmX', 'paid', NULL, '2025-08-23 11:08:03', '2025-08-23 11:08:04', NULL, NULL),
(13, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzFKIK3ilKZQyyS1tQ5eCbH', 'ch_3RzFKIK3ilKZQyyS1HjkDR24', 'pm_1RnzaXK3ilKZQyySykFPXNhs', 'paid', NULL, '2025-08-23 11:09:40', '2025-08-23 11:09:42', NULL, NULL),
(14, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzFQ9K3ilKZQyyS0HmUsfSM', 'ch_3RzFQ9K3ilKZQyyS022YuTU6', 'pm_1RnzgqK3ilKZQyyS2tSmrLeI', 'paid', NULL, '2025-08-23 11:15:42', '2025-08-23 11:15:44', NULL, NULL),
(15, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzFilK3ilKZQyyS1rsuEgpE', 'ch_3RzFilK3ilKZQyyS1MqGCW2R', 'pm_1RnzymK3ilKZQyySOlXDH0dF', 'paid', NULL, '2025-08-23 11:34:57', '2025-08-23 11:34:59', NULL, NULL),
(16, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzayZK3ilKZQyyS0ojqQcFo', 'ch_3RzayZK3ilKZQyyS0iGgoUPP', 'pm_1RoLFZK3ilKZQyySwDy42Y6w', 'paid', NULL, '2025-08-24 10:16:40', '2025-08-24 10:16:42', NULL, NULL),
(17, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzcZDK3ilKZQyyS1IBxfERA', 'ch_3RzcZDK3ilKZQyyS1ZqZQx2c', 'pm_1RoMp9K3ilKZQyySau8HWqUj', 'paid', NULL, '2025-08-24 11:58:36', '2025-08-24 11:58:38', NULL, NULL),
(18, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzeUeK3ilKZQyyS0gdjRP8B', 'ch_3RzeUeK3ilKZQyyS0RAe0Fbg', 'pm_1RoOlbK3ilKZQyySmeEcJ4tS', 'paid', NULL, '2025-08-24 14:02:02', '2025-08-24 14:02:04', NULL, NULL),
(19, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3RzwlnK3ilKZQyyS0SmA3niD', 'ch_3RzwlnK3ilKZQyyS07c7aWi2', 'pm_1Roh2nK3ilKZQyySOZaCu3Cy', 'paid', NULL, '2025-08-25 09:32:56', '2025-08-25 09:32:58', NULL, NULL),
(20, 2, 299.00, 'subscription', 'Stripe', 'usd', 'in_1S0DzKK3ilKZQyySu4L9A5VD', 'https://invoice.stripe.com/i/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdzZCb0xxajdIdkdwWlVWZFIyY1FPcDdzaUEzeTFQLDE0NjcyMTM2Ng0200b2bNiRuC?s=ap', 'https://pay.stripe.com/invoice/acct_1Rh3rSK3ilKZQyyS/test_YWNjdF8xUmgzclNLM2lsS1pReXlTLF9TdzZCb0xxajdIdkdwWlVWZFIyY1FPcDdzaUEzeTFQLDE0NjcyMTM2Ng0200b2bNiRuC/pdf?s=ap', 'pi_3S0DzKK3ilKZQyyS0HLIDeNw', 'ch_3S0DzKK3ilKZQyyS0t7VqbnK', 'pm_1S0DzJK3ilKZQyySx4m8UUoV', 'paid', NULL, '2025-08-26 03:56:02', '2025-08-26 03:56:07', NULL, NULL),
(21, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S16SjK3ilKZQyyS0v2WPGu9', 'ch_3S16SjK3ilKZQyyS07Ekx65U', 'pm_1RpqkBK3ilKZQyyS1nLZad5D', 'paid', NULL, '2025-08-28 14:06:02', '2025-08-28 14:06:05', NULL, NULL),
(22, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S16VEK3ilKZQyyS1WnfL3c3', 'ch_3S16VEK3ilKZQyyS1N4c6lC7', 'pm_1RpqlYK3ilKZQyySVMxus3th', 'paid', NULL, '2025-08-28 14:08:37', '2025-08-28 14:08:39', NULL, NULL),
(23, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S16dJK3ilKZQyyS0i46pGzp', 'ch_3S16dJK3ilKZQyyS0j6hhQGg', 'pm_1RpqsGK3ilKZQyySTm9t0WkU', 'paid', NULL, '2025-08-28 14:16:58', '2025-08-28 14:17:00', NULL, NULL),
(24, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S1NGbK3ilKZQyyS1TqpH1dH', 'ch_3S1NGbK3ilKZQyyS1huQnfMx', 'pm_1Rq7XlK3ilKZQyySpgqOuPa4', 'paid', NULL, '2025-08-29 08:02:39', '2025-08-29 08:02:41', NULL, NULL),
(25, NULL, 100.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S1NN3K3ilKZQyyS04liUmsZ', 'ch_3S1NN3K3ilKZQyyS0rDjfsHQ', 'pm_1Rq7asK3ilKZQyySRQ1fAfqg', 'paid', NULL, '2025-08-29 08:09:18', '2025-08-29 08:09:20', NULL, NULL),
(26, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S24yVK3ilKZQyyS0nHz31W4', 'ch_3S24yVK3ilKZQyyS0FtwHqnd', 'pm_1RqpFJK3ilKZQyyS6EBmhFXI', 'paid', NULL, '2025-08-31 06:42:53', '2025-08-31 06:42:55', NULL, NULL),
(27, NULL, 299.00, 'subscription', 'Stripe', 'usd', NULL, NULL, NULL, 'pi_3S2A3ZK3ilKZQyyS00oQobPm', 'ch_3S2A3ZK3ilKZQyyS0amohT5n', 'pm_1RquJrK3ilKZQyyShIpIrncs', 'paid', NULL, '2025-08-31 12:08:27', '2025-08-31 12:08:29', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `userid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('user','admin','superadmin') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'user',
  `role_id` int DEFAULT NULL,
  `stripe_customer_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `otp` int DEFAULT NULL,
  `otp_expiry` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userid`, `name`, `email`, `phone`, `password`, `role`, `role_id`, `stripe_customer_id`, `created_at`, `otp`, `otp_expiry`, `deleted_at`, `created_by`) VALUES
(1, 'Super Admin', 'superadmin@gmail.com', NULL, '$2b$10$lqgK0/E2yqjfBE96R4bRXuaYd0Cj.j4.nbC7.XAISX39uQoPcP8U6', 'superadmin', 1, NULL, '2025-08-08 05:18:38', NULL, NULL, NULL, NULL),
(2, 'example77116', 'example77116@gmail.com', '9632587410', '$2b$10$i100Dshk2k89BWJA5oS1e.guB7anJLCsY3I9NvKL.2OdhnVnMRolK', 'user', 2, 'cus_SpOJMaCT8nW6SJ', '2025-08-08 06:05:38', NULL, NULL, NULL, NULL),
(3, 'trust1Satya', 'trust1Satya@yopmail.com', NULL, '$2b$10$dg8PjnPLerCEwgUMRxVXu.EJBqWZ/zd5HgOhcWFJKCTDk.vKqSJta', 'user', 2, NULL, '2025-08-08 06:26:14', NULL, NULL, NULL, NULL),
(4, 'test', 'test@gmail.com', NULL, '$2b$10$NN4VsccWywKIqRvYHJfptudGbD2ENwLaIsEOwzbOLLxU77e7EzIda', 'user', 2, NULL, '2025-08-08 06:27:07', NULL, NULL, NULL, NULL),
(5, 'satyaTest', 'DELUSR20250808113025', NULL, '$2b$10$2Uqe09AIv/Or9Rw4RjC0cuuqsQ4o1Mo6xrhFWz/VEDaR6Zrn4M5tO', 'user', 2, 'cus_SpOY3F4K4mrLLn', '2025-08-08 06:27:12', NULL, NULL, '2025-08-08 11:30:26', NULL),
(7, 'dev.sinjan', 'dev.sinjan@yopmail.com', NULL, '$2b$10$UFcYm4DvKHZIQvzCWWSvw.e15NwQ1P9ZpD/RV2.Beo6iBZWVcyiY2', 'user', 2, 'cus_SpS9VK7FrY8znO', '2025-08-08 10:09:34', NULL, NULL, NULL, NULL),
(8, 'Developer Test Sinjan', 'DELUSR20250808104614', NULL, '$2b$10$Gu7gAcjeS8mBuX3i7NRMkewRL/iRZVh695k9I3vEb43wd3NAaJ/Zu', 'user', 2, 'cus_SpSKUMJ2RxZwPX', '2025-08-08 10:20:32', NULL, NULL, '2025-08-08 10:46:14', 1),
(9, 'satyaTrust', 'satyaTrust@yopmail.com', NULL, '$2b$10$lzsqCQwkL8IRgI.g43E35.NxIINmRYYbvBgpXVN.wFdP7eNTCn9qe', 'user', 2, 'cus_SpTXxUMmEf2f0d', '2025-08-08 11:35:03', NULL, NULL, NULL, NULL),
(10, 'satyaprakash', 'DELUSR20250808121154', '6200281114', '$2b$10$Le2uBK3eRuYSmBalsg8kHeKK0JrWNVzH1f1At0npCLAn2aHHJdLX.', 'user', 2, 'cus_SpU4RSiNpN1SMT', '2025-08-08 12:08:13', NULL, NULL, '2025-08-08 12:11:55', NULL),
(11, 'Sinjan Chakraborty', 'sinjan@gmail.com', NULL, '$2b$10$Xz7ZkxVOjGZHU/dnlW/0huGp2R2qhOiGU3T3doyHWXq5vx6KbxQDK', 'admin', 23, NULL, '2025-08-11 05:52:06', NULL, NULL, NULL, 7),
(12, 'ngfn', 'DELUSR20250811111458', NULL, '$2b$10$SamUpYCz6QP0dCTBl8anC.DtRBZz1gw6cVoDaCr5a/iytRWgr4iS6', 'admin', 14, NULL, '2025-08-11 11:12:59', NULL, NULL, '2025-08-11 11:14:58', 7),
(13, 'Attorney', 'test2244@gmail.com', NULL, '$2b$10$pFzyYIS1FNdleutCeKMW6.itIImmbiAujo/tZL0TQqR6kO7..yjjO', 'user', 12, NULL, '2025-08-11 13:53:20', NULL, NULL, NULL, 2),
(14, 'Law Firm Administrator', 'test4455@gmail.com', NULL, '$2b$10$NOsT.hNQPmTa8HhuhaRwrOzC1V/UIwle8x3zYGbTOCDoLWPmHEvky', 'user', 11, NULL, '2025-08-11 13:54:04', NULL, NULL, NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `user_management`
--

DROP TABLE IF EXISTS `user_management`;
CREATE TABLE IF NOT EXISTS `user_management` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sign_up_date` date DEFAULT NULL,
  `assign_role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role_id` int DEFAULT '0',
  `designation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `access` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_management`
--

INSERT INTO `user_management` (`id`, `name`, `email`, `phone`, `sign_up_date`, `assign_role`, `role_id`, `designation`, `access`, `created_at`, `updated_at`, `created_by`, `deleted_at`, `user_id`) VALUES
(1, 'Sinjan Chakraborty', 'sinjan@gmail.com', NULL, '2025-08-11', 'Role-1', 23, 'Dev', 'granted', '2025-08-11 05:52:06', '2025-08-21 10:21:01', 7, NULL, '11'),
(2, 'ngfn', 'DELUSR20250811111458', NULL, '2025-08-11', 'Law Manager', 14, 'vwrv', 'granted', '2025-08-11 11:12:59', '2025-08-11 11:14:58', 7, '2025-08-11 11:14:58', '12'),
(3, 'Attorney', 'test2244@gmail.com', NULL, '2025-08-11', NULL, 12, 'Attorney', 'granted', '2025-08-11 13:53:20', '2025-08-11 13:53:20', 2, NULL, '13'),
(4, 'Law Firm Administrator', 'test4455@gmail.com', NULL, '2025-08-11', NULL, 11, 'Law Firm Administrator', 'granted', '2025-08-11 13:54:04', '2025-08-11 13:54:04', 2, NULL, '14');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
