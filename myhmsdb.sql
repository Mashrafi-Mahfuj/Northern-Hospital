-- phpMyAdmin SQL Dump
-- version 4.8.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Aug 16, 2026 at 02:34 AM
-- Server version: 10.1.31-MariaDB
-- PHP Version: 7.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `myhmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admintb`
--

CREATE TABLE `admintb` (
  `username` varchar(50) NOT NULL,
  `password` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admintb`
--

INSERT INTO `admintb` (`username`, `password`) VALUES
('admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `appointmenttb`
--

CREATE TABLE `appointmenttb` (
  `pid` int(11) NOT NULL,
  `ID` int(11) NOT NULL,
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `contact` varchar(11) NOT NULL,
  `doctor` varchar(30) NOT NULL,
  `docFees` int(5) NOT NULL,
  `appdate` date NOT NULL,
  `apptime` time NOT NULL,
  `userStatus` int(5) NOT NULL,
  `doctorStatus` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `appointmenttb`
--

INSERT INTO `appointmenttb` (`pid`, `ID`, `fname`, `lname`, `gender`, `email`, `contact`, `doctor`, `docFees`, `appdate`, `apptime`, `userStatus`, `doctorStatus`) VALUES
(4, 1, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'obaidul', 550, '2026-07-14', '10:00:00', 1, 0),
(4, 2, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'iqbal', 700, '2026-07-28', '10:00:00', 0, 1),
(4, 3, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'nasiruddin', 1000, '2026-07-19', '09:00:00', 0, 1),
(11, 4, 'Nusrat', 'Jahan', 'Female', 'nusrat@gmail.com', '01711334455', 'tarique', 500, '2026-07-30', '20:00:00', 1, 1),
(4, 5, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'iqbal', 700, '2026-07-28', '12:00:00', 1, 1),
(4, 6, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'obaidul', 550, '2026-07-26', '15:00:00', 0, 1),
(2, 8, 'Tasnim', 'Zara', 'Female', 'tasnim@gmail.com', '01812345678', 'obaidul', 550, '2026-08-05', '10:00:00', 1, 1),
(5, 9, 'Khairul', 'Islam', 'Male', 'khairul@gmail.com', '01511667788', 'obaidul', 550, '2026-08-03', '20:00:00', 1, 0),
(4, 10, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'obaidul', 550, '2026-08-10', '14:00:00', 1, 0),
(4, 11, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'iqbal', 700, '2026-08-12', '15:00:00', 1, 1),
(9, 12, 'Rafiqul', 'Islam', 'Male', 'rafiqul@gmail.com', '01811998866', 'dipu', 800, '2026-08-14', '12:00:00', 1, 1),
(9, 13, 'Rafiqul', 'Islam', 'Male', 'rafiqul@gmail.com', '01811998866', 'lamia', 450, '2026-08-14', '14:00:00', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `name` varchar(30) NOT NULL,
  `email` text NOT NULL,
  `contact` varchar(11) NOT NULL,
  `message` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`name`, `email`, `contact`, `message`) VALUES
('Sadia Afrin', 'sadia@gmail.com', '01712345671', 'Your Hospital have laser treatment facilaties?'),
('Tanvir Ahmed', 'tanvir@gmail.com', '01812345672', 'NUB Hospital is the best'),
('Ayesha Siddika', 'ayesha@gmail.com', '01912345673', 'How can I reach you?'),
('Akash Barua', 'akash@gmail.com', '01612345674', 'Love your web site'),
('Moni Chakma', 'moni@gmail.com', '01512345675', 'Want some doctor name for a cardiac paitent?'),
('Karim Uddin', 'karim@gmail.com', '01712345676', 'Good service'),
('Abbas Ali', 'abbas@gmail.com', '01812345677', 'your services are too good'),
('Ashiq Mahmud', 'ashiq@gmail.com', '01912345678', 'vai, sera hospital'),
('Jannatul Ferdous', 'jannatul@gmail.com', '01612345679', 'vai, NUB student der jonno ki waiver ase?');

-- --------------------------------------------------------

--
-- Table structure for table `doctb`
--

CREATE TABLE `doctb` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `spec` varchar(50) NOT NULL,
  `docFees` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctb`
--

INSERT INTO `doctb` (`username`, `password`, `email`, `spec`, `docFees`) VALUES
('tarique', 'tarique123', 'tarique@gmail.com', 'General', 500),
('shafiqur', 'shafiqur123', 'shafiqur@gmail.com', 'Cardiologist', 600),
('iqbal', 'iqbal123', 'iqbal@gmail.com', 'General', 700),
('obaidul', 'obaidul123', 'obaidul@gmail.com', 'Pediatrician', 550),
('dipu', 'dipu123', 'dipu@gmail.com', 'Pediatrician', 800),
('nasiruddin', 'nasiruddin123', 'nasiruddin@gmail.com', 'Cardiologist', 1000),
('ashraful', 'ashraful123', 'ashraful@gmail.com', 'Neurologist', 1500),
('lamia', 'lamia123', 'lamia@gmail.com', 'Pediatrician', 450);

-- --------------------------------------------------------

--
-- Table structure for table `patreg`
--

CREATE TABLE `patreg` (
  `pid` int(11) NOT NULL,
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `contact` varchar(11) NOT NULL,
  `password` varchar(30) NOT NULL,
  `cpassword` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `patreg`
--

INSERT INTO `patreg` (`pid`, `fname`, `lname`, `gender`, `email`, `contact`, `password`, `cpassword`) VALUES
(1, 'Mashrafi', 'Mahfuj', 'Male', 'mashrafi@gmail.com', '01725994776', 'mashrafi123', 'mashrafi123'),
(2, 'Tasnim', 'Zara', 'Female', 'tasnim@gmail.com', '01812345678', 'tasnim123', 'tasnim123'),
(3, 'Raihan', 'Masood', 'Male', 'raihan@gmail.com', '01911223344', 'raihan123', 'raihan123'),
(4, 'Maruf', 'Sheikh', 'Male', 'maruf@gmail.com', '01611998877', 'maruf123', 'maruf123'),
(5, 'Khairul', 'Islam', 'Male', 'khairul@gmail.com', '01511667788', 'khairul123', 'khairul123'),
(6, 'Shakil', 'Hossen', 'Male', 'shakil@gmail.com', '01711556677', 'shakil123', 'shakil123'),
(7, 'Susma', 'Reza', 'Female', 'susma@gmail.com', '01911887766', 'susma123', 'susma123'),
(8, 'Abu', 'Sayed', 'Male', 'abusayed@gmail.com', '01611223355', 'abusayed123', 'abusayed123'),
(9, 'Rafiqul', 'Islam', 'Male', 'rafiqul@gmail.com', '01811998866', 'rafiqul123', 'rafiqul123'),
(10, 'Jahangir', 'Alam', 'Male', 'jahangir@gmail.com', '01511776655', 'jahangir123', 'jahangir123'),
(11, 'Nusrat', 'Jahan', 'Female', 'nusrat@gmail.com', '01711334455', 'nusrat123', 'nusrat123');

-- --------------------------------------------------------

--
-- Table structure for table `prestb`
--

CREATE TABLE `prestb` (
  `doctor` varchar(50) NOT NULL,
  `pid` int(11) NOT NULL,
  `ID` int(11) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `appdate` date NOT NULL,
  `apptime` time NOT NULL,
  `disease` varchar(250) NOT NULL,
  `allergy` varchar(250) NOT NULL,
  `prescription` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `prestb`
--

INSERT INTO `prestb` (`doctor`, `pid`, `ID`, `fname`, `lname`, `appdate`, `apptime`, `disease`, `allergy`, `prescription`) VALUES
('iqbal', 4, 11, 'Maruf', 'Sheikh', '2026-08-12', '15:00:00', 'Cough', 'Nothing', 'Just take a teaspoon of Tusca syrup every morning and night'),
('obaidul', 2, 8, 'Tasnim', 'Zara', '2026-08-05', '10:00:00', 'Severe Fever', 'Nothing', 'Take bed rest'),
('dipu', 9, 12, 'Rafiqul', 'Islam', '2026-08-14', '12:00:00', 'Sever fever', 'nothing', 'Paracetamol -> 1 every morning and night'),
('lamia', 9, 13, 'Rafiqul', 'Islam', '2026-08-14', '14:00:00', 'Cough', 'Skin dryness', 'Intake fruits with more water content');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointmenttb`
--
ALTER TABLE `appointmenttb`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `patreg`
--
ALTER TABLE `patreg`
  ADD PRIMARY KEY (`pid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointmenttb`
--
ALTER TABLE `appointmenttb`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `patreg`
--
ALTER TABLE `patreg`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;