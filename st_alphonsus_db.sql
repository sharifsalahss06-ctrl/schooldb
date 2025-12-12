-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2025 at 12:53 AM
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
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"st_alphonsus_db\",\"table\":\"teachers\"},{\"db\":\"st_alphonsus_db\",\"table\":\"pupils\"},{\"db\":\"st_alphonsus_db\",\"table\":\"dinner_money\"},{\"db\":\"st_alphonsus_db\",\"table\":\"classes\"},{\"db\":\"st_alphonsus_db\",\"table\":\"teachingassistants\"},{\"db\":\"st_alphonsus_db\",\"table\":\"parents\"},{\"db\":\"st_alphonsus_db\",\"table\":\"class_ta_link\"},{\"db\":\"st_alphonsus_db\",\"table\":\"dinnermoney\"},{\"db\":\"st_alphonsus_db\",\"table\":\"pupil_parent_link\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2025-12-06 17:48:54', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"en_GB\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `st_alphonsus_db`
--
CREATE DATABASE IF NOT EXISTS `st_alphonsus_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `st_alphonsus_db`;

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`user_id`, `username`, `password_hash`) VALUES
(1, 'admin', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(2, 'headteacher', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6');

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `class_id` int(11) NOT NULL,
  `class_name` varchar(50) NOT NULL,
  `capacity` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`class_id`, `class_name`, `capacity`, `teacher_id`) VALUES
(1, 'Reception A', 30, 1),
(2, 'Reception B', 30, 2),
(3, 'Year One', 30, 3),
(4, 'Year Two', 30, 4),
(5, 'Year Three', 32, 5),
(6, 'Year Four', 32, 6),
(7, 'Year Five', 32, 7),
(8, 'Year Six', 32, 8),
(9, 'Support Group A', 15, 9),
(10, 'Support Group B', 15, 10),
(11, 'Art Club', 20, 11),
(12, 'Music Class', 20, 12),
(13, 'Sports Team A', 25, 13),
(14, 'Sports Team B', 25, 14),
(15, 'Maths Club', 15, 15),
(16, 'English Club', 15, 16),
(17, 'Science Club', 15, 17),
(18, 'Drama Club', 20, 18),
(19, 'History Group', 20, 19),
(20, 'Coding Club', 15, 20);

-- --------------------------------------------------------

--
-- Table structure for table `library_books`
--

CREATE TABLE `library_books` (
  `book_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `author` varchar(100) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `status` enum('Available','On Loan','Lost') DEFAULT 'Available',
  `borrowed_by_pupil_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `library_books`
--

INSERT INTO `library_books` (`book_id`, `title`, `author`, `isbn`, `status`, `borrowed_by_pupil_id`) VALUES
(1, 'The Hobbit', 'J.R.R. Tolkien', '978-0007525492', 'Available', NULL),
(2, 'Harry Potter 1', 'J.K. Rowling', '978-0747532743', 'On Loan', 1),
(3, 'Matilda', 'Roald Dahl', '978-0141365466', 'Available', NULL),
(4, 'The BFG', 'Roald Dahl', '978-0141365497', 'Available', NULL),
(5, 'Charlotte\'s Web', 'E.B. White', '978-0064400558', 'Available', NULL),
(6, 'Wonder', 'R.J. Palacio', '978-0375869020', 'On Loan', 2),
(7, 'Holes', 'Louis Sachar', '978-0440414803', 'Available', NULL),
(8, 'The Gruffalo', 'Julia Donaldson', '978-0333710937', 'Available', NULL),
(9, 'Gangsta Granny', 'David Walliams', '978-0007371464', 'Lost', 1),
(10, 'Percy Jackson 1', 'Rick Riordan', '978-0141346809', 'Available', NULL),
(11, 'Northern Lights', 'Philip Pullman', '978-1407130224', 'Available', NULL),
(12, 'The Cat in the Hat', 'Dr. Seuss', '978-0007158447', 'Available', NULL),
(13, 'Green Eggs and Ham', 'Dr. Seuss', '978-0007158461', 'Available', NULL),
(14, 'The Very Hungry Caterpillar', 'Eric Carle', '978-0140569322', 'On Loan', 3),
(15, 'Goodnight Mister Tom', 'Michelle Magorian', '978-0141354804', 'Available', NULL),
(16, 'War Horse', 'Michael Morpurgo', '978-1405226660', 'Available', NULL),
(17, 'The Lion, The Witch, The Wardrobe', 'C.S. Lewis', '978-0007323128', 'Available', NULL),
(18, 'Diary of a Wimpy Kid', 'Jeff Kinney', '978-0141324906', 'On Loan', 4),
(19, 'Artemis Fowl', 'Eoin Colfer', '978-0141339092', 'Available', NULL),
(20, 'Alex Rider: Stormbreaker', 'Anthony Horowitz', '978-1406360196', 'On Loan', 16);

-- --------------------------------------------------------

--
-- Table structure for table `parents`
--

CREATE TABLE `parents` (
  `parent_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `email` varchar(100) NOT NULL,
  `telephone` varchar(15) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parents`
--

INSERT INTO `parents` (`parent_id`, `full_name`, `address`, `email`, `telephone`, `username`, `password`) VALUES
(1, 'John Doe', '12 Maple St', 'john.doe@email.test', '07800111222', 'jdoe', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(2, 'Jane Doe', '12 Maple St', 'jane.doe@email.test', '07800111223', 'jane_d', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(3, 'Peter Pan', '34 Neverland Ln', 'peter.pan@email.test', '07800111224', 'ppan', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(4, 'Mary Poppins', '1 Cherry Tree Ln', 'mary.p@email.test', '07800111225', 'mpoppins', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(5, 'Clark Kent', '100 Daily Planet', 'c.kent@email.test', '07800111226', 'ckent', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(6, 'Lois Lane', '100 Daily Planet', 'l.lane@email.test', '07800111227', 'llane', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(7, 'Bruce Wayne', 'Wayne Manor', 'b.wayne@email.test', '07800111228', 'bwayne', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(8, 'Diana Prince', 'Themyscira Rd', 'd.prince@email.test', '07800111229', 'dprince', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(9, 'Tony Stark', 'Stark Tower', 't.stark@email.test', '07800111230', 'tstark', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(10, 'Pepper Potts', 'Stark Tower', 'p.potts@email.test', '07800111231', 'ppotts', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(11, 'Steve Rogers', 'Brooklyn Apt 4', 's.rogers@email.test', '07800111232', 'srogers', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(12, 'Natasha Romanoff', 'Unknown Address', 'n.romanoff@email.test', '07800111233', 'nromanoff', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(13, 'Bruce Banner', 'Lab 4', 'b.banner@email.test', '07800111234', 'bbanner', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(14, 'Thor Odinson', 'Asgard Dr', 'thor@email.test', '07800111235', 'thor', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(15, 'Wanda Maximoff', 'Westview', 'wanda@email.test', '07800111236', 'wmaximoff', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(16, 'Vision', 'Westview', 'vision@email.test', '07800111237', 'vision', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(17, 'Sam Wilson', 'Airbase 1', 's.wilson@email.test', '07800111238', 'swilson', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(18, 'Bucky Barnes', 'Safehouse 9', 'b.barnes@email.test', '07800111239', 'bbarnes', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(19, 'Scott Lang', 'San Fran', 's.lang@email.test', '07800111240', 'slang', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(20, 'Hope Van Dyne', 'San Fran', 'h.vandyne@email.test', '07800111241', 'hvandyne', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6');

-- --------------------------------------------------------

--
-- Table structure for table `parent_pupil`
--

CREATE TABLE `parent_pupil` (
  `link_id` int(11) NOT NULL,
  `parent_id` int(11) NOT NULL,
  `pupil_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parent_pupil`
--

INSERT INTO `parent_pupil` (`link_id`, `parent_id`, `pupil_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 1, 2),
(4, 2, 2),
(5, 3, 3),
(6, 4, 4),
(7, 5, 5),
(8, 6, 5),
(9, 7, 6),
(10, 8, 7),
(11, 9, 8),
(12, 10, 8),
(13, 11, 9),
(14, 12, 10),
(15, 13, 11),
(16, 14, 12),
(17, 15, 13),
(18, 15, 14),
(19, 16, 14),
(20, 17, 15),
(21, 18, 16),
(22, 19, 17),
(23, 20, 17),
(24, 19, 18),
(25, 20, 18),
(26, 1, 19),
(27, 4, 20);

