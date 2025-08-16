/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 8.0.41 : Database - mediguru
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`mediguru` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mediguru`;

/*Table structure for table `files` */

DROP TABLE IF EXISTS `files`;

CREATE TABLE `files` (
  `id` int NOT NULL AUTO_INCREMENT,
  `m_id` int NOT NULL,
  `pre_url` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attend_url` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_url` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `registered_url` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_2` (`m_id`),
  CONSTRAINT `fk_2` FOREIGN KEY (`m_id`) REFERENCES `meetings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `files` */

insert  into `files`(`id`,`m_id`,`pre_url`,`attend_url`,`post_url`,`created_at`,`registered_url`) values 
(1,1,'pretest_1_2_1753917566.csv','',NULL,'2025-07-31 04:49:26',NULL),
(2,1,NULL,'attendance_1_2_1753917572.csv',NULL,'2025-07-31 04:49:32',NULL),
(3,1,NULL,'','posttest_1_2_1753917575.csv','2025-07-31 04:49:35',NULL),
(4,1,'pretest_1_2_1753917994.csv','',NULL,'2025-07-31 04:56:34',NULL),
(5,1,NULL,'','posttest_1_2_1753918010.csv','2025-07-31 04:56:50',NULL),
(6,2,'pretest_2_2_1753918197.xlsx','',NULL,'2025-07-31 04:59:57',NULL),
(7,2,NULL,'attendance_2_2_1753918203.xlsx',NULL,'2025-07-31 05:00:03',NULL),
(8,2,NULL,'','posttest_2_2_1753918212.xlsx','2025-07-31 05:00:12',NULL),
(9,3,'pretest_3_2_1753922944.xlsx','',NULL,'2025-07-31 06:19:04',NULL),
(10,3,NULL,'attendance_3_2_1753922950.csv',NULL,'2025-07-31 06:19:10',NULL),
(11,3,NULL,'','posttest_3_2_1753922957.csv','2025-07-31 06:19:17',NULL),
(12,3,'pretest_3_1_1753924116.csv','',NULL,'2025-07-31 06:38:36',NULL),
(13,4,NULL,NULL,NULL,'2025-07-31 22:40:51','registered_4_2_1753981851.xlsx'),
(14,4,NULL,'attendance_4_2_1753983259.xlsx',NULL,'2025-07-31 23:04:19',NULL),
(15,4,'pretest_4_2_1753985297.json',NULL,NULL,'2025-07-31 23:38:17',NULL),
(16,1,NULL,NULL,NULL,'2025-07-31 23:39:16','registered_1_2_1753985356.json'),
(17,1,'pretest_1_2_1753985394.json',NULL,NULL,'2025-07-31 23:39:54',NULL),
(18,4,NULL,'attendance_4_2_1754468961.json',NULL,'2025-08-06 13:59:21',NULL),
(19,4,NULL,'attendance_4_2_1754469657.json',NULL,'2025-08-06 14:10:57',NULL),
(20,3,NULL,'attendance_3_2_1754470065.json',NULL,'2025-08-06 14:17:45',NULL),
(21,3,NULL,'attendance_3_2_1754470226.json',NULL,'2025-08-06 14:20:26',NULL),
(22,3,NULL,'attendance_3_2_1754470639.json',NULL,'2025-08-06 14:27:19',NULL),
(23,3,NULL,'attendance_3_2_1754471239.json',NULL,'2025-08-06 14:37:20',NULL),
(24,3,NULL,'attendance_3_2_1754471782.json',NULL,'2025-08-06 14:46:22',NULL),
(25,3,NULL,'attendance_3_2_1754472494.json',NULL,'2025-08-06 14:58:14',NULL),
(26,3,NULL,'attendance_3_2_1754472503.json',NULL,'2025-08-06 14:58:23',NULL),
(27,3,NULL,'attendance_3_2_1754473091.json',NULL,'2025-08-06 15:08:11',NULL);

/*Table structure for table `meeting_attendance` */

DROP TABLE IF EXISTS `meeting_attendance`;

CREATE TABLE `meeting_attendance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `meeting_id` int NOT NULL,
  `participant_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `login_time` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `attended_time` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `uploaded_by` int NOT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_meeting_participant` (`meeting_id`,`participant_name`),
  KEY `uploaded_by` (`uploaded_by`),
  CONSTRAINT `meeting_attendance_ibfk_1` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `meeting_attendance_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `meeting_attendance` */

insert  into `meeting_attendance`(`id`,`meeting_id`,`participant_name`,`login_time`,`attended_time`,`uploaded_by`,`recorded_at`) values 
(1,1,'Yashwant Nayak','00:00:00','',2,'2025-07-31 04:49:32'),
(2,1,'Anjali Sharma','00:00:00','',2,'2025-07-31 04:49:32'),
(3,1,'Ravi Verma','00:00:00','',2,'2025-07-31 04:49:32'),
(4,1,'Priya Singh','00:00:00','',2,'2025-07-31 04:49:32'),
(5,1,'Mohit Patel','00:00:00','',2,'2025-07-31 04:49:32'),
(6,1,'Sanya Mehra','00:00:00','',2,'2025-07-31 04:49:32'),
(7,1,'Aman Gupta','00:00:00','',2,'2025-07-31 04:49:32'),
(9,1,'Kunal Thakur','00:00:00','',2,'2025-07-31 04:49:32'),
(10,1,'Divya Desai','00:00:00','',2,'2025-07-31 04:49:32');

/*Table structure for table `meetings` */

DROP TABLE IF EXISTS `meetings`;

CREATE TABLE `meetings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `topic` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hosters` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_1` (`created_by`),
  CONSTRAINT `fk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `meetings` */

insert  into `meetings`(`id`,`name`,`date`,`time`,`topic`,`hosters`,`created_by`,`created_at`) values 
(1,'training session','2025-08-02','07:00:00','cardaic arrest','Rajesh sharma',2,'2025-07-31 04:20:19'),
(2,'new training','2025-08-02','08:00:00','rest time for level','Dr. reena sharma',2,'2025-07-31 04:59:16'),
(3,'meeting 1','2025-08-01','08:00:00','life lessons','Dr. vivek sharma',2,'2025-07-31 06:18:51'),
(4,'Mediguru online orientation session','2025-07-31','15:00:00','Introduction to anemia','Dr. Rahul bhargav',2,'2025-07-31 13:30:53');

/*Table structure for table `posttest_results` */

DROP TABLE IF EXISTS `posttest_results`;

CREATE TABLE `posttest_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `meeting_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `department` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `score` int NOT NULL,
  `total_marks` int NOT NULL DEFAULT '20',
  `percentage` decimal(5,2) GENERATED ALWAYS AS (((`score` * 100.0) / `total_marks`)) STORED,
  `uploaded_by` int NOT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_meeting_posttest` (`meeting_id`,`name`),
  KEY `uploaded_by` (`uploaded_by`),
  CONSTRAINT `posttest_results_ibfk_1` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `posttest_results_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `posttest_results` */

insert  into `posttest_results`(`id`,`meeting_id`,`name`,`department`,`score`,`total_marks`,`uploaded_by`,`recorded_at`) values 
(1,1,'Yashwant Nayak','Computer Science',46,50,2,'2025-07-31 04:56:50'),
(2,1,'Anjali Sharma','Electronics',42,50,2,'2025-07-31 04:56:50'),
(3,1,'Ravi Verma','Mechanical',48,50,2,'2025-07-31 04:56:50'),
(4,1,'Priya Singh','Civil',44,50,2,'2025-07-31 04:56:50'),
(5,1,'Mohit Patel','Electrical',41,50,2,'2025-07-31 04:56:50'),
(6,1,'Sanya Mehra','Computer Science',49,50,2,'2025-07-31 04:56:50'),
(7,1,'Aman Gupta','IT',40,50,2,'2025-07-31 04:56:50'),
(8,1,'Neha Jain','Biotech',43,50,2,'2025-07-31 04:56:50'),
(9,1,'Kunal Thakur','Civil',45,50,2,'2025-07-31 04:56:50'),
(10,1,'Divya Desai','Electronics',47,50,2,'2025-07-31 04:56:50'),
(11,1,'Riya Sharma','Computer Science',41,50,2,'2025-07-31 04:56:50');

/*Table structure for table `pretest_results` */

DROP TABLE IF EXISTS `pretest_results`;

CREATE TABLE `pretest_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `meeting_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `department` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `score` int NOT NULL,
  `total_marks` int NOT NULL DEFAULT '20',
  `percentage` decimal(5,2) GENERATED ALWAYS AS (((`score` * 100.0) / `total_marks`)) STORED,
  `uploaded_by` int NOT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_meeting_pretest` (`meeting_id`,`name`),
  KEY `uploaded_by` (`uploaded_by`),
  CONSTRAINT `pretest_results_ibfk_1` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pretest_results_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `pretest_results` */

