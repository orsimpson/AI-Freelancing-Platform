-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 03:33 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.4.28

SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ai_freelancing_submission`
CREATE DATABASE IF NOT EXISTS `ai_freelancing_submission` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ai_freelancing_submission`;
DELIMITER $$
--
-- Procedures
--
DROP PROCEDURE IF EXISTS `get_client_projects`$$
CREATE PROCEDURE `get_client_projects` (IN `p_client_id` INT)   BEGIN
    SELECT
        p.project_id,
        p.project_title,
        p.budget,
        p.deadline,
        p.status,
        COUNT(pr.proposal_id) AS total_proposals
    FROM projects p
    LEFT JOIN proposals pr
        ON p.project_id = pr.project_id
    WHERE p.client_id = p_client_id
    GROUP BY
        p.project_id,
        p.project_title,
        p.budget,
        p.deadline,
        p.status;
END$$

DROP PROCEDURE IF EXISTS `get_project_proposals`$$
CREATE PROCEDURE `get_project_proposals` (IN `p_project_id` INT)   BEGIN
    SELECT
        pr.proposal_id,
        u.full_name AS freelancer_name,
        pr.proposal_description,
        pr.proposed_budget,
        pr.duration,
        pr.status,
        pr.submitted_at
    FROM proposals pr
    JOIN users u
        ON pr.freelancer_id = u.user_id
    WHERE pr.project_id = p_project_id;
END$$