-- --------------------------------------------------------

--
-- Table structure for table `pupils`
--

CREATE TABLE `pupils` (
  `pupil_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `dob` date NOT NULL,
  `gender` enum('M','F','Other') NOT NULL,
  `address` text NOT NULL,
  `medical_info` text DEFAULT NULL,
  `class_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pupils`
--

INSERT INTO `pupils` (`pupil_id`, `first_name`, `last_name`, `dob`, `gender`, `address`, `medical_info`, `class_id`) VALUES
(1, 'Alice', 'Doe', '2015-05-12', 'F', '12 Maple St', 'Asthma', 1),
(2, 'Bob', 'Doe', '2016-08-22', 'M', '12 Maple St', 'None', 2),
(3, 'Charlie', 'Pan', '2015-01-10', 'M', '34 Neverland Ln', 'Peanut Allergy', 1),
(4, 'David', 'Poppins', '2014-11-05', 'M', '1 Cherry Tree Ln', 'None', 3),
(5, 'Eve', 'Kent', '2014-02-14', 'F', '100 Daily Planet', 'None', 3),
(6, 'Frank', 'Wayne', '2013-06-30', 'M', 'Wayne Manor', 'None', 4),
(7, 'Grace', 'Prince', '2013-09-12', 'F', 'Themyscira Rd', 'Bee Sting Allergy', 4),
(8, 'Harry', 'Stark', '2012-12-01', 'M', 'Stark Tower', 'None', 5),
(9, 'Ivy', 'Rogers', '2012-07-04', 'F', 'Brooklyn Apt 4', 'None', 5),
(10, 'Jack', 'Romanoff', '2012-05-05', 'M', 'Unknown Address', 'Eczema', 5),
(11, 'Kevin', 'Banner', '2011-10-10', 'M', 'Lab 4', 'None', 6),
(12, 'Liam', 'Odinson', '2011-03-21', 'M', 'Asgard Dr', 'None', 6),
(13, 'Mia', 'Maximoff', '2011-01-01', 'F', 'Westview', 'None', 6),
(14, 'Noah', 'Vision', '2010-09-09', 'M', 'Westview', 'Gluten Intolerance', 7),
(15, 'Olivia', 'Wilson', '2010-04-15', 'F', 'Airbase 1', 'None', 7),
(16, 'Paul', 'Barnes', '2010-02-28', 'M', 'Safehouse 9', 'None', 7),
(17, 'Quinn', 'Lang', '2009-11-11', 'F', 'San Fran', 'None', 8),
(18, 'Riley', 'Van Dyne', '2009-12-25', 'F', 'San Fran', 'None', 8),
(19, 'Sam', 'Smith', '2015-07-07', 'M', '10 High St', 'None', 1),
(20, 'Tina', 'Turner', '2014-04-04', 'F', '20 Low St', 'Hayfever', 3),
(21, 'Salah Al Din', 'sharif', '2006-12-24', 'M', ' road', 'none', 8),
(22, 'sam', 'smith', '2000-12-24', 'M', 'none', '', 1),
(23, 'testing', 'testing', '2006-12-24', 'M', 'testing', '', 3);

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `teacher_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `annual_salary` decimal(10,2) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`teacher_id`, `first_name`, `last_name`, `email`, `phone`, `annual_salary`, `username`, `password`) VALUES
(1, 'Sarah', 'Jones', 's.jones@school.test', '07700900001', 32000.00, 'sjones', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(2, 'David', 'Smith', 'd.smith@school.test', '07700900002', 34500.00, 'dsmith', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(3, 'Emily', 'Brown', 'e.brown@school.test', '07700900003', 31000.00, 'ebrown', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(4, 'Michael', 'Wilson', 'm.wilson@school.test', '07700900004', 38000.00, 'mwilson', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(5, 'Jessica', 'Taylor', 'j.taylor@school.test', '07700900005', 29000.00, 'jtaylor', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(6, 'Christopher', 'Evans', 'c.evans@school.test', '07700900006', 41000.00, 'cevans', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(7, 'Amanda', 'Thomas', 'a.thomas@school.test', '07700900007', 33000.00, 'athomas', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(8, 'Matthew', 'Roberts', 'm.roberts@school.test', '07700900008', 32500.00, 'mroberts', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(9, 'Laura', 'Walker', 'l.walker@school.test', '07700900009', 30500.00, 'lwalker', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(10, 'Daniel', 'Wright', 'd.wright@school.test', '07700900010', 36000.00, 'dwright', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(11, 'James', 'Robinson', 'j.robinson@school.test', '07700900011', 31500.00, 'jrobinson', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(12, 'Hannah', 'White', 'h.white@school.test', '07700900012', 32000.00, 'hwhite', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(13, 'Joshua', 'Hall', 'j.hall@school.test', '07700900013', 28500.00, 'jhall', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(14, 'Sophie', 'Green', 's.green@school.test', '07700900014', 34000.00, 'sgreen', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(15, 'Andrew', 'Clarke', 'a.clarke@school.test', '07700900015', 39000.00, 'aclarke', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(16, 'Emma', 'Baker', 'e.baker@school.test', '07700900016', 31000.00, 'ebaker', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(17, 'Ryan', 'Nelson', 'r.nelson@school.test', '07700900017', 30000.00, 'rnelson', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(18, 'Chloe', 'Carter', 'c.carter@school.test', '07700900018', 35000.00, 'ccarter', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(19, 'Luke', 'Mitchell', 'l.mitchell@school.test', '07700900019', 33500.00, 'lmitchell', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6'),
(20, 'Megan', 'Perez', 'm.perez@school.test', '07700900020', 32500.00, 'mperez', '$2y$10$I5trJ/yVMSdYbG0DgCfurOQXe6qv8kQBs5ZE.X9ZJGTkre1AgfRO6');

-- --------------------------------------------------------

--
-- Table structure for table `teaching_assistants`
--

CREATE TABLE `teaching_assistants` (
  `ta_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `specialism` varchar(50) DEFAULT 'General Support',
  `assigned_class_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teaching_assistants`
--

INSERT INTO `teaching_assistants` (`ta_id`, `full_name`, `specialism`, `assigned_class_id`) VALUES
(1, 'Karen Page', 'Literacy', 1),
(2, 'Foggy Nelson', 'Numeracy', 1),
(3, 'Claire Temple', 'First Aid', 2),
(4, 'Danny Rand', 'Sports', 2),
(5, 'Luke Cage', 'Behavioral Support', 3),
(6, 'Jessica Jones', 'General Support', 3),
(7, 'Frank Castle', 'Discipline', 4),
(8, 'Elektra Natchios', 'Arts', 4),
(9, 'Stick', 'Special Needs', 5),
(10, 'Colleen Wing', 'General Support', 5),
(11, 'Misty Knight', 'Literacy', 6),
(12, 'Trish Walker', 'Numeracy', 6),
(13, 'Malcolm Ducasse', 'Science', 7),
(14, 'Jeri Hogarth', 'Admin Support', 7),
(15, 'Ward Meachum', 'Business', 8),
(16, 'Joy Meachum', 'Arts', 8),
(17, 'Davos', 'Sports', 1),
(18, 'Bakuto', 'Languages', 2),
(19, 'Gao', 'History', 3),
(20, 'Murakami', 'Science', 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`class_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `library_books`
--
ALTER TABLE `library_books`
  ADD PRIMARY KEY (`book_id`),
  ADD KEY `borrowed_by_pupil_id` (`borrowed_by_pupil_id`);

--
-- Indexes for table `parents`
--
ALTER TABLE `parents`
  ADD PRIMARY KEY (`parent_id`);

--
-- Indexes for table `parent_pupil`
--
ALTER TABLE `parent_pupil`
  ADD PRIMARY KEY (`link_id`),
  ADD KEY `parent_id` (`parent_id`),
  ADD KEY `pupil_id` (`pupil_id`);

--
-- Indexes for table `pupils`
--
ALTER TABLE `pupils`
  ADD PRIMARY KEY (`pupil_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`teacher_id`);

--
-- Indexes for table `teaching_assistants`
--
ALTER TABLE `teaching_assistants`
  ADD PRIMARY KEY (`ta_id`),
  ADD KEY `assigned_class_id` (`assigned_class_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `class_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `library_books`
--
ALTER TABLE `library_books`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `parents`
--
ALTER TABLE `parents`
  MODIFY `parent_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `parent_pupil`
--
ALTER TABLE `parent_pupil`
  MODIFY `link_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `pupils`
--
ALTER TABLE `pupils`
  MODIFY `pupil_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `teacher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `teaching_assistants`
--
ALTER TABLE `teaching_assistants`
  MODIFY `ta_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `classes`
--
ALTER TABLE `classes`
  ADD CONSTRAINT `classes_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`);

--
-- Constraints for table `library_books`
--
ALTER TABLE `library_books`
  ADD CONSTRAINT `library_books_ibfk_1` FOREIGN KEY (`borrowed_by_pupil_id`) REFERENCES `pupils` (`pupil_id`);

--
-- Constraints for table `parent_pupil`
--
ALTER TABLE `parent_pupil`
  ADD CONSTRAINT `parent_pupil_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `parents` (`parent_id`),
  ADD CONSTRAINT `parent_pupil_ibfk_2` FOREIGN KEY (`pupil_id`) REFERENCES `pupils` (`pupil_id`);

--
-- Constraints for table `pupils`
--
ALTER TABLE `pupils`
  ADD CONSTRAINT `pupils_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`);

--
-- Constraints for table `teaching_assistants`
--
ALTER TABLE `teaching_assistants`
  ADD CONSTRAINT `teaching_assistants_ibfk_1` FOREIGN KEY (`assigned_class_id`) REFERENCES `classes` (`class_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