insert  into `pretest_results`(`id`,`meeting_id`,`name`,`department`,`score`,`total_marks`,`uploaded_by`,`recorded_at`) values 
(21,2,'Yashwant Nayak','Computer Science',42,50,2,'2025-07-31 04:59:57'),
(22,2,'Anjali Sharma','Electronics',38,50,2,'2025-07-31 04:59:57'),
(23,2,'Ravi Verma','Mechanical',45,50,2,'2025-07-31 04:59:57'),
(24,2,'Priya Singh','Civil',41,50,2,'2025-07-31 04:59:57'),
(25,2,'Mohit Patel','Electrical',39,50,2,'2025-07-31 04:59:57'),
(26,2,'Sanya Mehra','Computer Science',46,50,2,'2025-07-31 04:59:57'),
(27,2,'Aman Gupta','IT',36,50,2,'2025-07-31 04:59:57'),
(28,2,'Neha Jain','Biotech',40,50,2,'2025-07-31 04:59:57'),
(29,2,'Kunal Thakur','Civil',43,50,2,'2025-07-31 04:59:57'),
(30,2,'Divya Desai','Electronics',44,50,2,'2025-07-31 04:59:57'),
(31,2,'Riya Sharma','Computer Science',37,50,2,'2025-07-31 04:59:57'),
(32,2,'Tanmay Gupta','Mechanical',35,50,2,'2025-07-31 04:59:57'),
(33,2,'Kritika Soni','Electrical',48,50,2,'2025-07-31 04:59:57'),
(34,2,'Ankit Jha','Civil',32,50,2,'2025-07-31 04:59:57'),
(35,2,'Shruti Verma','IT',30,50,2,'2025-07-31 04:59:57'),
(36,2,'Deepak Rawat','Biotech',34,50,2,'2025-07-31 04:59:57');

