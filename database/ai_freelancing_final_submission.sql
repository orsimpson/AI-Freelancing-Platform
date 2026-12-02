-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 08:37 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ai_freelancing_submission`
--
CREATE DATABASE IF NOT EXISTS `ai_freelancing_submission` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ai_freelancing_submission`;

DELIMITER $$
--
-- Procedures
--
DROP PROCEDURE IF EXISTS `get_client_projects`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_client_projects` (IN `p_client_id` INT)   BEGIN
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
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_project_proposals` (IN `p_project_id` INT)   BEGIN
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
DROP FUNCTION IF EXISTS `get_proposal_count`$$
CREATE DEFINER=`root`@`localhost` FUNCTION `get_proposal_count` (`p_project_id` INT) RETURNS INT(11) DETERMINISTIC READS SQL DATA BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM proposals
    WHERE project_id = p_project_id;

    RETURN total;
END$$

DROP FUNCTION IF EXISTS `get_total_project_payment`$$
CREATE DEFINER=`root`@`localhost` FUNCTION `get_total_project_payment` (`p_project_id` INT) RETURNS DECIMAL(10,2) DETERMINISTIC READS SQL DATA BEGIN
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
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('pending','completed','failed') DEFAULT 'pending',
  `payment_date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `project_id`, `amount`, `payment_method`, `payment_status`, `payment_date`) VALUES
(1, 1, 25000.00, 'Bank Transfer', 'completed', '2026-11-29 18:30:00'),
(2, 2, 70000.00, 'Credit Card', 'pending', '2026-11-30 18:30:00'),
(3, 3, 85000.00, 'PayPal', 'completed', '2026-12-01 18:30:00'),
(4, 4, 55000.00, 'Bank Transfer', 'pending', '2026-12-02 18:30:00'),
(5, 5, 22000.00, 'Credit Card', 'completed', '2026-12-03 18:30:00'),
(6, 6, 40000.00, 'PayPal', 'failed', '2026-12-04 18:30:00'),
(7, 7, 50000.00, 'Bank Transfer', 'completed', '2026-12-05 18:30:00'),
(8, 8, 28000.00, 'Credit Card', 'pending', '2026-12-06 18:30:00'),
(9, 9, 75000.00, 'PayPal', 'completed', '2026-12-07 18:30:00'),
(10, 10, 45000.00, 'Bank Transfer', 'pending', '2026-12-08 18:30:00');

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
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`project_id`, `client_id`, `project_title`, `description`, `required_skills`, `budget`, `deadline`, `status`, `created_at`) VALUES
(1, 6, 'AI Chatbot Development', 'I need an AI chatbot for my business website.', 'Python, Machine Learning, NLP', 50000.00, '2026-12-15', 'open', '2026-11-29 08:06:07'),
(2, 6, 'E-commerce Website', 'Develop an online shopping website.', 'PHP, MySQL, HTML, CSS', 75000.00, '2027-01-15', 'open', '2026-12-02 07:26:06'),
(3, 9, 'Mobile App Development', 'Create a mobile application for business.', 'Flutter, Dart, Firebase', 90000.00, '2027-01-20', 'open', '2026-12-02 07:26:06'),
(4, 10, 'AI Chatbot System', 'Build an AI chatbot for customer support.', 'Python, NLP, Machine Learning', 60000.00, '2027-01-25', 'open', '2026-12-02 07:26:06'),
(5, 6, 'Portfolio Website', 'Create a personal portfolio website.', 'HTML, CSS, JavaScript', 25000.00, '2027-01-10', 'completed', '2026-12-02 07:26:06'),
(6, 9, 'Database Management System', 'Develop a database management solution.', 'MySQL, PHP, SQL', 45000.00, '2027-02-01', 'in_progress', '2026-12-02 07:26:06'),
(7, 10, 'Data Analysis Project', 'Analyze business data and generate reports.', 'Python, Pandas, Data Analysis', 55000.00, '2027-02-05', 'open', '2026-12-02 07:26:06'),
(8, 6, 'UI UX Design', 'Design a modern user-friendly website interface.', 'Figma, UI Design, UX Design', 30000.00, '2027-02-10', 'open', '2026-12-02 07:26:06'),
(9, 9, 'Machine Learning Model', 'Develop a prediction model using machine learning.', 'Python, Scikit-learn, ML', 80000.00, '2027-02-15', 'open', '2026-12-02 07:26:06'),
(10, 10, 'Business Website', 'Develop a responsive business website.', 'HTML, CSS, PHP, MySQL', 50000.00, '2027-02-20', 'open', '2026-12-02 07:26:06');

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
-- Dumping data for table `proposals`
--

INSERT INTO `proposals` (`proposal_id`, `project_id`, `freelancer_id`, `proposal_description`, `proposed_budget`, `duration`, `status`, `submitted_at`) VALUES
(1, 1, 5, 'I am an experienced software developer with knowledge of Python and AI development. I can build a user-friendly AI chatbot that understands user questions and provides accurate responses. I will focus on creating an efficient and reliable solution within the agreed deadline.', 25000.00, 14, 'accepted', '2026-11-29 09:02:20'),
(2, 1, 5, 'I can develop an AI chatbot with user-friendly features.', 30000.00, 20, 'rejected', '2026-11-29 15:43:29'),
(3, 2, 7, 'I can develop a professional e-commerce website.', 70000.00, 20, 'pending', '2026-12-02 07:26:50'),
(4, 3, 8, 'I have experience in Flutter mobile app development.', 85000.00, 30, 'pending', '2026-12-02 07:26:50'),
(5, 4, 11, 'I can build an AI chatbot using Python and NLP.', 55000.00, 15, 'pending', '2026-12-02 07:26:50'),
(6, 5, 7, 'I can design a responsive portfolio website.', 22000.00, 10, 'pending', '2026-12-02 07:26:50'),
(7, 6, 8, 'I have strong experience in MySQL database development.', 40000.00, 18, 'pending', '2026-12-02 07:26:50'),
(8, 7, 11, 'I can analyze datasets and create detailed reports.', 50000.00, 14, 'pending', '2026-12-02 07:26:50'),
(9, 8, 7, 'I can create a modern UI UX design using Figma.', 28000.00, 12, 'pending', '2026-12-02 07:26:50'),
(10, 9, 8, 'I can develop a machine learning prediction model.', 75000.00, 25, 'pending', '2026-12-02 07:26:50');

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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `account_type` enum('freelancer','client') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `account_type`, `password`, `created_at`) VALUES
(1, 'Test User', 'testuser@gmail.com', 'freelancer', '$2y$12$qHJQ0ZPTZ247IsKILVQdAeFIxnojreG8Fm1AxnGmFLy.EKT54X.8u', '2026-11-28 15:47:16'),
(2, 'Oshini Test', 'oshinitest@gmail.com', 'freelancer', '$2y$12$XIGtke6Z1TG.wINOYfR7x.cPNAxfbfR6b.7rVyBR8HhJLqQPc.5ha', '2026-11-28 15:53:43'),
(3, 'Test Freelancer', 'freelancer@gmail.com', 'freelancer', '$2y$12$3.jsx7srJqlDeq1evPYCnOE8eLheB09ZoL.ycCAQ0JKUkyDhup8De', '2026-11-29 07:48:51'),
(5, 'Test Freelancer', 'freelancer2@gmail.com', 'freelancer', '$2y$12$LMvzmNdUhZ6FomLjcm8i2egAXB8dCQjhNftY0P5mWtOKflQ9WcAwG', '2026-11-29 07:49:37'),
(6, 'Test Client', 'client2@gmail.com', 'client', '$2y$12$LjVzG/ObsOA8lekizyOEk.B.yVblLN26BwZuZXYsDdQLjBRGGfeUW', '2026-11-29 07:51:51'),
(7, 'Nimal Perera', 'nimal@example.com', 'freelancer', '$2y$10$examplehash', '2026-12-02 07:24:43'),
(8, 'Kamal Silva', 'kamal@example.com', 'freelancer', '$2y$10$examplehash', '2026-12-02 07:24:43'),
(9, 'Saman Fernando', 'saman@example.com', 'client', '$2y$10$examplehash', '2026-12-02 07:24:43'),
(10, 'Amali Jayasuriya', 'amali@example.com', 'client', '$2y$10$examplehash', '2026-12-02 07:24:43'),
(11, 'Tharushi Silva', 'tharushi@example.com', 'freelancer', '$2y$10$examplehash', '2026-12-02 07:24:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`project_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `proposals`
--
ALTER TABLE `proposals`
  ADD PRIMARY KEY (`proposal_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `freelancer_id` (`freelancer_id`);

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
  MODIFY `proposal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

-- --------------------------------------------------------

--
-- Structure for view `project_payment_details`
--
DROP TABLE IF EXISTS `project_payment_details`;

DROP VIEW IF EXISTS `project_payment_details`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `project_payment_details`  AS SELECT `p`.`project_id` AS `project_id`, `p`.`project_title` AS `project_title`, `u`.`full_name` AS `client_name`, `py`.`amount` AS `amount`, `py`.`payment_method` AS `payment_method`, `py`.`payment_status` AS `payment_status`, `py`.`payment_date` AS `payment_date` FROM ((`projects` `p` join `users` `u` on(`p`.`client_id` = `u`.`user_id`)) join `payments` `py` on(`p`.`project_id` = `py`.`project_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `project_proposal_details`
--
DROP TABLE IF EXISTS `project_proposal_details`;

DROP VIEW IF EXISTS `project_proposal_details`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `project_proposal_details`  AS SELECT `p`.`project_id` AS `project_id`, `p`.`project_title` AS `project_title`, `u`.`full_name` AS `freelancer_name`, `pr`.`proposed_budget` AS `proposed_budget`, `pr`.`duration` AS `duration`, `pr`.`status` AS `proposal_status`, `pr`.`submitted_at` AS `submitted_at` FROM ((`projects` `p` join `proposals` `pr` on(`p`.`project_id` = `pr`.`project_id`)) join `users` `u` on(`pr`.`freelancer_id` = `u`.`user_id`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`);

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `proposals`
--
ALTER TABLE `proposals`
  ADD CONSTRAINT `proposals_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`),
  ADD CONSTRAINT `proposals_ibfk_2` FOREIGN KEY (`freelancer_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