--
-- Functions
--
DROP FUNCTION IF EXISTS `calculate_platform_fee`$$
CREATE FUNCTION `calculate_platform_fee` (`payment_amount` DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC BEGIN
    RETURN payment_amount * 0.10;
END$$

DROP FUNCTION IF EXISTS `get_proposal_count`$$
CREATE FUNCTION `get_proposal_count` (`p_project_id` INT) RETURNS INT(11) DETERMINISTIC READS SQL DATA BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM proposals
    WHERE project_id = p_project_id;

    RETURN total;
END$$

DROP FUNCTION IF EXISTS `get_total_project_payment`$$
CREATE FUNCTION `get_total_project_payment` (`p_project_id` INT) RETURNS DECIMAL(10,2) DETERMINISTIC READS SQL DATA BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT COALESCE(SUM(amount), 0)
    INTO total
    FROM payments
    WHERE project_id = p_project_id
    AND payment_status = 'completed';

    RETURN total;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `ai_services`
--

DROP TABLE IF EXISTS `ai_services`;
CREATE TABLE `ai_services` (
  `service_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `ai_services`:
--

--
-- Dumping data for table `ai_services`
--

INSERT INTO `ai_services` (`service_id`, `service_name`, `description`) VALUES
(1, 'AI Chatbot Development', 'Develop intelligent AI chatbots'),
(2, 'Machine Learning Solutions', 'Build machine learning models'),
(3, 'Data Analysis', 'Analyze and visualize data'),
(4, 'Computer Vision', 'Develop image recognition systems'),
(5, 'NLP Solutions', 'Build natural language processing applications'),
(6, 'AI Content Generation', 'Generate content using AI'),
(7, 'AI Automation', 'Automate tasks using AI'),
(8, 'Predictive Analytics', 'Create predictive data models'),
(9, 'Deep Learning Solutions', 'Develop deep learning models and neural network applications'),
(10, 'Generative AI Application Development', 'Develop applications using generative AI technologies');

-- --------------------------------------------------------

--
-- Table structure for table `ai_skills`
--

DROP TABLE IF EXISTS `ai_skills`;
CREATE TABLE `ai_skills` (
  `skill_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `ai_skills`:
--

--
-- Dumping data for table `ai_skills`
--

INSERT INTO `ai_skills` (`skill_id`, `skill_name`, `category`) VALUES
(1, 'Machine Learning', 'AI'),
(2, 'Deep Learning', 'AI'),
(3, 'Python', 'Programming'),
(4, 'Natural Language Processing', 'AI'),
(5, 'Computer Vision', 'AI'),
(6, 'Prompt Engineering', 'AI'),
(7, 'Data Analysis', 'Data'),
(8, 'Chatbot Development', 'AI'),
(9, 'Generative AI', 'AI'),
(10, 'Data Analytics', 'Data'),
(11, 'PHP', 'Programming'),
(12, 'MySQL', 'Database'),
(13, 'HTML', 'Web Development'),
(14, 'CSS', 'Web Development'),
(15, 'Flutter', 'Mobile Development'),
(16, 'Dart', 'Programming'),
(17, 'Firebase', 'Database'),
(18, 'JavaScript', 'Programming'),
(19, 'SQL', 'Database'),
(20, 'Pandas', 'Data Science'),
(21, 'Figma', 'Design'),
(22, 'UI Design', 'Design'),
(23, 'UX Design', 'Design'),
(24, 'Scikit-learn', 'Machine Learning');

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
CREATE TABLE `assignments` (
  `assignment_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `freelancer_id` int(11) NOT NULL,
  `proposal_id` int(11) NOT NULL,
  `agreed_amount` decimal(10,2) NOT NULL CHECK (`agreed_amount` > 0),
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('in_progress','completed','cancelled') DEFAULT 'in_progress'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `assignments`:
--   `project_id`
--       `projects` -> `project_id`
--   `freelancer_id`
--       `users` -> `user_id`
--   `proposal_id`
--       `proposals` -> `proposal_id`
--

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`assignment_id`, `project_id`, `freelancer_id`, `proposal_id`, `agreed_amount`, `start_date`, `end_date`, `status`) VALUES
(1, 1, 5, 1, 25000.00, '2026-12-03', '2026-12-03', 'completed');

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
CREATE TABLE `complaints` (
  `complaint_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `reported_by` int(11) NOT NULL,
  `reported_against` int(11) NOT NULL,
  `subject` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `status` enum('open','under_review','resolved','rejected') NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `resolved_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `complaints`:
--   `reported_against`
--       `users` -> `user_id`
--   `assignment_id`
--       `assignments` -> `assignment_id`
--   `reported_by`
--       `users` -> `user_id`
--

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`complaint_id`, `assignment_id`, `reported_by`, `reported_against`, `subject`, `description`, `status`, `created_at`, `resolved_at`) VALUES
(1, 1, 6, 5, 'Project Delivery Concern', 'The client reported a concern regarding the final project delivery and requested clarification from the freelancer.', 'resolved', '2026-12-04 19:59:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `freelancer_services`
--

DROP TABLE IF EXISTS `freelancer_services`;
CREATE TABLE `freelancer_services` (
  `freelancer_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `rate` decimal(10,2) NOT NULL CHECK (`rate` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `freelancer_services`:
--   `freelancer_id`
--       `users` -> `user_id`
--   `service_id`
--       `ai_services` -> `service_id`
--

--
-- Dumping data for table `freelancer_services`
--

INSERT INTO `freelancer_services` (`freelancer_id`, `service_id`, `rate`) VALUES
(1, 1, 100.00),
(1, 3, 100.00),
(1, 6, 150.00),
(1, 7, 200.00),
(2, 1, 100.00),
(2, 3, 100.00),
(2, 5, 180.00),
(2, 6, 150.00),
(3, 1, 100.00),
(3, 3, 100.00),
(3, 5, 180.00),
(3, 9, 250.00),
(5, 1, 100.00),
(5, 2, 250.00),
(5, 3, 100.00),
(5, 7, 200.00),
(7, 1, 100.00),
(7, 2, 300.00),
(7, 3, 100.00),
(7, 4, 280.00),
(8, 1, 100.00),
(8, 3, 100.00),
(8, 8, 220.00),
(8, 10, 300.00),
(11, 1, 100.00),
(11, 3, 100.00),
(11, 5, 200.00),
(11, 10, 300.00);

-- --------------------------------------------------------

--
-- Table structure for table `freelancer_skills`
--

DROP TABLE IF EXISTS `freelancer_skills`;
CREATE TABLE `freelancer_skills` (
  `freelancer_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `proficiency` enum('beginner','intermediate','expert') DEFAULT 'intermediate'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `freelancer_skills`:
--   `freelancer_id`
--       `users` -> `user_id`
--   `skill_id`
--       `ai_skills` -> `skill_id`
--

--
-- Dumping data for table `freelancer_skills`
--

INSERT INTO `freelancer_skills` (`freelancer_id`, `skill_id`, `proficiency`) VALUES
(1, 1, 'intermediate'),
(1, 3, 'intermediate'),
(1, 4, 'intermediate'),
(1, 6, 'intermediate'),
(1, 8, 'intermediate'),
(1, 9, 'beginner'),
(2, 1, 'intermediate'),
(2, 2, 'intermediate'),
(2, 3, 'intermediate'),
(2, 4, 'intermediate'),
(2, 5, 'intermediate'),
(2, 6, 'intermediate'),
(2, 8, 'beginner'),
(2, 9, 'intermediate'),
(3, 1, 'intermediate'),
(3, 3, 'intermediate'),
(3, 4, 'intermediate'),
(3, 7, 'intermediate'),
(3, 8, 'intermediate'),
(3, 9, 'beginner'),
(3, 10, 'intermediate'),
(5, 1, 'intermediate'),
(5, 3, 'intermediate'),
(5, 11, 'intermediate'),
(5, 12, 'intermediate'),
(5, 13, 'intermediate'),
(5, 14, 'intermediate'),
(7, 1, 'intermediate'),
(7, 2, 'intermediate'),
(7, 3, 'intermediate'),
(7, 4, 'beginner'),
(7, 5, 'intermediate'),
(7, 11, 'intermediate'),
(7, 12, 'intermediate'),
(7, 13, 'intermediate'),
(7, 14, 'intermediate'),
(8, 1, 'intermediate'),
(8, 2, 'intermediate'),
(8, 3, 'intermediate'),
(8, 5, 'intermediate'),
(8, 7, 'intermediate'),
(8, 9, 'intermediate'),
(8, 10, 'beginner'),
(11, 1, 'intermediate'),
(11, 3, 'intermediate'),
(11, 4, 'intermediate'),
(11, 6, 'intermediate'),
(11, 7, 'intermediate'),
(11, 8, 'intermediate'),
(11, 9, 'intermediate');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('pending','completed','failed') DEFAULT 'pending',
  `payment_date` timestamp NULL DEFAULT current_timestamp(),
  `assignment_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `payments`:
--   `assignment_id`
--       `assignments` -> `assignment_id`
--   `project_id`
--       `projects` -> `project_id`
--

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `project_id`, `amount`, `payment_method`, `payment_status`, `payment_date`, `assignment_id`) VALUES
(1, 1, 25000.00, 'Bank Transfer', 'completed', '2026-11-30 00:00:00', 1),
(2, 2, 70000.00, 'Credit Card', 'pending', '2026-12-01 00:00:00', NULL),
(3, 3, 85000.00, 'PayPal', 'pending', '2026-12-02 00:00:00', NULL),
(4, 4, 55000.00, 'Bank Transfer', 'pending', '2026-12-03 00:00:00', NULL),
(5, 5, 22000.00, 'Credit Card', 'pending', '2026-12-04 00:00:00', NULL),
(6, 6, 40000.00, 'PayPal', 'failed', '2026-12-05 00:00:00', NULL),
(7, 7, 50000.00, 'Bank Transfer', 'pending', '2026-12-06 00:00:00', NULL),
(8, 8, 28000.00, 'Credit Card', 'pending', '2026-12-07 00:00:00', NULL),
(9, 9, 75000.00, 'PayPal', 'pending', '2026-12-08 00:00:00', NULL),
(10, 10, 45000.00, 'Bank Transfer', 'pending', '2026-12-09 00:00:00', NULL);

--
-- Triggers `payments`
--
DELIMITER $$

DROP PROCEDURE IF EXISTS sync_assignment_payment$$
CREATE PROCEDURE sync_assignment_payment(IN p_assignment_id INT)
BEGIN
    DECLARE v_agreed  DECIMAL(10,2);
    DECLARE v_project INT;
    DECLARE v_paid    DECIMAL(10,2);

    SELECT agreed_amount, project_id
      INTO v_agreed, v_project
      FROM assignments
     WHERE assignment_id = p_assignment_id;

    SELECT COALESCE(SUM(amount), 0)
      INTO v_paid
      FROM payments
     WHERE assignment_id = p_assignment_id
       AND payment_status = 'completed';

    -- Only close the work once the agreed amount is fully paid
    IF v_paid >= v_agreed THEN
        UPDATE assignments
           SET status = 'completed', end_date = CURRENT_DATE
         WHERE assignment_id = p_assignment_id;

        UPDATE projects
           SET status = 'completed'
         WHERE project_id = v_project;
    END IF;
END$$

DROP TRIGGER IF EXISTS trg_payment_after_insert$$
CREATE TRIGGER trg_payment_after_insert AFTER INSERT ON payments
FOR EACH ROW
BEGIN
    IF NEW.payment_status = 'completed' AND NEW.assignment_id IS NOT NULL THEN
        CALL sync_assignment_payment(NEW.assignment_id);
    END IF;
END$$

DROP TRIGGER IF EXISTS trg_payment_after_update$$
CREATE TRIGGER trg_payment_after_update AFTER UPDATE ON payments
FOR EACH ROW
BEGIN
    IF NEW.payment_status = 'completed'
       AND OLD.payment_status <> 'completed'
       AND NEW.assignment_id IS NOT NULL THEN
        CALL sync_assignment_payment(NEW.assignment_id);
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
CREATE TABLE `projects` (
  `project_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `project_title` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `required_skills` varchar(255) DEFAULT NULL,
  `budget` decimal(10,2) NOT NULL,
  `deadline` date NOT NULL,
  `status` enum('open','in_progress','completed') DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `projects`:
--   `client_id`
--       `users` -> `user_id`
--

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`project_id`, `client_id`, `project_title`, `description`, `required_skills`, `budget`, `deadline`, `status`, `created_at`) VALUES
(1, 6, 'AI Chatbot Development', 'I need an AI chatbot for my business website.', 'Python, Machine Learning, NLP', 50000.00, '2026-12-15', 'completed', '2026-11-29 13:36:07'),
(2, 6, 'E-commerce Website', 'Develop an online shopping website.', 'PHP, MySQL, HTML, CSS', 75000.00, '2027-01-15', 'open', '2026-12-02 12:56:06'),
(3, 9, 'Mobile App Development', 'Create a mobile application for business.', 'Flutter, Dart, Firebase', 90000.00, '2027-01-20', 'open', '2026-12-02 12:56:06'),
(4, 10, 'AI Chatbot System', 'Build an AI chatbot for customer support.', 'Python, NLP, Machine Learning', 60000.00, '2027-01-25', 'open', '2026-12-02 12:56:06'),
(5, 6, 'Portfolio Website', 'Create a personal portfolio website.', 'HTML, CSS, JavaScript', 25000.00, '2027-01-10', 'open', '2026-12-02 12:56:06'),
(6, 9, 'Database Management System', 'Develop a database management solution.', 'MySQL, PHP, SQL', 45000.00, '2027-02-01', 'open', '2026-12-02 12:56:06'),
(7, 10, 'Data Analysis Project', 'Analyze business data and generate reports.', 'Python, Pandas, Data Analysis', 55000.00, '2027-02-05', 'open', '2026-12-02 12:56:06'),
(8, 6, 'UI UX Design', 'Design a modern user-friendly website interface.', 'Figma, UI Design, UX Design', 30000.00, '2027-02-10', 'open', '2026-12-02 12:56:06'),
(9, 9, 'Machine Learning Model', 'Develop a prediction model using machine learning.', 'Python, Scikit-learn, ML', 80000.00, '2027-02-15', 'open', '2026-12-02 12:56:06'),
(10, 10, 'Business Website', 'Develop a responsive business website.', 'HTML, CSS, PHP, MySQL', 50000.00, '2027-02-20', 'open', '2026-12-02 12:56:06');

-- --------------------------------------------------------

--
-- Stand-in structure for view `project_payment_details`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `project_payment_details`;
CREATE TABLE `project_payment_details` (
`project_id` int(11)
,`project_title` varchar(150)
,`client_name` varchar(100)
,`amount` decimal(10,2)
,`payment_method` varchar(50)
,`payment_status` enum('pending','completed','failed')
,`payment_date` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `project_proposal_details`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `project_proposal_details`;
CREATE TABLE `project_proposal_details` (
`project_id` int(11)
,`project_title` varchar(150)
,`freelancer_name` varchar(100)
,`proposed_budget` decimal(10,2)
,`duration` int(11)
,`proposal_status` enum('pending','accepted','rejected')
,`submitted_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `project_skills`
--

DROP TABLE IF EXISTS `project_skills`;
CREATE TABLE `project_skills` (
  `project_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `project_skills`:
--   `project_id`
--       `projects` -> `project_id`
--   `skill_id`
--       `ai_skills` -> `skill_id`
--

--
-- Dumping data for table `project_skills`
--

INSERT INTO `project_skills` (`project_id`, `skill_id`) VALUES
(1, 1),
(1, 3),
(1, 4),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(3, 15),
(3, 16),
(3, 17),
(4, 1),
(4, 3),
(4, 4),
(5, 13),
(5, 14),
(5, 18),
(6, 11),
(6, 12),
(6, 19),
(7, 3),
(7, 7),
(7, 20),
(8, 21),
(8, 22),
(8, 23),
(9, 1),
(9, 3),
(9, 24),
(10, 11),
(10, 12),
(10, 13),
(10, 14);

-- --------------------------------------------------------

--
-- Table structure for table `proposals`
--

DROP TABLE IF EXISTS `proposals`;
CREATE TABLE `proposals` (
  `proposal_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `freelancer_id` int(11) NOT NULL,
  `proposal_description` text NOT NULL,
  `proposed_budget` decimal(10,2) NOT NULL,
  `duration` int(11) NOT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `submitted_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `proposals`:
--   `project_id`
--       `projects` -> `project_id`
--   `freelancer_id`
--       `users` -> `user_id`
--

--
-- Dumping data for table `proposals`
--

INSERT INTO `proposals` (`proposal_id`, `project_id`, `freelancer_id`, `proposal_description`, `proposed_budget`, `duration`, `status`, `submitted_at`) VALUES
(1, 1, 5, 'I am an experienced software developer with knowledge of Python and AI development. I can build a user-friendly AI chatbot that understands user questions and provides accurate responses. I will focus on creating an efficient and reliable solution within the agreed deadline.', 25000.00, 14, 'accepted', '2026-11-29 14:32:20'),
(3, 2, 7, 'I can develop a professional e-commerce website.', 70000.00, 20, 'pending', '2026-12-02 12:56:50'),
(4, 3, 8, 'I have experience in Flutter mobile app development.', 85000.00, 30, 'pending', '2026-12-02 12:56:50'),
(5, 4, 11, 'I can build an AI chatbot using Python and NLP.', 55000.00, 15, 'pending', '2026-12-02 12:56:50'),
(6, 5, 7, 'I can design a responsive portfolio website.', 22000.00, 10, 'pending', '2026-12-02 12:56:50'),
(7, 6, 8, 'I have strong experience in MySQL database development.', 40000.00, 18, 'pending', '2026-12-02 12:56:50'),
(8, 7, 11, 'I can analyze datasets and create detailed reports.', 50000.00, 14, 'pending', '2026-12-02 12:56:50'),
(9, 8, 7, 'I can create a modern UI UX design using Figma.', 28000.00, 12, 'pending', '2026-12-02 12:56:50'),
(10, 9, 8, 'I can develop a machine learning prediction model.', 75000.00, 25, 'pending', '2026-12-02 12:56:50'),
(11, 2, 5, 'I can develop a responsive e-commerce website using PHP, MySQL, HTML and CSS.', 70000.00, 20, 'pending', '2026-12-03 22:00:56'),
(12, 3, 5, 'I can develop a responsive e-commerce website using PHP, MySQL, HTML and CSS. I will create a user-friendly interface with product management and database integration.', 70000.00, 20, 'pending', '2026-12-03 22:10:07');

--
-- Triggers `proposals`
--
DROP TRIGGER IF EXISTS `prevent_duplicate_proposal`;
DELIMITER $$
CREATE TRIGGER `prevent_duplicate_proposal` BEFORE INSERT ON `proposals` FOR EACH ROW BEGIN
    IF EXISTS (
        SELECT 1
        FROM proposals
        WHERE project_id = NEW.project_id
        AND freelancer_id = NEW.freelancer_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'You have already submitted a proposal for this project';
    END IF;
END
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `update_project_after_accept`;
DELIMITER $$
CREATE TRIGGER `update_project_after_accept` AFTER UPDATE ON `proposals` FOR EACH ROW BEGIN
    IF NEW.status = 'accepted'
       AND OLD.status <> 'accepted' THEN

        UPDATE projects
        SET status = 'in_progress'
        WHERE project_id = NEW.project_id;

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `reviewer_id` int(11) NOT NULL,
  `reviewee_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `review_date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `reviews`:
--   `assignment_id`
--       `assignments` -> `assignment_id`
--   `reviewer_id`
--       `users` -> `user_id`
--   `reviewee_id`
--       `users` -> `user_id`
--

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`review_id`, `assignment_id`, `reviewer_id`, `reviewee_id`, `rating`, `comment`, `review_date`) VALUES
(1, 1, 6, 5, 5, 'Good quality work and professional service.', '2026-12-03 11:50:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `account_type` enum('freelancer','client','admin','manager') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- RELATIONSHIPS FOR TABLE `users`:
--

--
-- Dumping data for table `users`
--
INSERT INTO `users` (`user_id`, `full_name`, `email`, `account_type`, `password`, `created_at`) VALUES
(1, 'Demo User 1', 'demo1@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-11-28 15:47:16'),
(2, 'Demo User 2', 'demo2@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-11-28 15:53:43'),
(3, 'Demo User 3', 'demo3@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-11-29 07:48:51'),
(5, 'Demo User 5', 'demo5@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-11-29 07:49:37'),
(6, 'Demo User 6', 'demo6@example.com', 'client', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-11-29 07:51:51'),
(7, 'Demo User 7', 'demo7@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-02 07:24:43'),
(8, 'Demo User 8', 'demo8@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-02 07:24:43'),
(9, 'Demo User 9', 'demo9@example.com', 'client', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-02 07:24:43'),
(10, 'Demo User 10', 'demo10@example.com', 'client', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-02 07:24:43'),
(11, 'Demo User 11', 'demo11@example.com', 'freelancer', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-02 07:24:43'),
(12, 'Demo Admin', 'admin@example.com', 'admin', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-04 10:04:22'),
(13, 'Demo Manager', 'manager@example.com', 'manager', '$2y$12$PNk7AEYNih33/QQs4Sxw5eF4UOSdHE0aO8wbgDu1hqaRh3OO0WRd.', '2026-12-04 10:53:25');

--
-- Indexes for dumped tables
--
-- Indexes for table `ai_services`
--
ALTER TABLE `ai_services`
  ADD PRIMARY KEY (`service_id`),
  ADD UNIQUE KEY `service_name` (`service_name`);

--
-- Indexes for table `ai_skills`
--
ALTER TABLE `ai_skills`
  ADD PRIMARY KEY (`skill_id`),
  ADD UNIQUE KEY `skill_name` (`skill_name`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `project_id` (`project_id`),
  ADD KEY `freelancer_id` (`freelancer_id`),
  ADD KEY `proposal_id` (`proposal_id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `fk_complaint_assignment` (`assignment_id`),
  ADD KEY `fk_complaint_reporter` (`reported_by`),
  ADD KEY `fk_complaint_accused` (`reported_against`);

--
-- Indexes for table `freelancer_services`
--
ALTER TABLE `freelancer_services`
  ADD PRIMARY KEY (`freelancer_id`,`service_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `freelancer_skills`
--
ALTER TABLE `freelancer_skills`
  ADD PRIMARY KEY (`freelancer_id`,`skill_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `fk_payment_assignment` (`assignment_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`project_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `project_skills`
--
ALTER TABLE `project_skills`
  ADD PRIMARY KEY (`project_id`,`skill_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `proposals`
--
ALTER TABLE `proposals`
  ADD PRIMARY KEY (`proposal_id`),
  ADD UNIQUE KEY `unique_project_freelancer` (`project_id`,`freelancer_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `freelancer_id` (`freelancer_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `unique_assignment_review_pair` (`assignment_id`,`reviewer_id`,`reviewee_id`),
  ADD KEY `reviewer_id` (`reviewer_id`),
  ADD KEY `reviewee_id` (`reviewee_id`);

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
-- AUTO_INCREMENT for table `ai_services`
--
ALTER TABLE `ai_services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `ai_skills`
--
ALTER TABLE `ai_skills`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `proposals`
--
ALTER TABLE `proposals`
  MODIFY `proposal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

-- --------------------------------------------------------

--
-- Structure for view `project_payment_details`
--
DROP TABLE IF EXISTS `project_payment_details`;

DROP VIEW IF EXISTS `project_payment_details`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY INVOKER VIEW `project_payment_details`  AS SELECT `p`.`project_id` AS `project_id`, `p`.`project_title` AS `project_title`, `u`.`full_name` AS `client_name`, `py`.`amount` AS `amount`, `py`.`payment_method` AS `payment_method`, `py`.`payment_status` AS `payment_status`, `py`.`payment_date` AS `payment_date` FROM ((`projects` `p` join `users` `u` on(`p`.`client_id` = `u`.`user_id`)) join `payments` `py` on(`p`.`project_id` = `py`.`project_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `project_proposal_details`
--
DROP TABLE IF EXISTS `project_proposal_details`;

DROP VIEW IF EXISTS `project_proposal_details`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY INVOKER VIEW `project_proposal_details`  AS SELECT `p`.`project_id` AS `project_id`, `p`.`project_title` AS `project_title`, `u`.`full_name` AS `freelancer_name`, `pr`.`proposed_budget` AS `proposed_budget`, `pr`.`duration` AS `duration`, `pr`.`status` AS `proposal_status`, `pr`.`submitted_at` AS `submitted_at` FROM ((`projects` `p` join `proposals` `pr` on(`p`.`project_id` = `pr`.`project_id`)) join `users` `u` on(`pr`.`freelancer_id` = `u`.`user_id`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `assignments_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`),
  ADD CONSTRAINT `assignments_ibfk_2` FOREIGN KEY (`freelancer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `assignments_ibfk_3` FOREIGN KEY (`proposal_id`) REFERENCES `proposals` (`proposal_id`);

--
-- Constraints for table `complaints`
--
ALTER TABLE `complaints`
  ADD CONSTRAINT `fk_complaint_accused` FOREIGN KEY (`reported_against`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_complaint_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_complaint_reporter` FOREIGN KEY (`reported_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `freelancer_services`
--
ALTER TABLE `freelancer_services`
  ADD CONSTRAINT `freelancer_services_ibfk_1` FOREIGN KEY (`freelancer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `freelancer_services_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `ai_services` (`service_id`);

--
-- Constraints for table `freelancer_skills`
--
ALTER TABLE `freelancer_skills`
  ADD CONSTRAINT `freelancer_skills_ibfk_1` FOREIGN KEY (`freelancer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `freelancer_skills_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `ai_skills` (`skill_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`);

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `project_skills`
--
ALTER TABLE `project_skills`
  ADD CONSTRAINT `project_skills_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`),
  ADD CONSTRAINT `project_skills_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `ai_skills` (`skill_id`);

--
-- Constraints for table `proposals`
--
ALTER TABLE `proposals`
  ADD CONSTRAINT `proposals_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`),
  ADD CONSTRAINT `proposals_ibfk_2` FOREIGN KEY (`freelancer_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`reviewee_id`) REFERENCES `users` (`user_id`);
--
-- Additional integrity constraints
--
ALTER TABLE projects
  ADD CONSTRAINT chk_project_budget CHECK (budget > 0);

ALTER TABLE proposals
  ADD CONSTRAINT chk_proposal_budget   CHECK (proposed_budget > 0),
  ADD CONSTRAINT chk_proposal_duration CHECK (duration > 0);

ALTER TABLE payments
  ADD CONSTRAINT chk_payment_amount CHECK (amount > 0);

ALTER TABLE reviews
  ADD CONSTRAINT chk_review_not_self CHECK (reviewer_id <> reviewee_id);

ALTER TABLE complaints
  ADD CONSTRAINT chk_complaint_not_self CHECK (reported_by <> reported_against);

SET FOREIGN_KEY_CHECKS=1;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