/*Table structure for table `registered` */

DROP TABLE IF EXISTS `registered`;

CREATE TABLE `registered` (
  `id` int NOT NULL AUTO_INCREMENT,
  `m_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `designation` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `block` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_3` (`m_id`),
  CONSTRAINT `fk_3` FOREIGN KEY (`m_id`) REFERENCES `meetings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `registered` */

insert  into `registered`(`id`,`m_id`,`name`,`designation`,`block`,`phone`) values 
(1,4,'Dr. Anjali Sharma','General Medicine','A','9876543210'),
(2,4,'Dr. Raj Mehta','Pediatrics','B','9876543211'),
(3,4,'Dr. Sneha Rao','Gynecology','C','9876543212'),
(4,4,'Dr. Rakesh Jain','Orthopedics','A','9876543213'),
(5,4,'Dr. Meena Verma','Dermatology','B','9876543214'),
(6,4,'Dr. Nikhil Roy','ENT','C','9876543215'),
(7,4,'Dr. Kavita Joshi','Cardiology','A','9876543216'),
(8,4,'Dr. Arvind Das','Neurology','B','9876543217'),
(9,4,'Dr. Neha Thakur','Radiology','C','9876543218'),
(10,4,'Dr. Sameer Khan','Psychiatry','A','9876543219'),
(11,4,'Dr. Priya Nair','Urology','B','9876543220'),
(12,4,'Dr. Manish Goel','Anesthesiology','C','9876543221'),
(13,4,'Dr. Divya Kapoor','Ophthalmology','A','9876543222'),
(14,4,'Dr. Rohit Singh','Nephrology','B','9876543223'),
(15,4,'Dr. Tanya Gupta','Oncology','C','9876543224'),
(16,4,'Dr. Abhay Rathi','Pulmonology','A','9876543225'),
(17,4,'Dr. Isha Desai','Emergency Medicine','B','9876543226'),
(18,4,'Dr. Yash Malhotra','Pathology','C','9876543227'),
(19,4,'Dr. Seema Bansal','Gastroenterology','A','9876543228'),
(20,4,'Dr. Vikram Shah','Endocrinology','B','9876543229');

/*Table structure for table `users` */

DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `users` */

insert  into `users`(`id`,`name`,`email`,`password`,`role`,`created_at`,`updated_at`) values 
(1,'Dr. Ramesh Sharma','doctor@aarogya.com','123456','doctor','2025-07-31 03:12:23','2025-08-07 15:05:44'),
(2,'Admin User','admin@mediguru.com','12345678','admin','2025-07-31 03:12:23','2025-08-07 15:38:37'),
(3,'Admin User','admin@mediguru.com','12345678','admin','2025-07-31 03:12:23','2025-08-07 14:34:03');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
