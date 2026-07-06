

CREATE TABLE `accounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `account_no` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `initial_balance` double DEFAULT NULL,
  `total_balance` double NOT NULL,
  `note` text DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO accounts VALUES("1","BARDOLI SHOP","JK INDIA ENTERPRISE","0","0","this is first account","0","0","2018-12-18 02:58:02","2025-04-26 16:38:22");
INSERT INTO accounts VALUES("3","21211","Sa","","0","","0","0","2018-12-18 02:58:56","2025-04-05 18:05:35");
INSERT INTO accounts VALUES("4","JKINDIA HDFC","JK INDIA ENTERPRISE HDFC","76296","76296","","0","1","2025-04-05 18:12:52","2025-09-13 17:55:47");
INSERT INTO accounts VALUES("5","JKINDIA CASH","JK INDIA ENTERPRISE","0","0","","0","0","2025-04-19 16:50:23","2025-05-26 18:17:05");
INSERT INTO accounts VALUES("6","BARDOLI SHOP BILLING","JK INDIA ENTERPRISE","","0","","0","0","2025-04-26 16:38:52","2025-05-01 15:06:04");
INSERT INTO accounts VALUES("7","BARDOLI SHOP CASH","JK INDIA ENTERPRISE","0","0","","","0","2025-04-26 16:50:52","2025-05-26 18:16:57");
INSERT INTO accounts VALUES("8","BARDOLI SHOP BILLING MAY 25","JK INDIA ENTERPRISE MAY 25","9930","9930","Start from 01/05/2025","0","1","2025-05-01 15:06:36","2025-09-03 23:59:06");
INSERT INTO accounts VALUES("9","BARDOLI SHOP BILLING JUNE 25","JK INDIA ENTERPRISE JUNE 25","510","510","For month of June-2025","0","1","2025-06-01 13:12:39","2025-09-03 23:59:24");
INSERT INTO accounts VALUES("10","BARDOLI SHOP BILLING JULY-AUG 25","JK INDIA ENTERPRISE JULY-AUG 25","1020","1020","","0","1","2025-06-30 19:19:31","2025-09-03 23:59:41");
INSERT INTO accounts VALUES("11","BARDOLI SHOP BILLING SEPT 25","J K INDIA ENTERPRISES SEPT 25","105","105","","0","1","2025-09-03 23:58:15","2025-10-07 14:03:43");
INSERT INTO accounts VALUES("12","BARDOLI SHOP BILLING OCT 25","JK INDIA ENTERPRISE OCT 25","0","0","","0","1","2025-10-03 17:11:35","2025-10-31 19:26:59");
INSERT INTO accounts VALUES("13","BARDOLI SHOP BILLING NOV 25","J K INDIA ENTERPRISES NOV 25","0","0","","0","1","2025-10-31 19:24:15","2025-12-01 17:18:59");
INSERT INTO accounts VALUES("14","BARDOLI SHOP BILLING DEC 25","J K INDIA ENTERPRISES DEC 25","","0","","0","1","2025-12-01 17:18:54","2026-01-01 18:25:16");
INSERT INTO accounts VALUES("15","BARDOLI SHOP BILLING JAN 26","J K INDIA ENTERPRISES JAN 26","","0","","1","1","2026-01-01 18:25:05","2026-01-01 18:25:16");



CREATE TABLE `adjustments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `total_qty` double NOT NULL,
  `item` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `attendances` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `employee_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `checkin` varchar(191) NOT NULL,
  `checkout` varchar(191) NOT NULL,
  `status` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `billers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `company_name` varchar(191) NOT NULL,
  `vat_number` varchar(191) DEFAULT NULL,
  `email` varchar(191) NOT NULL,
  `phone_number` varchar(191) NOT NULL,
  `address` varchar(191) NOT NULL,
  `city` varchar(191) NOT NULL,
  `state` varchar(191) DEFAULT NULL,
  `postal_code` varchar(191) DEFAULT NULL,
  `country` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO billers VALUES("1","Dip Dhimmar","","JK INDIA ENTERPRISE","","dhimmardip30@gmail.com","6352788086","Hatfaliya, Surali, Bardoli,","Surat","Gujarat","394340","India","1","2025-03-24 16:59:32","2025-04-07 17:06:39");
INSERT INTO billers VALUES("2","MAHAVIR SPORTS","","MAHAVIR SPORTS","","DUMMY@GMAIL.COM","9872980384","JALANDHAR","JALANDHAR","PUNJAB","144021","INDIA","0","2025-04-05 15:26:15","2025-04-05 17:55:37");



CREATE TABLE `brands` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO brands VALUES("1","SS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("2","SG","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("3","GLS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("4","GUPTA CREATIONS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("5","KN TRADERS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("6","NIZAM METAL WORKS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("7","YORK INTERNATIONAL","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("8","MAHAVIR SPORTS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("9","OTHERS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("10","BR EXPORTS","","1","2025-03-24 17:19:36","2025-03-24 17:19:36");
INSERT INTO brands VALUES("11","Gupta Creation","","1","2025-03-26 13:36:37","2025-03-26 13:36:37");
INSERT INTO brands VALUES("12","AMBER METAL","","1","2025-04-05 15:44:51","2025-04-05 15:44:51");
INSERT INTO brands VALUES("13","DELTA SOUVENIRS PVT. LTD.","","1","2025-04-19 17:35:53","2025-04-19 17:35:53");
INSERT INTO brands VALUES("14","YONKER","","1","2025-05-17 19:17:27","2025-05-17 19:17:27");
INSERT INTO brands VALUES("15","EVERWEAR","","1","2025-08-11 18:23:50","2025-08-11 18:23:50");
INSERT INTO brands VALUES("16","SHANTI AWARDS & NOVELTIES","","1","2025-10-03 17:23:50","2025-10-03 17:23:50");
INSERT INTO brands VALUES("17","MS THE TROPHY HOUSE","","1","2025-10-18 11:07:11","2025-10-18 11:07:11");
INSERT INTO brands VALUES("18","TROPHY GALLERY","","1","2025-10-29 19:18:07","2025-10-29 19:18:07");
INSERT INTO brands VALUES("19","AQDAM BRASS COLLECTION","","1","2026-01-02 14:29:11","2026-01-02 14:29:49");



CREATE TABLE `cash_registers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `cash_in_hand` double NOT NULL,
  `user_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO categories VALUES("1","CRICKET BAT","20250324050421.png","","1","2025-03-24 17:04:21","2025-03-24 17:13:41");
INSERT INTO categories VALUES("2","TROPHY","20250324050959.jpg","","1","2025-03-24 17:09:59","2025-03-24 17:09:59");
INSERT INTO categories VALUES("3","GRIP","","","1","2025-03-24 17:11:45","2025-03-24 17:11:45");
INSERT INTO categories VALUES("4","GLOVES","","","1","2025-03-24 17:11:54","2025-03-24 17:11:54");
INSERT INTO categories VALUES("5","STUMPS","","","1","2025-03-24 17:12:18","2025-03-24 17:12:18");
INSERT INTO categories VALUES("6","BAILS","","","1","2025-03-24 17:12:23","2025-04-03 19:06:05");
INSERT INTO categories VALUES("7","ABDOMINAL GUARDS","","","1","2025-03-24 17:12:57","2025-03-24 17:12:57");
INSERT INTO categories VALUES("8","CRICKET KIT","","","1","2025-03-24 17:13:05","2025-03-24 17:13:05");
INSERT INTO categories VALUES("9","CRICKET BALL","","","1","2025-03-24 17:13:11","2025-03-24 17:13:25");
INSERT INTO categories VALUES("10","MEDAL","","2","1","2025-03-24 17:14:04","2025-03-24 17:14:04");
INSERT INTO categories VALUES("11","CRICKET HELMET","","","1","2025-03-29 18:04:08","2025-03-29 18:04:08");
INSERT INTO categories VALUES("12","CRICKET KIT BAG","","","1","2025-03-29 18:04:32","2025-03-29 18:04:32");
INSERT INTO categories VALUES("13","OTHERS","","","1","2025-04-01 15:32:28","2025-04-01 15:32:28");
INSERT INTO categories VALUES("14","OTHER","","","1","2025-04-01 15:38:58","2025-04-01 15:38:58");



CREATE TABLE `coupons` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `amount` double NOT NULL,
  `minimum_amount` double DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `used` int(11) NOT NULL,
  `expired_date` date NOT NULL,
  `user_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO coupons VALUES("1","WELCOME20","percentage","20","","1","0","2025-04-30","1","0","2025-04-25 14:22:51","2025-04-25 14:32:38");
INSERT INTO coupons VALUES("2","WELCOME20","percentage","20","","1","0","2025-04-30","1","0","2025-04-28 16:43:10","2025-04-28 16:44:50");



CREATE TABLE `currencies` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `code` varchar(191) NOT NULL,
  `exchange_rate` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO currencies VALUES("1","Indian Rupee","INR","1","2020-11-01 00:22:58","2025-03-24 16:48:05");



CREATE TABLE `customer_groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `percentage` varchar(191) NOT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO customer_groups VALUES("1","WALK IN","0","1","2025-03-31 14:05:27","2025-03-31 14:05:27");
INSERT INTO customer_groups VALUES("2","KISHAN","0","1","2025-03-31 14:07:50","2025-03-31 14:07:50");
INSERT INTO customer_groups VALUES("3","DHAVAL","0","1","2025-03-31 14:07:50","2025-03-31 14:07:50");
INSERT INTO customer_groups VALUES("4","JAIMIN","0","1","2025-03-31 14:07:50","2025-03-31 14:07:50");
INSERT INTO customer_groups VALUES("5","DIP","0","1","2025-03-31 14:07:50","2025-03-31 14:07:50");
INSERT INTO customer_groups VALUES("6","OTHERS","0","1","2025-03-31 14:07:50","2025-03-31 14:07:50");



CREATE TABLE `customers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `customer_group_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `company_name` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `phone_number` varchar(191) NOT NULL,
  `tax_no` varchar(191) DEFAULT NULL,
  `address` varchar(191) NOT NULL,
  `city` varchar(191) NOT NULL,
  `state` varchar(191) DEFAULT NULL,
  `postal_code` varchar(191) DEFAULT NULL,
  `country` varchar(191) DEFAULT NULL,
  `points` double DEFAULT NULL,
  `deposit` double DEFAULT NULL,
  `expense` double DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=261 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO customers VALUES("1","6","","KISHAN","","","9909594851","","SURALI","SURAT","","","","469","","17960","1","2025-03-31 14:08:59","2026-01-11 14:40:13");
INSERT INTO customers VALUES("2","6","","PRINCE","","","9313099434","","MADHI","SURAT","","","dip@jkindia","14","0","","1","2025-03-31 19:04:08","2025-12-04 20:06:02");
INSERT INTO customers VALUES("3","6","","DIP DHIMMAR","","","6352788086","","SURALI","BARDOLI","","","","180","","13390","1","2025-04-05 18:57:51","2025-12-31 16:15:45");
INSERT INTO customers VALUES("4","4","","SHIKESHBHAI CHAUDHARI","","","9000000001","","BHENSUDLA","BARDOLI","","","","44","","","0","2025-04-05 19:26:03","2025-10-18 17:09:40");
INSERT INTO customers VALUES("5","5","","JAYDEEP CHAUDHARI","","","9000000002","","SURALI","BARDOLI","","","","5","","","1","2025-04-05 19:30:19","2025-04-07 15:20:23");
INSERT INTO customers VALUES("6","3","","HOBBY DECOR PRIVATE LIMITED","HOBBY DECOR PRIVATE LIMITED","","9687338200","24AAGCH2712R1ZD","FIRST FLOOR, OFFICE NO. 1 , PLOT NO. 90/2, OPP. HALPATIVAS, MOTI VED","SURAT","GUJARAT","395004","INDIA","193","","6810","1","2025-04-07 12:57:55","2025-04-28 17:42:58");
INSERT INTO customers VALUES("7","6","","SAGAR DHIMMAR","","","9265290195","","SURALI","BARDOLI","","","","6","","","1","2025-04-07 15:14:35","2025-04-07 15:19:45");
INSERT INTO customers VALUES("8","4","","RAJAN PATEL","","","8238723432","","UKAI","SONGADH","","","","16","","","1","2025-04-07 15:18:26","2025-04-07 15:21:41");
INSERT INTO customers VALUES("9","6","","YATIN DHIMMAR","","","9979493857","","SURALI","BARDOLI","","","","","","","1","2025-04-07 15:24:35","2025-04-07 15:24:35");
INSERT INTO customers VALUES("10","1","","PIYUSH","","","8758267450","","MALEKPOR","PALSANA","","","","5","","","1","2025-04-07 15:26:45","2025-04-07 15:28:58");
INSERT INTO customers VALUES("11","1","","VINIT VARAD","","","9000000003","","VARAD","BARDOLI","","","","","","","1","2025-04-07 15:30:50","2025-04-07 15:30:50");
INSERT INTO customers VALUES("12","6","","MITESH PRAJAPATI","","","8238220688","","SURALI","BARDOLI","","","","4","","","1","2025-04-07 16:18:51","2025-04-07 16:24:05");
INSERT INTO customers VALUES("13","6","","JIGNESH PRAJAPATI","","","9427399384","","SURALI","BARDOLI","","","","","","","1","2025-04-07 16:25:07","2025-04-07 16:25:07");
INSERT INTO customers VALUES("14","1","","HIMESH HALPATI","","","7201025605","","MOVACHHI","BARDOLI","","","","183","","200","1","2025-04-07 16:26:58","2025-12-18 12:59:37");
INSERT INTO customers VALUES("15","1","","HARDIKBHAI","","","9537986216","","GAM TALAV","MANDAVI","","","","12","","","1","2025-04-07 16:42:31","2025-04-07 16:46:54");
INSERT INTO customers VALUES("16","1","","RANJITBHAI B CHAUDHARI","","","9925370669","","BARDOLI","BARDOLI","","","","8","","","1","2025-04-07 16:52:25","2025-10-27 11:20:45");
INSERT INTO customers VALUES("17","1","","JAYESH SHAH","","","9913894268","","VANKAL","VANKAL","","","","","","","1","2025-04-07 17:59:10","2025-04-07 17:59:10");
INSERT INTO customers VALUES("18","3","","DISHANK VENKARIYA","","","9000000004","","KAMREJ","KAMREJ","","","","40","","2000","1","2025-04-07 18:02:41","2025-06-07 14:40:12");
INSERT INTO customers VALUES("19","1","","BALDA PRATHMIK SALA","","","9825485928","","BARDOLI","BARDOLI","","","","13","","","1","2025-04-07 18:14:42","2025-04-07 18:25:44");
INSERT INTO customers VALUES("20","1","","ANKURBHAI","","","6351381503","","DHAMDOD","BARDOLI","","","","13","","","1","2025-04-07 18:30:23","2025-04-07 18:32:25");
INSERT INTO customers VALUES("21","6","","ADNAN BHIMLA","","","7434069652","","BARDOLI","BARDOLI","","","","64","","7300","1","2025-04-07 18:59:29","2025-10-03 18:59:23");
INSERT INTO customers VALUES("22","5","","MUKUND DHIMMAR","","","8866690322","","SURAT","SURAT","","","","17","","","1","2025-04-07 19:05:23","2025-04-07 19:12:54");
INSERT INTO customers VALUES("23","5","","JENISH DHIMMAR","","","6359280703","","BARDOLI","BARDOLI","","","","5","","","1","2025-04-07 19:23:13","2025-04-09 14:05:56");
INSERT INTO customers VALUES("24","1","","MUNNABHAI","","","6375175953","","SACHIN","SURAT","","","","31","","","1","2025-04-08 17:45:38","2025-04-08 18:08:12");
INSERT INTO customers VALUES("25","2","","NIKUNJ CHAUDHARI","","","9978982468","","MADHI","BARDOLI","","","","13","","300","1","2025-04-08 18:11:06","2025-05-30 16:11:09");
INSERT INTO customers VALUES("26","1","","KAMLESHBHAI PRAJAPATI","","","9000000006","","BARDOLI","BARDOLI","","","","","","","1","2025-04-08 19:07:12","2025-04-08 19:07:12");
INSERT INTO customers VALUES("27","6","","HEMANT DHIMMAR","","","9913062696","","SURALI","BARDOLI","","","","","","","1","2025-04-09 14:02:52","2025-04-09 14:02:52");
INSERT INTO customers VALUES("28","1","","SUFIYAN MIRZA","","","9316609712","","AMBA VADI","MANGROL","","","","","","","1","2025-04-10 16:24:47","2025-04-10 16:24:47");
INSERT INTO customers VALUES("29","1","","SUNNY RATHOD UMARACHHI","","","7567178756","","UMARACHHI","KIM","","","","22","","","1","2025-04-10 16:56:58","2025-04-11 18:43:34");
INSERT INTO customers VALUES("30","1","","DIPEN PATEL","","","9898981613","","AUNJAL NAVAFALIYA","NAVSARI","","","","13","","","1","2025-04-16 12:52:54","2025-04-16 12:54:10");
INSERT INTO customers VALUES("31","4","","JAY MERAI","","","9000000005","","BARDOLI","BARDOLI","","","","19","","","1","2025-04-17 19:39:25","2025-05-24 17:55:55");
INSERT INTO customers VALUES("32","1","","BRIJ KESARKUNJ","","","9000000007","","BARDOLI","BARDOLI","","","","48","","","1","2025-04-17 19:42:10","2025-12-22 18:31:23");
INSERT INTO customers VALUES("33","1","","HARESHBHAI","","","8866979831","","PALSANA","PALSANA","","","","9","","","1","2025-04-18 18:23:03","2025-04-18 18:25:14");
INSERT INTO customers VALUES("34","5","","PARIMALBHAI","","","9726306265","","PALSANA","PALSANA","","","","68","","","1","2025-04-18 18:27:58","2026-01-11 15:46:26");
INSERT INTO customers VALUES("35","5","","VIKASH CHAUDHARI","","","9978314344","","MADHI","BARDOLI","","","","74","","3140","1","2025-04-18 18:29:44","2025-10-29 19:35:05");
INSERT INTO customers VALUES("36","5","","ZUBERBHAI","","","7990565536","","SURALI","BARDOLI","","","","55","","380","1","2025-04-18 18:31:01","2025-11-22 20:02:20");
INSERT INTO customers VALUES("37","1","","RAVI","","","9000000008","","BARDOLI","BARDOLI","","","","","","","1","2025-04-18 18:36:00","2025-04-18 18:36:00");
INSERT INTO customers VALUES("38","1","","ZUNAID PATHAN","","","9998161939","","BARDOLI","BARDOLI","","","","","","","1","2025-04-18 18:39:04","2025-04-18 18:39:04");
INSERT INTO customers VALUES("39","1","","RAMESHBHAI","","","9000000009","","BARDOLI","BARDOLI","","","","","","","1","2025-04-18 18:43:17","2025-04-18 18:43:17");
INSERT INTO customers VALUES("40","1","","RUTAMBHAI","","","9000000010","","BARDOLI","BARDOLI","","","","","","450","1","2025-04-18 18:45:32","2025-06-04 19:14:52");
INSERT INTO customers VALUES("41","4","","RAJ PATEL","","","9000000011","","BARDOLI","BARDOLI","","","","6","","","1","2025-04-18 18:51:22","2025-07-10 11:42:06");
INSERT INTO customers VALUES("42","1","","AJ SPORT","","","9000000012","","ZAGHADIYA","ZAGHADIYA","","","","8","","","1","2025-04-18 19:09:20","2025-04-19 14:10:46");
INSERT INTO customers VALUES("43","4","","NILESHBHAI DHIMMAR","","","9879340355","","DHARAMPUR","DHARAMPUR","","","","293","","","1","2025-04-19 18:12:36","2025-04-24 11:46:31");
INSERT INTO customers VALUES("44","1","","Anand","","","8160465266","","Mota","Bardoli","","","","","","","1","2025-04-21 16:50:57","2025-04-21 16:50:57");
INSERT INTO customers VALUES("45","1","","Nilesh Panchal","","","9979726435","","MADHI","BARDOLI","","","","","","","1","2025-04-24 11:51:39","2025-04-24 11:51:39");
INSERT INTO customers VALUES("46","1","","SAMEER","","","7041468217","","MOTA","BARDOLI","","","","","","","1","2025-04-24 11:54:59","2025-04-24 11:54:59");
INSERT INTO customers VALUES("47","4","","TILAK PARMAR","","","+91 80003 39469","","RANKUVA","CHIKHLI","","","","36","","8000","1","2025-04-24 11:58:14","2025-05-10 16:13:43");
INSERT INTO customers VALUES("48","1","","URESHBHAI","","","9925775698","","BARDOLI","BARDOLI","","","","5","","","1","2025-04-24 12:00:46","2025-04-24 12:01:34");
INSERT INTO customers VALUES("49","4","","Pratixa Chuadhari","","","9913788241","","Bardoli","Bardoli","","","","","","","1","2025-04-25 12:07:18","2025-04-25 12:07:18");
INSERT INTO customers VALUES("50","1","","FENIL HALPATI","","","7990850545","","KADODARA","KADODARA","","","","52","","15900","1","2025-04-25 15:26:43","2025-05-29 16:58:40");
INSERT INTO customers VALUES("51","1","","JAY KESARKUNJ SOCIETY","","","8320759228","","BARDOLI","BARDOLI","","","","6","","410","1","2025-04-25 19:26:42","2025-05-31 20:04:08");
INSERT INTO customers VALUES("52","1","","RASHMIKABEN","","","9000000014","","BARDOLI","BARDOLI","","","","","","920","1","2025-04-25 19:43:20","2025-04-25 19:45:07");
INSERT INTO customers VALUES("53","1","","KIRTAN DHIMAR","","","6354314446","","SURAT","SURAT","","","","16","","1500","1","2025-04-26 16:12:55","2025-04-28 11:38:16");
INSERT INTO customers VALUES("54","1","","PRATHAM","","","9327417336","","BARDOLI","BARDOLI","","","","25","","2400","1","2025-04-26 16:21:49","2025-04-26 20:08:18");
INSERT INTO customers VALUES("55","1","","Jenish","","","8849930109","","Bardoli","Bardoli","","","","27","","6850","1","2025-04-26 16:30:26","2025-07-05 18:51:52");
INSERT INTO customers VALUES("56","1","","Nd patel","","","9727716007","","Bardoli","Bardoli","","","","","","","1","2025-04-26 18:06:59","2025-04-26 18:06:59");
INSERT INTO customers VALUES("57","1","","Rajesh K Panchal","","","9426392947","","BARDOLI","BARDOLI","","","","22","","6700","1","2025-04-28 18:40:41","2025-04-30 12:42:01");
INSERT INTO customers VALUES("58","4","","Rutvik Chaudhari","","","9978454802","","Bhesudla","Bardoli","","","","","","","1","2025-04-29 13:37:00","2025-04-29 13:37:00");
INSERT INTO customers VALUES("59","1","","Mahendrabhai","","","6352884903","","Bardoli (Kalijaman Primary School)","Bardoli","","","","","","","1","2025-04-30 12:59:54","2025-04-30 12:59:54");
INSERT INTO customers VALUES("60","4","","Priyanshi Merai","","","9173730808","","Madhi","Bardoli","","","","","","210","1","2025-04-30 13:10:31","2025-07-05 19:27:31");
INSERT INTO customers VALUES("61","1","","YUVA SPORTS","YUVA SPORTS","","9638700300","24AERPC0459A1ZZ","YUVA SPORTS, GROUND FLOOR,17,AADINATH COMPLEX, STATION ROAD, MANDVI, SURAT","MANDVI","GUJARAT","394160","INDIA","4","","1260","1","2025-04-30 18:15:41","2025-04-30 18:19:25");
INSERT INTO customers VALUES("62","1","","DEEPP ASODARIYA","","","8758672212","","BARDOLI","BARDOLI","","","","","","770","1","2025-05-01 14:59:58","2025-05-30 18:14:27");
INSERT INTO customers VALUES("63","1","","MOHAMMAD SHAKIR","","","6353322315","","SURAT","SURAT","","","","9","","","1","2025-05-01 16:03:44","2025-05-01 16:27:29");
INSERT INTO customers VALUES("64","1","","SHAHIL","","","9023425582","","BARDOLI","BARDOLI","","","","5","","230","1","2025-05-01 19:07:25","2025-05-29 17:48:16");
INSERT INTO customers VALUES("65","1","","KALU BHAI","","","8141812224","","SURALI","BARDOLI","","","","","","300","1","2025-05-05 18:13:38","2025-06-30 19:25:18");
INSERT INTO customers VALUES("66","1","","HITESH","","","9913572321","","ASTAN","SURAT","","","","","","","1","2025-05-05 18:22:21","2025-05-05 18:22:21");
INSERT INTO customers VALUES("67","1","","param","","","9586158724","","BARDOLI","BARDOLI","","","","12","","1400","1","2025-05-06 13:36:03","2025-05-10 15:20:54");
INSERT INTO customers VALUES("68","1","","sumit","","","6354963760","","BARDOLI","BARDOLI","","","","","","170","1","2025-05-08 12:03:39","2025-05-31 20:04:50");
INSERT INTO customers VALUES("69","1","","ravi","","","1252212503","","BARDOLI","BARDOLI","","","","","","","1","2025-05-10 10:31:09","2025-05-10 10:31:09");
INSERT INTO customers VALUES("70","4","","TILAK PARMAR","","","8000339469","","RANKUVA","CHIKHLI","","","","","","","0","2025-05-10 14:22:58","2025-05-10 22:25:15");
INSERT INTO customers VALUES("71","4","","JAIMIN DHIMMAR","","","9909627712","","MADHI","BARDOLI","","","","7","","0","1","2025-05-10 14:58:56","2025-07-31 19:09:34");
INSERT INTO customers VALUES("72","1","","SUNILBHAI HALPATI","","","8320920495","","VADOLI","BARDOLI","","","","38","","11850","1","2025-05-10 16:37:25","2025-06-07 14:34:17");
INSERT INTO customers VALUES("73","1","","keyur patel","","","9726641617","","BARDOLI","BARDOLI","","","","","","250","1","2025-05-12 10:31:54","2025-05-29 18:14:19");
INSERT INTO customers VALUES("74","1","","vishal bhai","","","9925441902","","BARDOLI","BARDOLI","","","","4","","","1","2025-05-12 11:56:32","2025-05-12 11:57:32");
INSERT INTO customers VALUES("75","1","","SHIV DARBAR","","","8866733702","","MANEKPOR","BARDOLI","","","","84","","","1","2025-05-15 15:11:10","2025-12-18 12:47:35");
INSERT INTO customers VALUES("76","1","","MANISHBHAI GAIKWAD","","","8320019021","","BARDOLI","BARDOLI","","","","10","","1550","1","2025-05-17 20:16:14","2025-05-17 21:02:33");
INSERT INTO customers VALUES("77","1","","yash patel","","","9313435974","","ishroli","BARDOLI","","","","20","","1760","1","2025-05-19 14:49:04","2025-06-04 19:47:18");
INSERT INTO customers VALUES("78","1","","diviyesh","","","9825621758","","kharvasha","BARDOLI","","","","","","","1","2025-05-20 12:55:48","2025-05-20 12:55:48");
INSERT INTO customers VALUES("79","4","","Mohit Patel","","","9638868590","","Surat","Surat","","","","96","","14350","1","2025-05-22 12:33:14","2025-10-31 19:06:42");
INSERT INTO customers VALUES("80","1","","sunil hadpati","","","8200695831","","sarbhan","SURAT","","","","","","","1","2025-05-22 19:57:53","2025-05-22 19:57:53");
INSERT INTO customers VALUES("81","1","","bhavesh halpati","","","9879255294","","siyadla","BARDOLI","","","","44","","6820","1","2025-05-23 15:43:39","2025-06-04 20:15:02");
INSERT INTO customers VALUES("82","1","","jeet rabari","","","7984238076","","madhi","BARDOLI","","","","7","","100","1","2025-05-27 14:37:53","2025-05-29 16:59:34");
INSERT INTO customers VALUES("83","1","","HITENBHAI","","","9023978084","","LIGAD","Surat","","","","15","","2850","1","2025-05-28 19:48:38","2025-06-14 19:22:50");
INSERT INTO customers VALUES("84","1","","Alkeshbhai Soni","","","9824977994","","Bardoli","Bardoli","","","","10","","","1","2025-05-29 17:47:59","2025-05-29 17:50:41");
INSERT INTO customers VALUES("85","1","","rajubhai gughara","","","7359992133","","BARDOLI","BARDOLI","","","","","","","1","2025-05-31 15:59:38","2025-05-31 15:59:38");
INSERT INTO customers VALUES("86","1","","NILESH RATHOD","","","9638588926","","SEGAVA","SEGAVA","","","","18","","1000","1","2025-05-31 19:42:38","2025-05-31 20:00:42");
INSERT INTO customers VALUES("87","1","","MAYUR HALPATI","","","8980661182","","KARACHKA","BARDOLI","","","","9","","","1","2025-05-31 20:30:09","2025-05-31 20:34:46");
INSERT INTO customers VALUES("88","1","","KEVIN BHAI","","","9265001498","","VYARA","VYARA","","","","31","","9500","1","2025-06-03 19:26:28","2025-06-03 19:28:54");
INSERT INTO customers VALUES("89","1","","ANKIT PATEL","","","9727394460","","ALLU","BARDOLI","","","","40","","11800","1","2025-06-04 18:58:19","2025-06-04 19:08:24");
INSERT INTO customers VALUES("90","1","","AJITBHAI","","","9265731504","","AMBHETI","BARDOLI","","","","30","","9000","1","2025-06-04 19:10:38","2025-06-06 13:13:33");
INSERT INTO customers VALUES("91","1","","JAYESHBHAI","","","8511331494","","BAGUMARA","PALSANA","","","","13","","","1","2025-06-04 19:15:53","2025-06-04 19:21:11");
INSERT INTO customers VALUES("92","1","","RONAK VANISHA","","","8980770492","","vanisha","BARDOLI","","","","27","","8300","1","2025-06-07 12:04:31","2025-06-07 14:23:53");
INSERT INTO customers VALUES("93","1","","NIKUNJ HALPATI","","","9638599423","","SYADALA","SYADALA","","","","","","550","1","2025-06-07 14:27:15","2025-06-07 14:28:32");
INSERT INTO customers VALUES("94","1","","dip prajapati","","","7069339811","","SURALI","BARDOLI","","","","","","","1","2025-06-07 16:30:01","2025-06-07 16:30:01");
INSERT INTO customers VALUES("95","1","","KASHYAP","","","8320576262","","kadod","BARDOLI","","","","153","","2600","1","2025-06-11 13:42:43","2025-12-27 17:17:04");
INSERT INTO customers VALUES("96","1","","DEV PARMAR","","","8000000001","","SINGOD - VYARA","VYARA","","","","21","","6500","1","2025-06-12 18:25:27","2025-06-12 18:45:48");
INSERT INTO customers VALUES("97","1","","ANKIT PATEL","","","8000000002","","KADOD","BARDOLI","","","","4","","","1","2025-06-12 18:29:52","2025-06-12 18:32:03");
INSERT INTO customers VALUES("98","1","","DHVANI BHAVSAR","","","8000000003","","KADOD","BARDOLI","","","","8","","2500","1","2025-06-12 18:33:16","2025-06-12 18:45:29");
INSERT INTO customers VALUES("99","1","","Nimeshbhai","","","8780680651","","Varad","Bardoli","","","","6","","","1","2025-06-12 19:12:40","2025-06-12 19:13:16");
INSERT INTO customers VALUES("100","4","","Parth","","","9909099068","","Sinthai","Unai","","","","68","","2000","1","2025-06-14 13:25:47","2025-12-04 19:08:11");
INSERT INTO customers VALUES("101","1","","VICKY KEVAT","","","9904288302","","NAVSARI","NAVSARI","","","","26","","","1","2025-06-14 13:30:05","2025-06-14 13:40:09");
INSERT INTO customers VALUES("102","1","","JITUBHAI","","","9712617980","","RAJIV NAGAR","BARDOLI","","","","10","","1000","1","2025-06-14 13:42:52","2025-06-14 18:53:15");
INSERT INTO customers VALUES("103","1","","Kunj Timba","","","9879582250","","Timba","Bardoli","","","","9","","2200","1","2025-06-14 13:49:03","2025-06-14 13:51:51");
INSERT INTO customers VALUES("104","1","","KARTIK","","","9327915437","","VYARA","VYARA","","","","","","","1","2025-06-19 14:31:16","2025-06-19 14:31:16");
INSERT INTO customers VALUES("105","1","","chenat bhai","","","7874149514","","inma","BARDOLI","","","","16","","900","1","2025-06-21 16:31:07","2025-07-13 12:37:17");
INSERT INTO customers VALUES("106","1","","AYUSHBHAI","","","7383025906","","VANZODIYA, ENA","BARDOLI","","","","13","","","1","2025-06-21 18:06:57","2025-06-21 18:15:02");
INSERT INTO customers VALUES("107","1","","MUKESHBHAI","","","9909677905","","SEJWAD","BARDOLI","","","","","","250","1","2025-06-21 18:16:53","2025-06-21 18:18:21");
INSERT INTO customers VALUES("108","1","","VANSH CHAUDHARI","","","9510701416","","VANSKUI","BARDOLI","","","","12","","3900","1","2025-06-21 18:21:46","2025-06-23 16:01:30");
INSERT INTO customers VALUES("109","5","","ASHISHBHAI","","","9825695288","","AMALSADI","BARDOLI","","","","15","","","1","2025-06-28 16:59:35","2025-06-28 17:03:28");
INSERT INTO customers VALUES("110","1","","JENISH DHANGAR","","","9099815884","","KADOD","BARDOLI","","","","18","","5500","1","2025-06-28 17:04:05","2025-06-28 17:10:09");
INSERT INTO customers VALUES("111","1","","jinesh dhimar","","","7096350533","","SURALI","BARDOLI","","","","11","","2610","1","2025-07-01 14:54:50","2025-11-18 14:26:40");
INSERT INTO customers VALUES("112","1","","Bardoli Information Technologisrt Association","","","987912533","","Bardoli","Bardoli","","","","49","","15130","1","2025-07-04 21:49:37","2025-07-08 14:13:37");
INSERT INTO customers VALUES("113","1","","SAGAR HALPATI","","","9537874689","","VANZODIYA","ENA","","","","16","","1500","1","2025-07-05 18:41:51","2025-07-05 18:48:30");
INSERT INTO customers VALUES("114","1","","NAEEM PATHAN","","","7041105505","","BARDOLI","BARDOLI","","","","22","","2900","1","2025-07-05 18:52:27","2025-08-02 18:58:26");
INSERT INTO customers VALUES("115","1","","SUNILBHAI RATHOD","","","8469894022","","BALESHWAR","PALSANA","","","","9","","","1","2025-07-05 19:33:47","2026-01-02 19:09:55");
INSERT INTO customers VALUES("116","1","","ANAS SHEIKH","","","9327952487","","MANDVI","MANDVI","","","","10","","","1","2025-07-12 13:01:43","2025-08-02 19:10:21");
INSERT INTO customers VALUES("117","1","","ASHISH SAHANI","","","8401355583","","BARDOLI","BARDOLI","","","","3","","1000","1","2025-07-12 19:31:32","2025-07-12 19:35:30");
INSERT INTO customers VALUES("118","1","","Naresh Halpati","","","9664884275","","Baleshwar","Palsana","","","","4","","1400","1","2025-07-12 20:24:03","2025-07-12 20:25:33");
INSERT INTO customers VALUES("119","1","","RATHOD MAYUR","","","9537306752","","SHAMPURA","BARDOLI","","","","7","","","1","2025-07-19 16:21:05","2025-07-19 16:22:43");
INSERT INTO customers VALUES("120","1","","AVIKESH","","","9999999999","","BABEN","BARDOLI","","","","7","","","1","2025-07-19 18:05:22","2025-07-19 18:09:59");
INSERT INTO customers VALUES("121","1","","NISARG SHUKLA","","","8155891070","","MANDVI","BARDOLI","","","","","","","1","2025-07-19 19:24:27","2025-07-19 19:24:27");
INSERT INTO customers VALUES("122","1","","ATISH CHUADHARI","","","9638429295","","MANDVI","BARDOLI","","","","","","","1","2025-07-19 19:25:37","2025-07-19 19:25:37");
INSERT INTO customers VALUES("123","1","","Kalpesh Halpati","","","7043592650","","Ena","Bardoli","","","","","","","1","2025-07-31 19:59:38","2025-07-31 19:59:38");
INSERT INTO customers VALUES("124","1","","NEHAJ PATEL","","","6352749362","","VANICIAN VILLA","BARDOLI","","","","5","","70","1","2025-08-02 19:00:10","2025-08-05 17:43:42");
INSERT INTO customers VALUES("125","1","","RISHI","","","9510969717","","BARDOLI","BARDOLI","","","","","","","1","2025-08-05 17:09:16","2025-08-05 17:09:16");
INSERT INTO customers VALUES("126","4","","YASH PATEL","","","7622842614","","GHALA","KAMREJ","","","","","","11600","1","2025-08-05 18:40:34","2025-10-04 18:39:35");
INSERT INTO customers VALUES("127","1","","ADNAN","","","8200847959","","BARDOLI","SURAT","","","","42","","10300","1","2025-08-07 15:25:33","2025-12-06 21:36:58");
INSERT INTO customers VALUES("128","1","","RAHUL GAMIT","","","9510893398","","BARDOLI","BARDOLI","","","","","","200","1","2025-08-08 16:31:58","2025-08-08 18:48:12");
INSERT INTO customers VALUES("129","6","","DARPANBHAI BHATT","","","9925458161","","MOTA","BARDOLI","","","","7","","2200","1","2025-08-15 15:17:56","2025-08-15 15:27:18");
INSERT INTO customers VALUES("130","6","","SUNNY","","","9999978767","","AMBHETI","PALSANA","","","","14","","","1","2025-08-15 15:30:14","2025-08-15 15:31:27");
INSERT INTO customers VALUES("131","1","","TARUNBHAI BHARATBHAI DESAI","","","9925025285","24AFDPD8163M1ZC","FIRST FLOOR, SHIVANJALI ARCADE, STATION ROAD, BARDOLI, SURAT, GUJARAT","BARDOLI","","","","5","","","1","2025-08-18 12:24:06","2025-08-18 12:25:58");
INSERT INTO customers VALUES("132","1","","RANIAMBA","","","9328453782","","raniamba","VYARA","","","","22","","6900","1","2025-09-05 16:51:44","2025-10-09 14:56:32");
INSERT INTO customers VALUES("133","1","","Saho","","","9662135892","","Bardoli","Bardoli","","","","9","","","1","2025-09-13 18:35:17","2025-09-13 18:38:03");
INSERT INTO customers VALUES("134","1","","V SQUARE SPORT","","","8080755380","","NAVAPUR","NAVAPUR","","","","3","","1100","1","2025-09-15 14:33:30","2025-09-15 14:38:29");
INSERT INTO customers VALUES("135","1","","NILESH CHAUDHARI","","","8320968929","","MADHI","Bardoli","","","","","","","1","2025-09-16 17:00:31","2025-09-16 17:00:31");
INSERT INTO customers VALUES("136","1","","JENISH PATEL","","","9409643425","","BARDOLI MALIBA","BARDOLI","","","","6","","1900","1","2025-10-03 18:03:29","2025-10-03 19:01:47");
INSERT INTO customers VALUES("137","1","","TAKU CHAUDHARI","","","8980953248","","VANSHKUI","BARDOLI","","","","20","","5100","1","2025-10-03 18:14:45","2025-11-10 17:59:41");
INSERT INTO customers VALUES("138","1","","DHARMESH TRAVEL WORLD","","","7990581242","","BARDOLI","BARDOLI","","","","9","","","1","2025-10-03 18:23:33","2025-10-03 18:28:21");
INSERT INTO customers VALUES("139","1","","RATANIYA CRICKET CUB","","","9016719628","","RATANIYA","BARDOLI","","","","5","","1650","1","2025-10-03 18:32:41","2025-10-03 19:03:41");
INSERT INTO customers VALUES("140","1","","GAM VIKAS SAMITI KHARVASA","","","9638346460","","KHARVASHA","BARDOLI","","","","78","","12840","1","2025-10-03 18:38:14","2025-10-18 17:15:48");
INSERT INTO customers VALUES("141","1","","NITIN BHAI","","","6353036774","","NANICHER","VYARA","","","","9","","","1","2025-10-07 14:16:55","2025-10-07 14:20:44");
INSERT INTO customers VALUES("142","1","","PURVESH BHAI","","","9726611154","","RAMPURA","VYARA","","","","5","","","1","2025-10-07 14:23:02","2025-10-07 14:24:20");
INSERT INTO customers VALUES("143","2","","HIREN AHIR","","","9574898779","","NAVSARI","NAVSARI","","","","20","","2900","1","2025-10-14 15:27:46","2025-11-21 19:22:13");
INSERT INTO customers VALUES("144","1","","DAX TANDEL","","","8866341645","","NAVSARI","NAVSARI","","","","12","","","1","2025-10-16 16:44:01","2025-10-16 16:46:50");
INSERT INTO customers VALUES("145","1","","SUNIL CHAUDHARI","","","8780609227","","MADHI","BARDOLI","","","","8","","","1","2025-10-17 18:44:39","2025-10-18 14:18:10");
INSERT INTO customers VALUES("146","1","","ANIKET CHAUDHARI","","","8347178777","","MADHI","BARDOLI","","","","7","","2250","1","2025-10-18 17:23:51","2025-10-20 12:53:01");
INSERT INTO customers VALUES("147","1","","VIVEK KOKNI","","","9157169249","","SURALI","BARDOLI","","","","","","","1","2025-10-20 12:37:22","2025-10-20 12:37:22");
INSERT INTO customers VALUES("148","1","","BHOOMIT","","","8238965860","","SURALI","BARDOLI","","","","11","","3500","1","2025-10-20 12:46:42","2025-10-20 12:50:08");
INSERT INTO customers VALUES("149","1","","RUDHR","","","6356529817","","MADHI","BARDOLI","","","","5","","","1","2025-10-20 13:12:21","2025-10-20 13:20:33");
INSERT INTO customers VALUES("150","1","","AJAY BHAI LINGAD","","","7567932890","","LINGAD","SURAT","","","","","","-800","1","2025-10-21 17:32:13","2025-10-29 19:26:16");
INSERT INTO customers VALUES("151","1","","HIREN CHUDHARI","","","9726955810","","BORAKHADI","VYARA","","","","","","","1","2025-10-27 11:23:12","2025-10-27 11:23:12");
INSERT INTO customers VALUES("152","1","","PARTH BHAI","","","9157171203","","BARDOLI","BARDOLI","","","","3","","800","1","2025-10-27 16:08:46","2025-10-29 19:34:06");
INSERT INTO customers VALUES("153","1","","MAHAVEER BHAI","","","989839057","","KAMAREJ","KAMAREJ","","","","3","","","1","2025-10-31 18:20:59","2025-10-31 18:22:19");
INSERT INTO customers VALUES("154","1","","YUVARAJ BHAI KADODRA","","","9898277527","","KADODARA","KADODARA","","","","","","0","1","2025-11-01 13:34:28","2025-11-01 13:36:47");
INSERT INTO customers VALUES("155","1","","KARAN BHAI MACHI","","","7016021209","","DIGASH","DIGASH","","","","9","","","1","2025-11-01 14:57:32","2025-11-01 14:59:31");
INSERT INTO customers VALUES("156","1","","NILESH BHAI BHARTHANA","","","972743037","","BHARTHANA","SURAT","","","","10","","","1","2025-11-03 11:57:20","2025-11-22 17:54:21");
INSERT INTO customers VALUES("157","1","","MAHENDRA PAGARE","","","9904979745","","MADHI","MADHI","","","","11","","","1","2025-11-06 17:54:52","2025-11-06 17:58:04");
INSERT INTO customers VALUES("158","1","","SHIV HADPATI","","","8320518891","","KHOJ","BARDOLI","","","","","","","1","2025-11-18 14:36:53","2025-11-18 14:36:53");
INSERT INTO customers VALUES("159","1","","SHREE G TUITION CLASSES","","","9913319086","","GODAVARI","BARDOLI","","","","5","","150","1","2025-11-21 19:17:01","2025-11-21 19:21:03");
INSERT INTO customers VALUES("160","1","","SUMIT BHAI NAVSARI","","","8200108911","","NAVSARI","NAVSARI","","","","30","","","1","2025-11-22 17:47:57","2025-11-29 20:23:39");
INSERT INTO customers VALUES("161","1","","FIROJ BHAI","","","9664623609","","VALOD","VALOD","","","","6","","","1","2025-11-22 17:55:46","2025-11-29 20:29:48");
INSERT INTO customers VALUES("162","1","","ANAND BHAI","","","7069236549","","SAMTHAN","BARDOLI","","","","38","","","1","2025-11-22 17:58:45","2025-12-19 20:32:07");
INSERT INTO customers VALUES("163","1","","SUMIT BHAI AMALSADI","","","9601702954","","AMALSADI","BARDOLI","","","","5","","","1","2025-11-22 18:03:35","2025-11-22 18:04:57");
INSERT INTO customers VALUES("164","1","","Ayush Chaudhari","","","9023017493","","Ten - Nava Faliya","Bardoli","","","","","","","1","2025-11-23 12:19:39","2025-11-23 12:19:39");
INSERT INTO customers VALUES("165","1","","VIRAL GAVIT","","","9000000001","","UKAI","UKAI","","","","6","","","1","2025-11-24 14:06:57","2025-11-24 14:09:14");
INSERT INTO customers VALUES("166","1","","HARSAD BHAI  SISODHARA","","","7984781563","","SISODHARA","NAVSARI","","","","22","","","1","2025-11-26 18:56:09","2025-11-26 19:05:57");
INSERT INTO customers VALUES("167","1","","Sachin Chaudhari","","","8758604002","","Rupvada","Valod","","","","20","","","1","2025-11-27 14:57:27","2025-11-27 14:57:43");
INSERT INTO customers VALUES("168","1","","Naitik","","","8780983491","","Bardoli","Bardoli","","","","3","","","1","2025-11-28 13:55:19","2025-11-28 13:58:15");
INSERT INTO customers VALUES("169","1","","SHABBIR BARDOLI","","","9662663813","","BARDOLI","BARDOLI","","","","6","","","1","2025-11-28 18:05:26","2025-11-28 18:09:21");
INSERT INTO customers VALUES("170","1","","ROHITBHAI BARDOLI","","","8200914088","","BARDOLI","BARDOLI","","","","6","","","1","2025-11-28 18:14:03","2025-12-31 12:52:09");
INSERT INTO customers VALUES("171","1","","AVINASHBHAI","","","8866986879","","BARDOLI","BARDOLI","","","","42","","","1","2025-11-28 20:46:00","2025-11-28 21:09:56");
INSERT INTO customers VALUES("172","1","","DINESHBHAI","","","8469849746","","GODAVADI","BARDOLI","","","","20","","","1","2025-11-29 20:31:21","2025-11-29 20:35:48");
INSERT INTO customers VALUES("173","1","","VIJAY BHAI HALPATI","","","9712231056","","RUVA","BARDOLI","","","","4","","","1","2025-11-29 20:43:16","2025-11-29 20:47:07");
INSERT INTO customers VALUES("174","1","","REHAN BHAI BARDILI","","","8401070160","","BARDOLI","BARDOLI","","","","","","","1","2025-12-01 17:29:32","2025-12-01 17:29:32");
INSERT INTO customers VALUES("175","1","","HET PATEL MADHI","","","9723443321","","MADHI","BARDOLI","","","","3","","-720","1","2025-12-01 17:36:34","2025-12-01 17:42:54");
INSERT INTO customers VALUES("176","1","","ADHIYAN BHAI MADVI","","","6352788222","","MADVI","BARDOLI","","","","12","","","1","2025-12-01 17:48:23","2025-12-01 17:55:05");
INSERT INTO customers VALUES("177","1","","SHREE UMIYA SAW MILL","","","9824555942","","VYARA","VYARA","","","","11","","","1","2025-12-01 19:00:09","2025-12-01 19:02:58");
INSERT INTO customers VALUES("178","1","","KAUSHIK BHAI SADAKPOR","","","8155852285","","SADAKPOR","CHIKHALI","","","dip@jkindia","6","","","1","2025-12-02 14:22:04","2025-12-04 20:13:43");
INSERT INTO customers VALUES("179","1","","KRUSH RATHOD VARAD","","","7862888062","","VARAD","BARDOLI","","","","4","","","1","2025-12-02 18:48:09","2025-12-02 18:54:02");
INSERT INTO customers VALUES("180","1","","JAY KALARIYA","","","9913267632","","KAMREJ","KAMREJ","","","","36","","","1","2025-12-03 12:11:37","2025-12-03 12:18:54");
INSERT INTO customers VALUES("181","1","","ASHIR MEMAN","","","8200036772","","BARDOLI","BARDOLI","","","","18","","","1","2025-12-03 16:52:10","2025-12-03 16:56:43");
INSERT INTO customers VALUES("182","1","","HARSH PRAJAPATI NAVSARI","","","9328265562","","NAVSARI","NAVSARI","","","dip@jkindia","16","","","1","2025-12-03 17:06:27","2025-12-04 20:12:48");
INSERT INTO customers VALUES("183","4","","MFD NAVSARI","","","9924010807","","NAVSARI","NAVSARI","","","","53","","","1","2025-12-04 19:09:56","2025-12-04 20:14:38");
INSERT INTO customers VALUES("184","1","","RAJBHAI NASURA","","","9510038129","","NASURA","BARDOLI","","","","11","","","1","2025-12-04 19:17:30","2025-12-25 12:04:18");
INSERT INTO customers VALUES("185","1","","YAHYA PANCHBHAYA","","","9558616527","","KOSADI","BARDOLI","","","","9","","","1","2025-12-05 20:06:29","2025-12-05 20:08:57");
INSERT INTO customers VALUES("186","1","","KETANBHAI PATEL","","","9978901549","","GODAVADI","BARDOLI","","","","6","","","1","2025-12-06 17:24:45","2025-12-06 17:27:15");
INSERT INTO customers VALUES("187","1","","SHRI M K PATEL HIGHSCHOOL MADHI","","","9000000102","","MADHI","BARDOLI","","","","3","","","1","2025-12-06 17:34:33","2025-12-06 17:38:36");
INSERT INTO customers VALUES("188","1","","SADDAK QAZI","","","8000329195","","SURAT","SURAT","","","","20","","","1","2025-12-06 17:49:54","2025-12-06 18:11:12");
INSERT INTO customers VALUES("189","1","","DHAVAL DESAI","","","9586042661","","SYADALA","BARDOLI","","","","34","","","1","2025-12-06 18:19:26","2025-12-06 18:29:43");
INSERT INTO customers VALUES("190","1","","REHAN SHEIKH","","","9898789878","","QUBA PARK","BARDOLI","","","","","","","1","2025-12-07 15:12:03","2025-12-07 15:12:03");
INSERT INTO customers VALUES("191","1","","RUDRA KANBIVAD","","","9878987678","","MADHI","BARDOLI","","","","","","","1","2025-12-07 15:36:02","2025-12-07 15:36:02");
INSERT INTO customers VALUES("192","1","","SHUBHAMBHAI","","","8264878766","","BHATAR","SURAT","","","","6","","","1","2025-12-08 15:35:24","2025-12-08 15:37:06");
INSERT INTO customers VALUES("193","1","","EK PEHEL FOUNDATION","","","6354868860","","NAVSARI","NAVSARI","","","","10","","","1","2025-12-10 11:48:41","2025-12-10 11:54:25");
INSERT INTO customers VALUES("194","1","","KANISHKA VIDHYA SANKUL","","","7069037753","","MADVI","MADVI","","","","3","","","1","2025-12-10 14:34:08","2025-12-15 20:08:23");
INSERT INTO customers VALUES("195","1","","ARUN BHAI","","","9737074502","","KOSAMBA","KOSAMBA","","","","15","","","1","2025-12-12 15:05:45","2025-12-12 15:11:29");
INSERT INTO customers VALUES("196","1","","M.K. PATEL SCHOOL","","","2365124862","","MADHI","MADHI","","","","19","","","1","2025-12-15 20:12:18","2025-12-27 17:20:54");
INSERT INTO customers VALUES("197","1","","MOHIT BHAI","","","7859825451","","BARDOLI","BARDOLI","","","","4","","","1","2025-12-15 20:25:25","2025-12-15 20:29:03");
INSERT INTO customers VALUES("198","1","","OM SADADIWALA","","","7016109837","","ANKLESHWAR","ANKLESHWAR","","","","10","","","1","2025-12-18 11:20:14","2025-12-18 11:22:32");
INSERT INTO customers VALUES("199","1","","HARDIK RATHOD","","","63521228658","","SARBHAN","BARDOLI","","","","","","","1","2025-12-18 11:38:28","2025-12-18 11:38:28");
INSERT INTO customers VALUES("200","1","","REHAN BHAI BARDILI","","","9106722402","","BARDOLI","BARDOLI","","","","","","","1","2025-12-18 11:41:03","2025-12-18 11:41:03");
INSERT INTO customers VALUES("201","1","","AFFAN BARDOLI","","","9227058944","","BARDOLI","BARDOLI","","","","7","","","1","2025-12-18 11:46:22","2025-12-18 11:49:34");
INSERT INTO customers VALUES("202","1","","SUNIL BHAI","","","7990017699","","BARDOLI","BARDOLI","","","","8","","","1","2025-12-18 11:52:16","2025-12-18 11:56:34");
INSERT INTO customers VALUES("203","1","","KALPESH D. PATEL","","","9737934341","","CHIKHLI","CHIKHLI","","","","27","","","1","2025-12-18 12:05:46","2025-12-18 12:24:04");
INSERT INTO customers VALUES("204","1","","HARSHIL PATEL","","","7043525775","","BARDOLI","BARDOLI","","","","","","","1","2025-12-18 12:26:24","2025-12-18 12:26:24");
INSERT INTO customers VALUES("205","1","","AJAY BHAI SHEGVA","","","2541352514","","SHEGVA","BARDOLI","","","","","","","1","2025-12-18 12:29:53","2025-12-18 12:29:53");
INSERT INTO customers VALUES("206","1","","NAYTIK PATEL","","","9924060026","","BARDOLI","BARDOLI","","","","10","","","1","2025-12-18 13:19:03","2025-12-18 13:22:13");
INSERT INTO customers VALUES("207","1","","SOHNG PRAJAPATI","","","9601603440","","NAVSARI","NAVSARI","","","","12","","","1","2025-12-18 14:27:53","2025-12-18 14:33:16");
INSERT INTO customers VALUES("208","1","","NIKHIL HALPATI","","","25648124869","","VADHAVA","BARDOLI","","","","","","","1","2025-12-20 15:14:09","2025-12-20 15:14:09");
INSERT INTO customers VALUES("209","1","","DARSAN BHAI","","","9601169764","","KHANPUR","BARDOLI","","","","13","","","1","2025-12-20 15:23:12","2025-12-20 15:29:35");
INSERT INTO customers VALUES("210","1","","ROHITBHAI GHORI","","","9537034639","","SURAT","SURAT","","","","38","","","1","2025-12-20 19:32:08","2025-12-20 19:37:19");
INSERT INTO customers VALUES("211","1","","NIKHIL HALPATI","","","9898987898","","VADHAVA","BARDOLI","","","","","","","1","2025-12-20 19:39:06","2025-12-20 19:39:06");
INSERT INTO customers VALUES("212","2","","ARYAN RABARI","","","9898978987","","MADHI","MADHI","","","","15","","","1","2025-12-20 19:49:09","2025-12-20 20:00:00");
INSERT INTO customers VALUES("213","1","","AYUSHBHAI","","","9876787879","","KHOJ","BARDOLI","","","","","","","1","2025-12-20 20:00:28","2025-12-20 20:00:28");
INSERT INTO customers VALUES("214","1","","ALTAF HANSLOD","","","915419437","","PANETHA","KOSAMBA","","","","17","","","1","2025-12-22 18:18:40","2025-12-22 18:21:51");
INSERT INTO customers VALUES("215","1","","ANKUR PATEL","","","+13372742010","","USA","USA","","","","","","","1","2025-12-22 20:16:03","2025-12-22 20:16:03");
INSERT INTO customers VALUES("216","1","","VIKASBHAI","","","8149843043","","BABEN","BARDOLI","","","","19","","","1","2025-12-22 20:21:11","2025-12-22 20:22:14");
INSERT INTO customers VALUES("217","6","","MEGHA JAIN","","","7600177709","","BARDOLI","BARDOLI","","","","4","","","1","2025-12-23 14:32:31","2025-12-23 14:32:56");
INSERT INTO customers VALUES("218","1","","KEVAL RUDANI","","","8511891363","","LAXMI VILLA","BARDOLI","","","","17","","","1","2025-12-23 15:26:07","2025-12-23 15:30:35");
INSERT INTO customers VALUES("219","1","","BHULA FADIYA CRICKET CLUB","","","9574006677","","NAVSARI","NAVSARI","","","","21","","","1","2025-12-23 18:20:11","2025-12-23 18:22:26");
INSERT INTO customers VALUES("220","1","","MANOJSINGH JADAV","","","8347312896","","SANAD","AHMEDABAD","","","","22","","","1","2025-12-23 20:23:15","2025-12-23 20:28:31");
INSERT INTO customers VALUES("221","1","","AMIRBHAI SAKRI","","","5454565456","","SAKRI","BARDOLI","","","","","","","1","2025-12-25 11:58:31","2025-12-25 11:58:31");
INSERT INTO customers VALUES("222","4","","HITKUMAR ASHOKKUMAR KHANDOR","ANK SOLAR ENERGY","","7567149266","24FBWPK5337N1ZT","3RD FLOOR, 301, WESTERN ARENA, NEAR MADHUBAN CIRCLE, GREEN CITY ROAD,","PAL, SURAT","Gujarat","395009","","6","","","1","2025-12-25 18:50:37","2025-12-25 18:53:44");
INSERT INTO customers VALUES("223","1","","TARUN CHAUDHARI","","","9979133121","","BELDHA","BARDOLI","","","","","","","1","2025-12-31 15:26:29","2025-12-31 15:26:29");
INSERT INTO customers VALUES("224","1","","SUNNY CHAUDHARI","","","9723983256","","MADHI","BARDOLI","","","","","","","1","2025-12-31 16:01:33","2025-12-31 16:01:33");
INSERT INTO customers VALUES("225","1","","SUNIL BHAI AMALPOR","","","9265489411","","AMALPOR","NAVSARI","","","","8","","","1","2025-12-31 16:20:15","2025-12-31 16:25:38");
INSERT INTO customers VALUES("226","1","","MUKESHBHAI  KHOJ","","","9586412135","","Khoj","Bardoli","","","","27","","","1","2026-01-02 19:01:17","2026-01-02 19:06:37");
INSERT INTO customers VALUES("227","1","","UMESH BHAI BARSOLI","","","8160418963","","Bardoli","Bardoli","","","","9","","","1","2026-01-02 19:12:19","2026-01-02 19:14:16");
INSERT INTO customers VALUES("228","1","","UNESHBHAI","","","9638408111","","BARDOLI","BARDOLI","","","","9","","","1","2026-01-03 19:03:43","2026-01-03 19:06:59");
INSERT INTO customers VALUES("229","1","","HET TAILOR","","","8849536874","","MOTA","BARDOLI","","","","9","","","1","2026-01-03 19:08:39","2026-01-03 19:10:30");
INSERT INTO customers VALUES("230","1","","PATEL PREET","","","9099444680","","TIMBARVA","BARDOLI","","","","5","","","1","2026-01-03 19:11:51","2026-01-11 13:44:21");
INSERT INTO customers VALUES("231","1","","V. A. CHAUDHARI (PSI) SIR","","","8160580446","","SURAT","SURAT","","","","40","","","1","2026-01-06 14:48:52","2026-01-06 14:57:49");
INSERT INTO customers VALUES("232","1","","AADAM CHANAKIYAPURI","","","6356723679","","BARDOLI","BARDOLI","","","","8","","","1","2026-01-06 16:06:42","2026-01-06 16:07:29");
INSERT INTO customers VALUES("233","1","","NIRAL CHAUDHARI","","","9328236468","","VADHVANIA","BARDOLI","","","","23","","","1","2026-01-07 14:14:53","2026-01-11 16:36:08");
INSERT INTO customers VALUES("234","1","","NEEL PATEL","","","7777984768","","SADAKPOR","CHIKHLI","","","","36","","","1","2026-01-09 12:48:03","2026-01-09 12:50:48");
INSERT INTO customers VALUES("235","1","","DEVABHAI","","","8758671336","","DIGAS","BARDOLI","","","","18","","","1","2026-01-10 12:34:00","2026-01-10 13:14:01");
INSERT INTO customers VALUES("236","1","","SAMEER RAYAN BROTHERS","","","8460288530","","BARDOLI","BARDOLI","","","","15","","","1","2026-01-11 14:06:50","2026-01-12 15:20:18");
INSERT INTO customers VALUES("237","1","","ROSVAD ROYAL GROUP","","","9879215191","","ROSVAD","BARDOLI","","","","45","","","1","2026-01-11 14:13:49","2026-01-11 14:23:30");
INSERT INTO customers VALUES("238","1","","KIRAN SANJAYBHAI HALPATI","","","7016308102","","BARDOLI","BARDOLI","","","","12","","","1","2026-01-11 14:36:24","2026-01-11 14:37:21");
INSERT INTO customers VALUES("239","1","","GANGPUR SPORTS CLUB","","","8758654087","","GANGPUR","BARDOLI","","","","33","","","1","2026-01-11 14:41:46","2026-01-11 14:47:46");
INSERT INTO customers VALUES("240","1","","ASHWINBHAI DAHEJ","","","9099901072","","DAHEJ","BHARUCH","","","","4","","","1","2026-01-11 14:51:28","2026-01-11 14:52:23");
INSERT INTO customers VALUES("241","1","","SUNILBHAI AMADPOR","","","9854345431","","NAVSARI","NAVSARI","","","","11","","","1","2026-01-11 14:53:07","2026-01-11 14:55:36");
INSERT INTO customers VALUES("242","1","","PANKAJBHAI AGRAWAL SAMAJ","","","6565656565","","BARDOLI","BARDOLI","","","","4","","","1","2026-01-11 14:56:29","2026-01-11 14:56:57");
INSERT INTO customers VALUES("243","1","","NEEL PATEL","","","1212121212","","AMALPOR","AMALPOR","","","","","","","1","2026-01-11 14:59:14","2026-01-11 14:59:14");
INSERT INTO customers VALUES("244","1","","RITESH CHAUDHARI","","","8543212345","","MADHI","BARDOLI","","","","20","","","1","2026-01-11 15:03:52","2026-01-11 15:07:26");
INSERT INTO customers VALUES("245","1","","NISCHAY RABARI","","","9879910118","","MADHI","BARDOLI","","","","17","","","1","2026-01-11 15:09:30","2026-01-11 15:12:54");
INSERT INTO customers VALUES("246","1","","AJAYBHAI DAHOD","","","7777777777","","DAHOD","GODHRA","","","","","","","1","2026-01-11 15:13:46","2026-01-11 15:13:46");
INSERT INTO customers VALUES("247","1","","VISHAL PATEL","","","9099151856","","DAMKA","HAJIRA SURAT","","","","37","","","1","2026-01-11 15:16:22","2026-01-11 15:21:05");
INSERT INTO customers VALUES("248","1","","ASHESHBHAI","UMARPADA SHIKSHAK SANGH","","9099734894","","BARDOLI","BARDOLI","","","","21","","","1","2026-01-11 15:41:17","2026-01-11 15:43:16");
INSERT INTO customers VALUES("249","1","","VIPUL CHAUDHARI","","","8888888888","","MADHI KOTMUNDA","BARDOLI","","","","22","","","1","2026-01-11 15:47:40","2026-01-11 15:50:11");
INSERT INTO customers VALUES("250","1","","BHAVESHBHAI NAVSARI","","","7016459176","","NAVSARI","NAVSARI","","","","49","","","1","2026-01-11 15:55:43","2026-01-11 16:00:11");
INSERT INTO customers VALUES("251","1","","ASHISH GAMIT","BAGAYTI KHETI","","9773114663","","BARDOLI","BARDOLI","","","","19","","","1","2026-01-11 16:15:01","2026-01-11 16:21:03");
INSERT INTO customers VALUES("252","1","","DHARMIK GADARIYA","","","9974773888","","SARDAR VILLA","BARDOLI","","","","","","","1","2026-01-11 16:22:32","2026-01-11 16:22:32");
INSERT INTO customers VALUES("253","1","","LUCKY HALPATI","","","9876567898","","MADHI","BARDOLI","","","","11","","","1","2026-01-11 16:26:46","2026-01-11 16:27:37");
INSERT INTO customers VALUES("254","1","","DEVABHAI RATHOD DIGAS","","","9316451573","","DIGAS","BARDOLI","","","","15","","","1","2026-01-11 16:28:43","2026-01-11 16:30:52");
INSERT INTO customers VALUES("255","1","","YASH PATEL","","","8799184024","","SAMTHAN","BARDOLI","","","","11","","","1","2026-01-12 15:21:01","2026-01-12 15:21:43");
INSERT INTO customers VALUES("256","1","","JAINIL CHAUDHARI","","","9327497922","","KARVALI","MANDVI","","","","","","","1","2026-01-13 16:05:15","2026-01-13 16:05:15");
INSERT INTO customers VALUES("257","1","","KRISHNA J PATEL","","","9574634496","","JORAVAR PEER","VYARA","","","","","","","1","2026-01-13 16:06:00","2026-01-13 16:06:00");
INSERT INTO customers VALUES("258","1","","MIRAL PATEL","","","9099459379","","RIDRAKSH DHAMDOD","BARDOLI","","","","","","","1","2026-01-13 16:06:33","2026-01-13 16:06:33");
INSERT INTO customers VALUES("259","1","","USMAIL VANZARIYA","","","9512243802","","BALESHWAR","BARDOLI","","","","7","","","1","2026-01-13 16:07:10","2026-01-13 16:18:37");
INSERT INTO customers VALUES("260","1","","સુરત જિલ્લા પ્રાથમિક શિક્ષક સંઘ","","","9925124898","","SURAT","SURAT","","","","28","","","1","2026-01-13 16:07:55","2026-01-13 16:21:35");



CREATE TABLE `deliveries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `address` text NOT NULL,
  `delivered_by` varchar(191) DEFAULT NULL,
  `recieved_by` varchar(191) DEFAULT NULL,
  `file` varchar(191) DEFAULT NULL,
  `note` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `departments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO departments VALUES("1","BARDOLI SHOP","0","2025-05-01 14:53:53","2025-05-01 14:54:37");
INSERT INTO departments VALUES("2","COMMON","0","2025-12-04 20:06:57","2025-12-04 20:08:14");



CREATE TABLE `deposits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `amount` double NOT NULL,
  `customer_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `employees` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone_number` varchar(191) NOT NULL,
  `department_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `image` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `country` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `expense_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO expense_categories VALUES("1","000001","TRANSPORTATION EXP.","1","2025-04-18 14:05:30","2025-04-26 15:32:21");
INSERT INTO expense_categories VALUES("2","000002","WATER","1","2025-04-18 14:05:48","2025-04-18 14:05:48");
INSERT INTO expense_categories VALUES("3","000003","TEA","1","2025-04-18 14:06:07","2025-04-18 14:06:07");
INSERT INTO expense_categories VALUES("4","000004","GENERAL  EXP.","1","2025-04-26 15:26:33","2025-04-26 15:26:33");
INSERT INTO expense_categories VALUES("5","000005","STATIONARY EXP.","1","2025-04-26 15:26:50","2025-04-26 15:26:50");
INSERT INTO expense_categories VALUES("6","000006","LABOUR EXP.","1","2025-04-26 15:27:15","2025-04-26 15:27:15");
INSERT INTO expense_categories VALUES("7","000007","SHOP RENT EXP.","1","2025-04-26 15:40:46","2025-04-26 15:40:46");
INSERT INTO expense_categories VALUES("8","000008","SALARY EXP. (DEEP DHIMMAR)","1","2025-04-26 15:41:51","2025-04-26 15:41:51");
INSERT INTO expense_categories VALUES("9","000009","MOBILE EXP.","1","2025-04-26 15:47:05","2025-04-26 15:47:05");
INSERT INTO expense_categories VALUES("10","000010","MARKETING EXP.","1","2025-05-17 20:00:17","2025-05-17 20:00:17");
INSERT INTO expense_categories VALUES("11","000011","GST EXP.","1","2025-05-26 17:52:28","2025-05-26 17:52:28");



CREATE TABLE `expenses` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `expense_category_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `cash_register_id` int(11) DEFAULT NULL,
  `amount` double NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=187 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO expenses VALUES("22","er-20250501-032134","4","1","8","1","","100","Pragati General Store : phenyl and tea","2025-05-01 15:21:34","2025-05-02 16:57:18");
INSERT INTO expenses VALUES("23","er-20250501-071248","1","1","8","1","","4385","DELHIVERY : NIZAM METAL WORKS MORADABAD TO BARDOLI","2025-05-01 19:12:48","2025-05-02 16:57:08");
INSERT INTO expenses VALUES("24","er-20250502-045634","3","1","8","1","","930","KAMLESH BANARAS : MARCH MONTH TEA BILL","2025-05-02 16:56:34","2025-05-02 16:56:34");
INSERT INTO expenses VALUES("25","er-20250510-015924","4","1","8","1","","1200","RASHMIKABEN PATIL : Monthly cleaning cost April 2025","2025-05-10 13:59:24","2025-06-07 14:42:18");
INSERT INTO expenses VALUES("26","er-20250510-032334","1","1","8","1","","1110","JAIPUR GOLDEN : JALANDHAR TO BARDOLI DELTA SOUVENIRS PVT LTD","2025-05-10 15:23:34","2025-05-10 15:23:34");
INSERT INTO expenses VALUES("27","er-20250510-032421","1","1","8","1","","110","RAMESH BHAI : JAIPUR GOLDEN BARDOLI TO SHOP","2025-05-10 15:24:21","2025-05-10 15:24:21");
INSERT INTO expenses VALUES("28","er-20250513-082614","8","1","8","29","","10100","DEEP DHIMMAR : SALARY APRIL 2025","2025-05-13 20:26:14","2025-11-10 17:51:20");
INSERT INTO expenses VALUES("29","er-20250515-031252","2","1","8","1","","600","HITESHBHAI : APRIL WATER BILL","2025-05-15 15:12:52","2025-05-15 15:12:52");
INSERT INTO expenses VALUES("30","er-20250517-075607","1","1","8","1","","220","OM RAVI TRANSPORT : MUMBAI TO BARDOLI","2025-05-17 19:56:07","2025-05-17 19:56:07");
INSERT INTO expenses VALUES("31","er-20250517-075711","4","1","8","1","","10","RAJESHBHAI : LABOUR CHARGE","2025-05-17 19:57:11","2025-05-17 19:57:11");
INSERT INTO expenses VALUES("32","er-20250517-080107","10","1","8","1","","4200","BARDOLI TOWN : REEL MAKING AND SHARING CHARGE","2025-05-17 20:01:07","2025-05-17 20:01:07");
INSERT INTO expenses VALUES("33","er-20250524-060241","6","1","8","30","","4500","LALU PANCHAL : BAT STAND MAKING LABOUR EXP.","2025-05-24 18:02:41","2025-05-26 17:17:42");
INSERT INTO expenses VALUES("34","er-20250526-052549","4","1","8","1","","30","RAMESHBHAI : PLASTIC GLASS EXP.","2025-05-26 17:25:49","2025-05-26 17:25:49");
INSERT INTO expenses VALUES("35","er-20250526-055419","11","1","4","1","","9767","GOVT OF INDIA : GST PAYMENT FOR APRIL-2025","2025-05-26 17:54:19","2025-05-26 17:54:19");
INSERT INTO expenses VALUES("36","er-20250529-061816","9","1","8","30","","350","MOBILE TECH : SHOP MOBILE RECHARGE","2025-05-29 18:18:16","2025-05-29 19:19:28");
INSERT INTO expenses VALUES("37","er-20250529-072038","7","1","4","1","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT APRIL - 2025","2025-05-29 19:20:38","2025-05-29 19:20:38");
INSERT INTO expenses VALUES("38","er-20250530-051854","4","1","8","1","","1866","KANGAN ELECTRICALS : INVERTER WIRING MATERIAL","2025-05-30 17:18:54","2025-05-30 17:18:54");
INSERT INTO expenses VALUES("39","er-20250531-052710","1","1","8","32","","3740","JAIPUR GOLDEN : JALANDHAR TO BARDOLI DELTA SOUVENIRS PVT LTD","2025-05-31 17:27:10","2025-05-31 17:27:10");
INSERT INTO expenses VALUES("40","er-20250531-052758","1","1","8","32","","230","RAMESH BHAI : JAIPUR GOLDEN BARDOLI TO SHOP","2025-05-31 17:27:58","2025-05-31 17:27:58");
INSERT INTO expenses VALUES("41","er-20250604-080106","3","1","9","1","","100","BANARAS TEA : TEA EXP.","2025-06-04 20:01:06","2025-06-04 20:01:06");
INSERT INTO expenses VALUES("42","er-20250604-080145","4","1","9","1","","100","NATIONAL ZEROX : STICKER PRINTING","2025-06-04 20:01:45","2025-06-04 20:01:45");
INSERT INTO expenses VALUES("43","er-20250606-011124","4","1","9","32","","82","PRAJAPATI HARDWARE : TOOLS - SCREW DRIVER","2025-06-06 13:11:24","2025-06-06 13:11:24");
INSERT INTO expenses VALUES("44","er-20250607-024151","4","1","9","1","","90","RAMAN BHAI :  Monthly Pooja Flower bill - May 2025","2025-06-07 14:41:51","2025-06-07 14:41:51");
INSERT INTO expenses VALUES("45","er-20250607-024237","4","1","9","1","","1200","RASHMIKABEN PATIL : Monthly cleaning cost May 2025","2025-06-07 14:42:37","2025-06-07 14:42:37");
INSERT INTO expenses VALUES("46","er-20250611-103050","7","1","4","1","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT MAY - 2025","2025-06-11 22:30:50","2025-06-11 22:30:50");
INSERT INTO expenses VALUES("47","er-20250611-103144","8","1","4","1","","10000","DEEP DHIMMAR : SALARY MAY 2025","2025-06-11 22:31:44","2025-11-10 17:50:49");
INSERT INTO expenses VALUES("48","er-20250612-115851","3","1","9","32","","850","BANARAS TEA : TEA EXP. MAY - 2025","2025-06-12 11:58:51","2025-06-12 16:21:48");
INSERT INTO expenses VALUES("49","er-20250612-121631","4","1","9","32","","40","RAMAN BHAI : PLASTIC SPOON BILL","2025-06-12 12:16:31","2025-06-12 16:22:14");
INSERT INTO expenses VALUES("50","er-20250612-042040","2","1","9","1","","810","HITESHBHAI : WATER BILL MAY  2025","2025-06-12 16:20:40","2025-06-14 18:14:38");
INSERT INTO expenses VALUES("51","er-20250614-015925","4","1","9","30","","135","JAY JAL DEVI KIRANA STORE : COLD DRINK","2025-06-14 13:59:25","2025-06-23 17:57:50");
INSERT INTO expenses VALUES("52","er-20250617-065547","4","1","9","32","","800","PATIDAR HARDWARE : LOCK","2025-06-17 18:55:47","2025-06-17 18:55:47");
INSERT INTO expenses VALUES("53","er-20250621-062013","4","1","9","30","","50","JAY JALDEVI KIARANA STORE: FINYLE","2025-06-21 18:20:13","2025-06-21 18:20:13");
INSERT INTO expenses VALUES("54","er-20250623-052458","1","1","9","32","","810","JAIPUR GOLDEN;-BAT'S DELIVERY CHARGE","2025-06-23 17:24:58","2025-06-30 15:27:59");
INSERT INTO expenses VALUES("55","er-20250623-053511","6","1","9","32","","300","BHAVIN;-WIRING CHARG","2025-06-23 17:35:11","2025-06-23 17:47:08");
INSERT INTO expenses VALUES("56","er-20250628-051319","9","1","4","30","","999","RAJAN PATEL: MOBILE RECHARGE","2025-06-28 17:13:19","2025-06-28 17:13:19");
INSERT INTO expenses VALUES("57","er-20250630-032835","1","1","9","1","","80","RAMESH BHAI : JAIPUR GOLDEN BARDOLI TO SHOP","2025-06-30 15:28:35","2025-06-30 15:28:35");
INSERT INTO expenses VALUES("58","er-20250630-033006","3","1","9","1","","45","BANARAS TEA : TEA EXP.","2025-06-30 15:30:06","2025-06-30 15:30:06");
INSERT INTO expenses VALUES("59","er-20250630-060323","11","1","4","1","","2941","GOVT OF INDIA : GST PAYMENT FOR MAY-2025","2025-06-30 18:03:23","2025-06-30 18:05:12");
INSERT INTO expenses VALUES("60","er-20250630-073403","4","1","9","1","","468","GEN EXP. : MISCELLANEOUS","2025-06-30 19:34:03","2025-06-30 19:34:45");
INSERT INTO expenses VALUES("61","er-20250701-030303","4","1","10","32","","60","RAMAN BHAI;-GARBAGE BAG","2025-07-01 15:03:03","2025-07-01 15:03:03");
INSERT INTO expenses VALUES("62","er-20250701-053143","3","1","10","32","","1180","BANARAS TEA : TEA EXP","2025-07-01 17:31:43","2025-07-01 17:31:43");
INSERT INTO expenses VALUES("63","er-20250703-051151","4","1","10","32","","50","INDIAN PETROL PUMP:- PETROL","2025-07-03 17:11:51","2025-07-03 17:11:51");
INSERT INTO expenses VALUES("64","er-20250709-034228","4","1","10","32","","1400","RASHMIKABEN PATIL : Monthly cleaning cost JUNE 2025","2025-07-09 15:42:28","2025-07-11 16:44:47");
INSERT INTO expenses VALUES("65","er-20250711-045457","4","1","10","1","","250","Donation to Gauri Putra Ganesh Mandal.","2025-07-11 16:54:57","2025-07-11 16:54:57");
INSERT INTO expenses VALUES("66","er-20250711-065119","8","1","4","30","","10500","DEEP DHIMMAR: SALARY JUNE 2025","2025-07-11 18:51:19","2025-07-11 18:54:32");
INSERT INTO expenses VALUES("67","er-20250711-065406","7","1","4","30","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT JUNE - 2025","2025-07-11 18:54:06","2025-07-15 16:43:41");
INSERT INTO expenses VALUES("68","er-20250715-044304","4","1","4","30","","6999","GTPL BARDOLI: WI-FI INTERNET SERRVICES","2025-07-15 16:43:04","2025-07-15 16:43:31");
INSERT INTO expenses VALUES("69","er-20250715-054723","5","1","10","30","","1260","VISTAPRINTS: VISITING CARDS PRINTING","2025-07-15 17:47:23","2025-07-15 17:47:23");
INSERT INTO expenses VALUES("70","er-20250715-062959","4","1","10","30","","80","JAY JALDEVI KIRANA STORES: TOILETERIES","2025-07-15 18:29:59","2025-07-15 18:29:59");
INSERT INTO expenses VALUES("71","er-20250717-062127","4","1","10","30","","95","KANTIBHAI: DISPOSABLE DISH","2025-07-17 18:21:27","2025-07-17 18:21:27");
INSERT INTO expenses VALUES("72","er-20250722-072132","11","1","4","1","","2736","GOVT OF INDIA : GST PAYMENT FOR JUNE-2025","2025-07-22 19:21:32","2025-07-22 19:21:32");
INSERT INTO expenses VALUES("73","er-20250722-072618","5","1","4","1","","3127","MITAL POLYPLAST PVT : GOLDEN/SILVER AND TRANSPARENT SHEET","2025-07-22 19:26:18","2025-07-22 19:26:18");
INSERT INTO expenses VALUES("74","er-20250722-072741","4","1","4","1","","3540","HDFC BANK : AVERAGE QUARTERLY MINIMUM BALANCE CHARGE","2025-07-22 19:27:41","2025-07-22 19:27:41");
INSERT INTO expenses VALUES("75","er-20250724-120002","4","1","9","32","","260","RAMAN BHAI : Monthly Pooja Flower bill - JUNE 2025","2025-07-24 12:00:02","2025-07-25 12:59:39");
INSERT INTO expenses VALUES("76","er-20250725-125924","4","1","10","32","","35","JAY JALDEVI KIARANA STORE: FINYLE","2025-07-25 12:59:24","2025-07-25 12:59:24");
INSERT INTO expenses VALUES("77","er-20250802-050215","3","1","10","32","","1250","BANARAS TEA : TEA EXP","2025-08-02 17:02:15","2025-08-02 17:02:15");
INSERT INTO expenses VALUES("78","er-20250805-052847","4","1","10","32","","1200","RASHMIKABEN PATIL : Monthly cleaning cost  JULY 2025","2025-08-05 17:28:47","2025-09-08 15:01:33");
INSERT INTO expenses VALUES("79","er-20250806-042131","4","1","10","29","","2070","EKTA GROUP SURALI : SPONSORSHIP","2025-08-06 16:21:31","2025-08-06 17:15:24");
INSERT INTO expenses VALUES("80","er-20250808-064530","8","1","10","30","","9100","DEEP DHIMMAR: SALARY JULY 2025","2025-08-08 18:45:30","2025-09-08 18:10:46");
INSERT INTO expenses VALUES("81","er-20250908-025454","3","1","11","32","","550","BANARAS TEA : TEA EXP AUGUST 2025","2025-09-08 14:54:54","2025-09-08 14:54:54");
INSERT INTO expenses VALUES("82","er-20250908-030449","4","1","11","32","","1400","RASHMIKABEN PATIL : MONTHLY CLEANING COST AUGUST 2025","2025-09-08 15:04:49","2025-09-12 17:47:34");
INSERT INTO expenses VALUES("84","er-20250908-052130","7","1","4","29","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT JULY - 2025","2025-08-30 17:21:30","2025-09-08 17:21:30");
INSERT INTO expenses VALUES("85","er-20250908-053111","11","1","4","29","","2700","GOVT OF INDIA : GST PAYMENT FOR JULY-2025","2025-08-30 17:31:11","2025-09-08 17:31:11");
INSERT INTO expenses VALUES("86","er-20250908-061144","8","1","4","29","","8000","DEEP DHIMMAR: SALARY AUG 2025","2025-09-08 18:11:44","2025-09-08 18:11:44");
INSERT INTO expenses VALUES("87","er-20250908-063141","1","1","4","29","","1450","JAIPUR GOLDEN : DELHI TO BARDOLI EVERWEAR  INDUSTRIES","2025-08-30 18:31:41","2025-09-08 18:31:41");
INSERT INTO expenses VALUES("88","er-20250908-063217","1","1","4","29","","150","RAMESH BHAI : JAIPUR GOLDEN BARDOLI TO SHOP","2025-08-30 18:32:17","2025-09-08 18:38:46");
INSERT INTO expenses VALUES("89","er-20250912-055013","7","1","4","29","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT AUG - 2025","2025-09-12 17:50:13","2025-09-12 17:50:13");
INSERT INTO expenses VALUES("90","er-20250916-052647","4","1","11","30","","1650","RED CHILLIES RESTUARANT: SUPPLIER LUNCH","2025-09-16 17:26:47","2025-09-16 17:26:47");
INSERT INTO expenses VALUES("91","er-20251001-060118","4","1","11","32","","70","JAY JALDEVI KIARANA STORE: FINYLE","2025-09-23 18:01:18","2025-10-01 18:01:18");
INSERT INTO expenses VALUES("92","er-20251001-060404","1","1","11","32","","220","OM RAVI TRANSPORT CO :-  BHIWANDI TO BARDILI","2025-09-24 18:04:04","2025-10-01 18:04:04");
INSERT INTO expenses VALUES("93","er-20251001-060757","4","1","11","32","","30","RAMESHBHAI : PLASTIC GLASS EXP.","2025-09-24 18:07:57","2025-10-01 18:07:57");
INSERT INTO expenses VALUES("94","er-20251001-061116","4","1","11","32","","500","COMPUTECH SOLUTIONS :- PRINTER SERVICE AND INK","2025-09-26 18:11:16","2025-10-01 18:11:16");
INSERT INTO expenses VALUES("95","er-20251003-105643","4","1","11","32","","200","JAY JALDEVI KIARANA STORE: COLOR","2025-09-27 10:56:43","2025-10-03 10:58:17");
INSERT INTO expenses VALUES("96","er-20251003-105956","4","1","11","32","","380","RAMESHBHAI : PLASTIC BAG","2025-09-27 10:59:56","2025-10-03 10:59:56");
INSERT INTO expenses VALUES("97","er-20251003-110330","4","1","11","32","","100","JAY JALDEVI KIARANA STORE: DUSTBIN","2025-09-27 11:03:30","2025-10-03 11:03:30");
INSERT INTO expenses VALUES("98","er-20251003-070741","3","1","12","29","","530","BANARAS TEA : TEA EXP SEPTEMBER 2025","2025-10-03 19:07:41","2025-10-10 18:45:22");
INSERT INTO expenses VALUES("99","er-20251006-064210","4","1","12","32","","160","RAMESHBHAI :- POLISH AND NEPTIN","2025-10-06 18:42:10","2025-10-10 18:45:54");
INSERT INTO expenses VALUES("100","er-20251006-064515","4","1","12","32","","180","RAMAN BHAI :  Pooja Flower","2025-10-06 18:45:15","2025-10-10 18:46:04");
INSERT INTO expenses VALUES("101","er-20251007-023158","1","1","12","32","","100","RAMESH BHAI : JAIPUR GOLDEN BARDOLI TO SHOP","2025-10-07 14:31:58","2025-10-10 18:50:06");
INSERT INTO expenses VALUES("102","er-20251007-023430","4","1","12","32","","100","VIJAY ELECTRONICS :- CABLE TIE AND CLAMP","2025-10-07 14:34:30","2025-10-10 18:50:33");
INSERT INTO expenses VALUES("103","er-20251009-060842","4","1","12","32","","130","DILKHUSH DABELI :- DABELI","2025-10-09 18:08:42","2025-10-09 18:08:42");
INSERT INTO expenses VALUES("104","er-20251009-061210","4","1","12","32","","330","RAMAN BHAI : POOJA  FLOWER","2025-10-09 18:12:10","2025-10-09 18:12:10");
INSERT INTO expenses VALUES("105","er-20251010-022434","11","1","4","32","","2766","GOVT OF INDIA : GST PAYMENT FOR AUG-2025","2025-10-10 14:24:34","2025-10-10 14:27:47");
INSERT INTO expenses VALUES("106","er-20251010-030342","7","1","4","32","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT SEPT - 2025","2025-10-10 15:03:42","2025-10-10 15:03:42");
INSERT INTO expenses VALUES("107","er-20251010-031129","4","1","4","32","","2000","PRINCE PRAJAPATI : VIDEO AND PHOTOGRAPHY","2025-10-10 15:11:29","2025-10-10 18:48:10");
INSERT INTO expenses VALUES("108","er-20251010-064245","8","1","4","29","","9100","DEEP DHIMMAR: SALARY SEP 2025","2025-10-10 18:42:45","2025-10-10 18:42:45");
INSERT INTO expenses VALUES("109","er-20251014-032539","9","1","12","32","","800","RAJAN PATEL: MOBILE RECHARGE","2025-10-14 15:25:39","2025-10-14 15:25:39");
INSERT INTO expenses VALUES("110","er-20251017-114956","4","1","12","32","","1700","RASHMIKABEN PATIL : MONTHLY CLEANING COST SEPT 2025","2025-10-17 11:49:56","2025-10-18 14:24:22");
INSERT INTO expenses VALUES("111","er-20251020-125743","4","1","12","32","","130","JAY JALDEVI KIARANA STORE: DETTOL HAND WASH AND DAMAR GODI","2025-10-20 12:57:43","2025-10-20 12:57:43");
INSERT INTO expenses VALUES("112","er-20251020-010000","4","1","12","32","","280","RAMAN BHAI : POOJA FLOWER","2025-10-20 13:00:00","2025-10-20 13:00:00");
INSERT INTO expenses VALUES("113","er-20251020-010200","4","1","12","32","","50","RAMESHBHAI : PLASTIC DISH AND CHAMCHI","2025-10-20 13:02:00","2025-10-20 13:02:00");
INSERT INTO expenses VALUES("114","er-20251020-010327","4","1","12","32","","700","JINESH :- CANVA PRO","2025-10-20 13:03:27","2025-10-27 11:30:39");
INSERT INTO expenses VALUES("115","er-20251027-113222","4","1","12","32","","300","BANARAS TEA :- NEW YEAR GIFT","2025-10-27 11:32:22","2025-10-31 19:10:29");
INSERT INTO expenses VALUES("116","er-20251030-045850","4","1","12","32","","100","DILKHUSH DABELI :- DABELI","2025-10-30 16:58:50","2025-10-30 16:58:50");
INSERT INTO expenses VALUES("117","er-20251030-050011","3","1","12","32","","90","BANARAS TEA :- CHA","2025-10-30 17:00:11","2025-10-30 17:00:11");
INSERT INTO expenses VALUES("118","er-20251030-050046","4","1","12","32","","60","RAMESHBHAI : PLASTIC DISH","2025-10-30 17:00:46","2025-10-30 17:00:46");
INSERT INTO expenses VALUES("119","er-20251031-070338","1","1","12","29","","2580","JAIPUR GOLDEN : JALANDHAR TO BARDOLI DELTA SOUVENIRS PVT LTD","2025-10-31 19:03:38","2025-10-31 19:03:38");
INSERT INTO expenses VALUES("120","er-20251031-070415","1","1","12","29","","2240","JAIPUR GOLDEN : JALANDHAR TO BARDOLI TROPHY GALLERY","2025-10-31 19:04:15","2025-10-31 19:04:15");
INSERT INTO expenses VALUES("121","er-20251031-070517","1","1","12","29","","280","JAIPUR GOLDEN :  BARDOLI TO SHOP","2025-10-31 19:05:17","2025-10-31 19:05:17");
INSERT INTO expenses VALUES("122","er-20251031-071100","4","1","11","29","","200","RASHMIKA BEN :- NEW YEAR GIFT","2025-10-31 19:11:00","2025-10-31 19:11:00");
INSERT INTO expenses VALUES("123","er-20251031-071314","4","1","11","29","","501","DEEP DHIMMAR :- NEW YEAR GIFT","2025-10-31 19:13:14","2025-12-04 17:47:22");
INSERT INTO expenses VALUES("124","er-20251101-043510","3","1","13","32","","700","BANARAS TEA : TEA EXP OCT 2025","2025-11-01 16:35:10","2025-11-10 17:54:17");
INSERT INTO expenses VALUES("125","er-20251103-011824","4","1","13","32","","220","RAMAN BHAI : POOJA FLOWER","2025-11-03 13:18:24","2025-11-03 13:18:24");
INSERT INTO expenses VALUES("126","er-20251110-013939","1","1","13","32","","2321","OM LOGISTICS : MORADABAD TO BARDOLI","2025-11-10 13:39:39","2025-11-29 18:35:51");
INSERT INTO expenses VALUES("127","er-20251110-055225","8","1","13","1","","8000","DEEP DHIMMAR : SALARY OCT 2025","2025-11-10 17:52:25","2025-11-10 17:52:25");
INSERT INTO expenses VALUES("128","er-20251113-053048","4","1","13","32","","1200","RASHMIKABEN PATIL : MONTHLY CLEANING COST OCTOBER 2025","2025-11-13 17:30:48","2025-11-13 17:30:48");
INSERT INTO expenses VALUES("129","er-20251113-053153","4","1","13","32","","620","BANNER PRINTING AND HITEX","2025-11-13 17:31:53","2025-11-17 14:57:19");
INSERT INTO expenses VALUES("130","er-20251118-063016","4","1","13","32","","75","RAMESHBHAI : PLASTIC DISH","2025-11-18 18:30:16","2025-11-18 18:30:16");
INSERT INTO expenses VALUES("131","er-20251129-063024","4","1","13","29","","270","NATIONAL XEROX : STICKER PRINTING","2025-11-29 18:30:24","2025-12-04 17:27:51");
INSERT INTO expenses VALUES("132","er-20251129-063154","4","1","13","29","","230","RAMESHBHAI : TAPE , PLASTIC BAG","2025-11-29 18:31:54","2025-12-04 17:26:53");
INSERT INTO expenses VALUES("133","er-20251129-063602","1","1","13","29","","3062","OM LOGISTICS : MORADABAD TO BARDOLI","2025-11-29 18:36:02","2025-11-29 18:36:02");
INSERT INTO expenses VALUES("134","er-20251129-064442","4","1","4","29","","8050","MADHI SURALI PREMIER LEAGUE : TITLE SPONSOR","2025-11-29 18:44:42","2025-11-29 18:44:42");
INSERT INTO expenses VALUES("135","er-20251129-065149","10","1","4","29","","5500","BARDOLI LIVE : REEL MARKETING EXP","2025-11-29 18:51:49","2025-11-29 18:51:49");
INSERT INTO expenses VALUES("136","er-20251202-112044","4","1","13","32","","230","RAMAN BHAI : POOJA FLOWER","2025-12-02 11:20:44","2025-12-02 11:20:44");
INSERT INTO expenses VALUES("137","er-20251203-044052","4","1","14","32","","1400","RASHMIKABEN PATIL : MONTHLY CLEANING COST DECEMBER 2025","2025-12-03 16:40:52","2025-12-03 16:40:52");
INSERT INTO expenses VALUES("138","er-20251203-044208","3","1","14","32","","880","BANARAS TEA :- CHA DECEMBER 2025","2025-12-03 16:42:08","2025-12-03 16:42:08");
INSERT INTO expenses VALUES("139","er-20251203-090118","3","1","14","32","","200","BANARAS TEA :- CHA","2025-12-03 21:01:18","2025-12-03 21:01:18");
INSERT INTO expenses VALUES("140","er-20251204-060933","5","1","4","29","","13275","MITAL POLYPLAST PVT : GOLDEN/SILVER AND TRANSPARENT SHEET 5 SET","2025-12-04 18:09:33","2025-12-04 18:09:33");
INSERT INTO expenses VALUES("141","er-20251204-061313","4","1","4","29","","882","DELTA SOUVENIRS PVT. LTD. : PACKAGE EXP.","2025-12-04 18:13:13","2025-12-04 18:13:13");
INSERT INTO expenses VALUES("142","er-20251204-061417","7","1","4","29","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT OCT - 2025","2025-12-04 18:14:17","2025-12-04 18:14:17");
INSERT INTO expenses VALUES("143","er-20251204-062336","4","1","4","29","","3500","KALMANDIR JEWELLERS SURAT :  SILVER COIN EXP.","2025-12-04 18:23:36","2025-12-04 18:23:36");
INSERT INTO expenses VALUES("144","er-20251204-062610","11","1","4","29","","2924","GOVT OF INDIA : GST PAYMENT FOR OCT-2025","2025-12-04 18:26:10","2025-12-04 18:27:19");
INSERT INTO expenses VALUES("145","er-20251204-063131","11","1","14","29","","2711","GOVT OF INDIA : GST PAYMENT FOR SEP - 2025","2025-12-04 18:31:31","2025-12-04 18:31:31");
INSERT INTO expenses VALUES("146","er-20251207-031953","4","1","4","30","","2276","NEW INDIA ASSURANCE : SHOP INSURANCE","2025-12-07 15:19:53","2025-12-07 15:24:11");
INSERT INTO expenses VALUES("147","er-20251208-035138","4","1","4","29","","1000","SHAH PRIYANK AND ASSOCIATES : UDHYAM ADHAR REGISTRATION","2025-12-08 15:51:38","2025-12-08 15:51:38");
INSERT INTO expenses VALUES("148","er-20251215-013619","7","1","4","29","","15000","PANKAJBHAI MOHANBHAI PATEL : SHOP RENT NOV - 2025","2025-12-15 13:36:19","2025-12-15 13:36:19");
INSERT INTO expenses VALUES("149","er-20251215-013855","8","1","4","29","","8875","DEEP DHIMMAR: SALARY NOV 2025","2025-12-15 13:38:55","2025-12-15 13:38:55");
INSERT INTO expenses VALUES("150","er-20251215-044356","1","1","14","29","","2840","JAIPUR GOLDEN TRANSPORTATION : JALANDHAR TO BARDOLI","2025-12-15 16:43:56","2025-12-15 16:43:56");
INSERT INTO expenses VALUES("151","er-20251215-044435","1","1","14","29","","280","JAIPUR GOLDEN TRANSPORTATION : BARDOLI TO SHOP (TROPHY GALLARY)","2025-12-15 16:44:35","2025-12-15 16:48:05");
INSERT INTO expenses VALUES("152","er-20251215-044641","1","1","14","29","","2210","JAIPUR GOLDEN : JALANDHAR TO BARDOLI ,DELTA SOUVENIRS PVT LTD","2025-12-15 16:46:41","2025-12-15 16:46:41");
INSERT INTO expenses VALUES("153","er-20251215-044734","1","1","14","29","","200","JAIPUR GOLDEN :  BARDOLI TO SHOP DELTA","2025-12-15 16:47:34","2025-12-15 16:47:47");
INSERT INTO expenses VALUES("154","er-20251217-074158","4","1","14","32","","380","COURIER CHARGE :- BARDOLI TO NAVSHARI","2025-12-17 19:41:58","2025-12-17 19:43:10");
INSERT INTO expenses VALUES("155","er-20251217-074658","4","1","14","32","","320","NESHNAL XEROX :- PRINT CHARGE","2025-12-17 19:46:58","2025-12-17 19:46:58");
INSERT INTO expenses VALUES("156","er-20251217-074947","3","1","14","32","","40","BANARAS TEA :- CHA","2025-12-17 19:49:47","2025-12-17 19:49:47");
INSERT INTO expenses VALUES("157","er-20251217-080026","4","1","14","32","","90","DILKHUSH DABELI :- DABELI","2025-12-17 20:00:26","2025-12-17 20:00:26");
INSERT INTO expenses VALUES("158","er-20251217-080718","4","1","14","32","","330","RAMESHBHAI :  PLASTIC BAG","2025-12-17 20:07:18","2025-12-17 20:07:18");
INSERT INTO expenses VALUES("159","er-20251217-080848","4","1","14","32","","70","JAY JALDEVI KIARANA STORE: FINYLE","2025-12-17 20:08:48","2025-12-17 20:08:48");
INSERT INTO expenses VALUES("160","er-20251218-112831","4","1","14","32","","75","RAMESHBHAI : PLASTIC DISH","2025-12-18 11:28:31","2025-12-18 11:28:31");
INSERT INTO expenses VALUES("161","er-20251223-070125","1","1","14","30","","50","KUNDAN COURIER: ACRYLIC MEDAL DELIVERY FROM MANDVI","2025-12-23 19:01:25","2025-12-23 19:01:25");
INSERT INTO expenses VALUES("162","er-20251223-070225","5","1","14","30","","320","NATIONAL ZEROX: MEDAL STICKER PRINTING","2025-12-23 19:02:25","2025-12-23 19:02:25");
INSERT INTO expenses VALUES("163","er-20251223-070257","3","1","14","30","","80","BANARASI TEA: DAILY TEA","2025-12-23 19:02:57","2025-12-23 19:02:57");
INSERT INTO expenses VALUES("164","er-20251231-034324","1","1","14","32","","3120","JAIPUR GOLDEN N:-TRANSPORTATION AND BHADU","2025-12-31 15:43:24","2025-12-31 15:43:24");
INSERT INTO expenses VALUES("165","er-20251231-034820","1","1","14","32","","2410","JAIPUR GOLDEN:- TRANSPORTATION DELTA","2025-12-31 15:48:20","2025-12-31 15:48:20");
INSERT INTO expenses VALUES("166","er-20251231-035018","3","1","14","32","","100","BANARAS TEA :- CHA","2025-12-31 15:50:18","2025-12-31 15:50:18");
INSERT INTO expenses VALUES("167","er-20251231-035246","3","1","14","32","","150","BANARAS TEA :- COFFEE","2025-12-31 15:52:46","2025-12-31 15:52:46");
INSERT INTO expenses VALUES("168","er-20251231-035426","4","1","14","32","","360","MS :- MEDAL RIBIN","2025-12-31 15:54:26","2025-12-31 15:54:26");
INSERT INTO expenses VALUES("169","er-20251231-035538","4","1","14","32","","400","RAMESHBHAI : TAPE , PLASTIC BAG","2025-12-31 15:55:38","2025-12-31 15:55:38");
INSERT INTO expenses VALUES("170","er-20251231-035847","1","1","4","32","","1982.4","SAFE EXP. :- TRANSPORTATION GUPTA","2025-12-31 15:58:47","2025-12-31 15:58:47");
INSERT INTO expenses VALUES("171","er-20251231-040014","1","1","4","32","","1405","SAFE EXP :- TRANSPORTATION AMBAR","2025-12-31 16:00:14","2025-12-31 16:00:14");
INSERT INTO expenses VALUES("172","er-20260101-081308","4","1","14","30","","800","JAY JALARAM SNACKS: LUNCH RAJKUMAR","2026-01-01 20:13:08","2026-01-01 20:13:30");
INSERT INTO expenses VALUES("173","er-20260101-081518","4","1","14","30","","4792","DGVCL: A-127 ELECTRICITY BILL","2026-01-01 20:15:18","2026-01-01 20:15:18");
INSERT INTO expenses VALUES("174","er-20260102-071629","4","1","15","32","","35","RAMESHBHAI : PLASTIC DISH 2/01/26","2026-01-02 19:16:29","2026-01-02 19:16:29");
INSERT INTO expenses VALUES("175","er-20260102-073620","4","1","15","32","","200","RAM KABIR :- BILL BOOK 2/06/2026","2026-01-02 19:36:20","2026-01-02 19:36:20");
INSERT INTO expenses VALUES("176","er-20260105-014722","4","1","15","32","","201","SHREE DANKESHVAR MAHADEV MANDIR DAN 5/01/2026","2026-01-05 13:47:22","2026-01-05 13:47:22");
INSERT INTO expenses VALUES("177","er-20260105-070146","1","1","15","32","","520","JAIPUR GOLDEN:- TRANSPORTATION GLS  5/01/2026","2026-01-05 19:01:46","2026-01-05 19:02:13");
INSERT INTO expenses VALUES("178","er-20260106-041011","3","1","15","32","","1120","BANARASI TEA: TEA DECEMBER 5/1/26","2026-01-06 16:10:11","2026-01-06 16:10:11");
INSERT INTO expenses VALUES("179","er-20260106-041250","4","1","15","32","","60","PUSHPDIP :- MARCAL 6/01/2026","2026-01-06 16:12:50","2026-01-06 16:12:50");
INSERT INTO expenses VALUES("180","er-20260111-045437","4","1","15","30","","1350.01","DGVCL: A-126 ELECTRICITY BILL","2026-01-11 16:54:37","2026-01-11 16:54:37");
INSERT INTO expenses VALUES("181","er-20260111-045452","4","1","15","30","","1109.98","DGVCL: A-128 ELECTRICITY BILL","2026-01-11 16:54:52","2026-01-11 16:54:52");
INSERT INTO expenses VALUES("182","er-20260111-045529","9","1","15","30","","878.25","JIO:RECHARGE SHOP MOBILE","2026-01-11 16:55:29","2026-01-11 16:55:43");
INSERT INTO expenses VALUES("183","er-20260111-045613","4","1","15","30","","240","AMAR SENETARY : METAL CLEANER","2026-01-11 16:56:13","2026-01-11 16:56:13");
INSERT INTO expenses VALUES("184","er-20260111-045904","1","1","4","30","","3100","SAFEXPRESS: TRANSPORATION AMBER 2/1/26","2026-01-11 16:59:04","2026-01-11 16:59:04");
INSERT INTO expenses VALUES("185","er-20260111-050033","1","1","4","30","","2917","OM LOGISTIC: TANSPORATION HUPTA 3/1/26","2026-01-11 17:00:33","2026-01-11 17:00:33");
INSERT INTO expenses VALUES("186","er-20260111-050129","1","1","4","30","","2761.2","SAFEXPRESS: TRASPORATION AQDAM 2/1/26","2026-01-11 17:01:29","2026-01-11 17:01:29");



CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `general_settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `site_title` varchar(191) NOT NULL,
  `site_logo` varchar(191) DEFAULT NULL,
  `is_rtl` tinyint(1) DEFAULT NULL,
  `currency` varchar(191) NOT NULL,
  `staff_access` varchar(191) NOT NULL,
  `date_format` varchar(191) NOT NULL,
  `developed_by` varchar(191) DEFAULT NULL,
  `invoice_format` varchar(191) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  `theme` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_position` varchar(191) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO general_settings VALUES("1","BHARATH SPORTS CO.","20250324044655.jpg","0","1","all","d/m/Y","JK INDIA ENTERPRISE","gst","1","default.css","2018-07-06 06:13:11","2025-10-20 16:29:06","prefix");



CREATE TABLE `gift_card_recharges` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `gift_card_id` int(11) NOT NULL,
  `amount` double NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `gift_cards` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `card_no` varchar(191) NOT NULL,
  `amount` double NOT NULL,
  `expense` double NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `expired_date` date DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `holidays` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `note` text DEFAULT NULL,
  `is_approved` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `hrm_settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `checkin` varchar(191) NOT NULL,
  `checkout` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO hrm_settings VALUES("1","10:00am","10:00pm","2019-01-02 02:20:08","2025-04-05 17:54:45");



CREATE TABLE `languages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO languages VALUES("1","en","2018-07-07 22:59:17","2019-12-24 17:34:20");



CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=145 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO migrations VALUES("1","2014_10_12_000000_create_users_table","1");
INSERT INTO migrations VALUES("2","2014_10_12_100000_create_password_resets_table","1");
INSERT INTO migrations VALUES("3","2018_02_17_060412_create_categories_table","1");
INSERT INTO migrations VALUES("4","2018_02_20_035727_create_brands_table","1");
INSERT INTO migrations VALUES("5","2018_02_25_100635_create_suppliers_table","1");
INSERT INTO migrations VALUES("6","2018_02_27_101619_create_warehouse_table","1");
INSERT INTO migrations VALUES("7","2018_03_03_040448_create_units_table","1");
INSERT INTO migrations VALUES("8","2018_03_04_041317_create_taxes_table","1");
INSERT INTO migrations VALUES("9","2018_03_10_061915_create_customer_groups_table","1");
INSERT INTO migrations VALUES("10","2018_03_10_090534_create_customers_table","1");
INSERT INTO migrations VALUES("11","2018_03_11_095547_create_billers_table","1");
INSERT INTO migrations VALUES("12","2018_04_05_054401_create_products_table","1");
INSERT INTO migrations VALUES("13","2018_04_06_133606_create_purchases_table","1");
INSERT INTO migrations VALUES("14","2018_04_06_154600_create_product_purchases_table","1");
INSERT INTO migrations VALUES("15","2018_04_06_154915_create_product_warhouse_table","1");
INSERT INTO migrations VALUES("16","2018_04_10_085927_create_sales_table","1");
INSERT INTO migrations VALUES("17","2018_04_10_090133_create_product_sales_table","1");
INSERT INTO migrations VALUES("18","2018_04_10_090254_create_payments_table","1");
INSERT INTO migrations VALUES("19","2018_04_10_090341_create_payment_with_cheque_table","1");
INSERT INTO migrations VALUES("20","2018_04_10_090509_create_payment_with_credit_card_table","1");
INSERT INTO migrations VALUES("21","2018_04_13_121436_create_quotation_table","1");
INSERT INTO migrations VALUES("22","2018_04_13_122324_create_product_quotation_table","1");
INSERT INTO migrations VALUES("23","2018_04_14_121802_create_transfers_table","1");
INSERT INTO migrations VALUES("24","2018_04_14_121913_create_product_transfer_table","1");
INSERT INTO migrations VALUES("25","2018_05_13_082847_add_payment_id_and_change_sale_id_to_payments_table","2");
INSERT INTO migrations VALUES("26","2018_05_13_090906_change_customer_id_to_payment_with_credit_card_table","3");
INSERT INTO migrations VALUES("27","2018_05_20_054532_create_adjustments_table","4");
INSERT INTO migrations VALUES("28","2018_05_20_054859_create_product_adjustments_table","4");
INSERT INTO migrations VALUES("29","2018_05_21_163419_create_returns_table","5");
INSERT INTO migrations VALUES("30","2018_05_21_163443_create_product_returns_table","5");
INSERT INTO migrations VALUES("31","2018_06_02_050905_create_roles_table","6");
INSERT INTO migrations VALUES("32","2018_06_02_073430_add_columns_to_users_table","7");
INSERT INTO migrations VALUES("33","2018_06_03_053738_create_permission_tables","8");
INSERT INTO migrations VALUES("36","2018_06_21_063736_create_pos_setting_table","9");
INSERT INTO migrations VALUES("37","2018_06_21_094155_add_user_id_to_sales_table","10");
INSERT INTO migrations VALUES("38","2018_06_21_101529_add_user_id_to_purchases_table","11");
INSERT INTO migrations VALUES("39","2018_06_21_103512_add_user_id_to_transfers_table","12");
INSERT INTO migrations VALUES("40","2018_06_23_061058_add_user_id_to_quotations_table","13");
INSERT INTO migrations VALUES("41","2018_06_23_082427_add_is_deleted_to_users_table","14");
INSERT INTO migrations VALUES("42","2018_06_25_043308_change_email_to_users_table","15");
INSERT INTO migrations VALUES("43","2018_07_06_115449_create_general_settings_table","16");
INSERT INTO migrations VALUES("44","2018_07_08_043944_create_languages_table","17");
INSERT INTO migrations VALUES("45","2018_07_11_102144_add_user_id_to_returns_table","18");
INSERT INTO migrations VALUES("46","2018_07_11_102334_add_user_id_to_payments_table","18");
INSERT INTO migrations VALUES("47","2018_07_22_130541_add_digital_to_products_table","19");
INSERT INTO migrations VALUES("49","2018_07_24_154250_create_deliveries_table","20");
INSERT INTO migrations VALUES("50","2018_08_16_053336_create_expense_categories_table","21");
INSERT INTO migrations VALUES("51","2018_08_17_115415_create_expenses_table","22");
INSERT INTO migrations VALUES("55","2018_08_18_050418_create_gift_cards_table","23");
INSERT INTO migrations VALUES("56","2018_08_19_063119_create_payment_with_gift_card_table","24");
INSERT INTO migrations VALUES("57","2018_08_25_042333_create_gift_card_recharges_table","25");
INSERT INTO migrations VALUES("58","2018_08_25_101354_add_deposit_expense_to_customers_table","26");
INSERT INTO migrations VALUES("59","2018_08_26_043801_create_deposits_table","27");
INSERT INTO migrations VALUES("60","2018_09_02_044042_add_keybord_active_to_pos_setting_table","28");
INSERT INTO migrations VALUES("61","2018_09_09_092713_create_payment_with_paypal_table","29");
INSERT INTO migrations VALUES("62","2018_09_10_051254_add_currency_to_general_settings_table","30");
INSERT INTO migrations VALUES("63","2018_10_22_084118_add_biller_and_store_id_to_users_table","31");
INSERT INTO migrations VALUES("65","2018_10_26_034927_create_coupons_table","32");
INSERT INTO migrations VALUES("66","2018_10_27_090857_add_coupon_to_sales_table","33");
INSERT INTO migrations VALUES("67","2018_11_07_070155_add_currency_position_to_general_settings_table","34");
INSERT INTO migrations VALUES("68","2018_11_19_094650_add_combo_to_products_table","35");
INSERT INTO migrations VALUES("69","2018_12_09_043712_create_accounts_table","36");
INSERT INTO migrations VALUES("70","2018_12_17_112253_add_is_default_to_accounts_table","37");
INSERT INTO migrations VALUES("71","2018_12_19_103941_add_account_id_to_payments_table","38");
INSERT INTO migrations VALUES("72","2018_12_20_065900_add_account_id_to_expenses_table","39");
INSERT INTO migrations VALUES("73","2018_12_20_082753_add_account_id_to_returns_table","40");
INSERT INTO migrations VALUES("74","2018_12_26_064330_create_return_purchases_table","41");
INSERT INTO migrations VALUES("75","2018_12_26_144210_create_purchase_product_return_table","42");
INSERT INTO migrations VALUES("76","2018_12_26_144708_create_purchase_product_return_table","43");
INSERT INTO migrations VALUES("77","2018_12_27_110018_create_departments_table","44");
INSERT INTO migrations VALUES("78","2018_12_30_054844_create_employees_table","45");
INSERT INTO migrations VALUES("79","2018_12_31_125210_create_payrolls_table","46");
INSERT INTO migrations VALUES("80","2018_12_31_150446_add_department_id_to_employees_table","47");
INSERT INTO migrations VALUES("81","2019_01_01_062708_add_user_id_to_expenses_table","48");
INSERT INTO migrations VALUES("82","2019_01_02_075644_create_hrm_settings_table","49");
INSERT INTO migrations VALUES("83","2019_01_02_090334_create_attendances_table","50");
INSERT INTO migrations VALUES("84","2019_01_27_160956_add_three_columns_to_general_settings_table","51");
INSERT INTO migrations VALUES("85","2019_02_15_183303_create_stock_counts_table","52");
INSERT INTO migrations VALUES("86","2019_02_17_101604_add_is_adjusted_to_stock_counts_table","53");
INSERT INTO migrations VALUES("87","2019_04_13_101707_add_tax_no_to_customers_table","54");
INSERT INTO migrations VALUES("89","2019_10_14_111455_create_holidays_table","55");
INSERT INTO migrations VALUES("90","2019_11_13_145619_add_is_variant_to_products_table","56");
INSERT INTO migrations VALUES("91","2019_11_13_150206_create_product_variants_table","57");
INSERT INTO migrations VALUES("92","2019_11_13_153828_create_variants_table","57");
INSERT INTO migrations VALUES("93","2019_11_25_134041_add_qty_to_product_variants_table","58");
INSERT INTO migrations VALUES("94","2019_11_25_134922_add_variant_id_to_product_purchases_table","58");
INSERT INTO migrations VALUES("95","2019_11_25_145341_add_variant_id_to_product_warehouse_table","58");
INSERT INTO migrations VALUES("96","2019_11_29_182201_add_variant_id_to_product_sales_table","59");
INSERT INTO migrations VALUES("97","2019_12_04_121311_add_variant_id_to_product_quotation_table","60");
INSERT INTO migrations VALUES("98","2019_12_05_123802_add_variant_id_to_product_transfer_table","61");
INSERT INTO migrations VALUES("100","2019_12_08_114954_add_variant_id_to_product_returns_table","62");
INSERT INTO migrations VALUES("101","2019_12_08_203146_add_variant_id_to_purchase_product_return_table","63");
INSERT INTO migrations VALUES("102","2020_02_28_103340_create_money_transfers_table","64");
INSERT INTO migrations VALUES("103","2020_07_01_193151_add_image_to_categories_table","65");
INSERT INTO migrations VALUES("105","2020_09_26_130426_add_user_id_to_deliveries_table","66");
INSERT INTO migrations VALUES("107","2020_10_11_125457_create_cash_registers_table","67");
INSERT INTO migrations VALUES("108","2020_10_13_155019_add_cash_register_id_to_sales_table","68");
INSERT INTO migrations VALUES("109","2020_10_13_172624_add_cash_register_id_to_returns_table","69");
INSERT INTO migrations VALUES("110","2020_10_17_212338_add_cash_register_id_to_payments_table","70");
INSERT INTO migrations VALUES("111","2020_10_18_124200_add_cash_register_id_to_expenses_table","71");
INSERT INTO migrations VALUES("112","2020_10_21_121632_add_developed_by_to_general_settings_table","72");
INSERT INTO migrations VALUES("113","2019_08_19_000000_create_failed_jobs_table","73");
INSERT INTO migrations VALUES("114","2020_10_30_135557_create_notifications_table","73");
INSERT INTO migrations VALUES("115","2020_11_01_044954_create_currencies_table","74");
INSERT INTO migrations VALUES("116","2020_11_01_140736_add_price_to_product_warehouse_table","75");
INSERT INTO migrations VALUES("117","2020_11_02_050633_add_is_diff_price_to_products_table","76");
INSERT INTO migrations VALUES("118","2020_11_09_055222_add_user_id_to_customers_table","77");
INSERT INTO migrations VALUES("119","2020_11_17_054806_add_invoice_format_to_general_settings_table","78");
INSERT INTO migrations VALUES("120","2021_02_10_074859_add_variant_id_to_product_adjustments_table","79");
INSERT INTO migrations VALUES("121","2021_03_07_093606_create_product_batches_table","80");
INSERT INTO migrations VALUES("122","2021_03_07_093759_add_product_batch_id_to_product_warehouse_table","80");
INSERT INTO migrations VALUES("123","2021_03_07_093900_add_product_batch_id_to_product_purchases_table","80");
INSERT INTO migrations VALUES("124","2021_03_11_132603_add_product_batch_id_to_product_sales_table","81");
INSERT INTO migrations VALUES("127","2021_03_25_125421_add_is_batch_to_products_table","82");
INSERT INTO migrations VALUES("128","2021_05_19_120127_add_product_batch_id_to_product_returns_table","82");
INSERT INTO migrations VALUES("130","2021_05_22_105611_add_product_batch_id_to_purchase_product_return_table","83");
INSERT INTO migrations VALUES("131","2021_05_23_124848_add_product_batch_id_to_product_transfer_table","84");
INSERT INTO migrations VALUES("132","2021_05_26_153106_add_product_batch_id_to_product_quotation_table","85");
INSERT INTO migrations VALUES("133","2021_06_08_213007_create_reward_point_settings_table","86");
INSERT INTO migrations VALUES("134","2021_06_16_104155_add_points_to_customers_table","87");
INSERT INTO migrations VALUES("135","2021_06_17_101057_add_used_points_to_payments_table","88");
INSERT INTO migrations VALUES("136","2021_07_06_132716_add_variant_list_to_products_table","89");
INSERT INTO migrations VALUES("137","2021_09_27_161141_add_is_imei_to_products_table","90");
INSERT INTO migrations VALUES("138","2021_09_28_170052_add_imei_number_to_product_warehouse_table","91");
INSERT INTO migrations VALUES("139","2021_09_28_170126_add_imei_number_to_product_purchases_table","91");
INSERT INTO migrations VALUES("140","2021_10_03_170652_add_imei_number_to_product_sales_table","92");
INSERT INTO migrations VALUES("141","2021_10_10_145214_add_imei_number_to_product_returns_table","93");
INSERT INTO migrations VALUES("142","2021_10_11_104504_add_imei_number_to_product_transfer_table","94");
INSERT INTO migrations VALUES("143","2021_10_12_160107_add_imei_number_to_purchase_product_return_table","95");
INSERT INTO migrations VALUES("144","2021_10_12_205146_add_is_rtl_to_general_settings_table","96");



CREATE TABLE `money_transfers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `from_account_id` int(11) NOT NULL,
  `to_account_id` int(11) NOT NULL,
  `amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO money_transfers VALUES("8","mtr-20250526-061717","8","4","15000","2025-05-26 18:17:17","2025-05-26 18:17:17");
INSERT INTO money_transfers VALUES("9","mtr-20250529-064815","8","4","9500","2025-05-29 18:48:15","2025-05-29 18:48:15");
INSERT INTO money_transfers VALUES("10","mtr-20250529-065722","8","4","5000","2025-05-29 18:57:22","2025-05-29 18:57:22");
INSERT INTO money_transfers VALUES("11","mtr-20250529-071337","8","4","5000","2025-05-29 19:13:37","2025-05-29 19:13:37");
INSERT INTO money_transfers VALUES("12","mtr-20250614-072456","9","4","20000","2025-06-14 19:24:56","2025-06-14 19:24:56");
INSERT INTO money_transfers VALUES("13","mtr-20250630-032615","9","4","5000","2025-06-30 15:26:15","2025-06-30 15:26:15");
INSERT INTO money_transfers VALUES("14","mtr-20250630-072752","9","4","5000","2025-06-30 19:27:52","2025-06-30 19:27:52");
INSERT INTO money_transfers VALUES("15","mtr-20250715-044740","10","4","7000","2025-07-15 16:47:40","2025-07-15 16:47:40");
INSERT INTO money_transfers VALUES("16","mtr-20250717-044040","10","4","300","2025-07-17 16:40:40","2025-07-17 16:40:40");
INSERT INTO money_transfers VALUES("17","mtr-20250731-080316","10","4","10000","2025-07-31 20:03:16","2025-07-31 20:03:16");
INSERT INTO money_transfers VALUES("18","mtr-20250913-064756","10","4","7500","2025-09-13 18:47:56","2025-09-13 18:47:56");
INSERT INTO money_transfers VALUES("19","mtr-20251018-021032","12","4","10000","2025-10-18 14:10:32","2025-10-18 14:10:32");
INSERT INTO money_transfers VALUES("21","mtr-20251129-064651","13","4","17500","2025-11-29 18:46:51","2025-11-29 18:46:51");
INSERT INTO money_transfers VALUES("22","mtr-20251207-125227","13","4","10000","2025-12-07 12:52:27","2025-12-07 12:52:27");
INSERT INTO money_transfers VALUES("23","mtr-20251207-125241","14","4","15000","2025-12-07 12:52:41","2025-12-07 12:52:41");
INSERT INTO money_transfers VALUES("24","mtr-20251207-125435","13","14","1137","2025-12-07 12:54:35","2025-12-07 12:54:35");
INSERT INTO money_transfers VALUES("25","mtr-20251207-032220","14","4","1500","2025-12-07 15:22:20","2025-12-07 15:22:20");
INSERT INTO money_transfers VALUES("26","mtr-20251207-032728","14","4","15000","2025-12-07 15:27:28","2025-12-07 15:27:28");
INSERT INTO money_transfers VALUES("27","mtr-20260101-071937","14","4","29000","2026-01-01 19:19:37","2026-01-01 19:19:37");
INSERT INTO money_transfers VALUES("28","mtr-20260101-072122","14","4","15000","2026-01-01 19:21:22","2026-01-01 19:21:22");
INSERT INTO money_transfers VALUES("29","mtr-20260101-072140","14","4","15000","2026-01-01 19:21:40","2026-01-01 19:21:40");
INSERT INTO money_transfers VALUES("30","mtr-20260101-082450","14","15","9876","2026-01-01 20:24:50","2026-01-01 20:24:50");
INSERT INTO money_transfers VALUES("31","mtr-20260109-030649","15","4","22000","2026-01-09 15:06:49","2026-01-09 15:06:49");
INSERT INTO money_transfers VALUES("32","mtr-20260111-043930","15","4","33000","2026-01-11 16:39:30","2026-01-11 16:39:30");



CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(191) NOT NULL,
  `notifiable_type` varchar(191) NOT NULL,
  `notifiable_id` bigint(20) unsigned NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `payment_with_bank` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(11) NOT NULL,
  `bank_ref_no` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO payment_with_bank VALUES("1","141","IMPS512312334413","2025-05-26 17:36:39","2025-05-26 17:36:39");
INSERT INTO payment_with_bank VALUES("2","142","100558582761","2025-05-26 17:39:16","2025-05-26 17:39:16");
INSERT INTO payment_with_bank VALUES("3","167","IMPS514416372678","2025-05-31 20:51:36","2025-05-31 20:51:36");
INSERT INTO payment_with_bank VALUES("4","222","IMPS516512353475","2025-06-30 17:59:07","2025-06-30 17:59:07");
INSERT INTO payment_with_bank VALUES("5","260","IMPS519317303653","2025-07-22 19:20:18","2025-07-22 19:20:18");
INSERT INTO payment_with_bank VALUES("6","288","101080058480","2025-09-08 16:59:49","2025-09-08 16:59:49");
INSERT INTO payment_with_bank VALUES("7","307","101526076557","2025-10-10 15:31:31","2025-10-10 15:31:31");
INSERT INTO payment_with_bank VALUES("8","308","HDFCN52025092996566724","2025-10-10 15:50:56","2025-10-10 15:50:56");
INSERT INTO payment_with_bank VALUES("9","423","IMPS534013339840","2025-12-15 15:21:14","2025-12-15 15:21:14");
INSERT INTO payment_with_bank VALUES("10","470","MB24194711361T46248260","2025-12-25 17:17:03","2025-12-25 17:17:03");
INSERT INTO payment_with_bank VALUES("11","471","102277018934","2025-12-25 17:20:14","2025-12-25 17:20:14");



CREATE TABLE `payment_with_cheque` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(11) NOT NULL,
  `cheque_no` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `payment_with_credit_card` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_stripe_id` varchar(191) DEFAULT NULL,
  `charge_id` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `payment_with_gift_card` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(11) NOT NULL,
  `gift_card_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `payment_with_paypal` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(11) NOT NULL,
  `transaction_id` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `payments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_reference` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `purchase_id` int(11) DEFAULT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `cash_register_id` int(11) DEFAULT NULL,
  `account_id` int(11) NOT NULL,
  `amount` double NOT NULL,
  `used_points` double DEFAULT NULL,
  `change` double NOT NULL,
  `paying_method` varchar(191) NOT NULL,
  `payment_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=530 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO payments VALUES("9","spr-20250405-072209","1","","9","","1","4111.66","","0","Cash","SPONSORSHIP","2025-04-05 19:22:09","2025-05-02 17:09:38");
INSERT INTO payments VALUES("10","spr-20250405-073443","1","","11","","1","1500","","0","Cash","","2025-04-05 19:34:43","2025-04-05 19:34:43");
INSERT INTO payments VALUES("12","spr-20250407-031517","1","","20","","1","2000","","0","Cash","","2025-04-07 15:15:17","2025-04-07 15:15:17");
INSERT INTO payments VALUES("13","spr-20250407-032141","1","","21","","1","4900","","0","Cash","","2025-04-07 15:21:41","2025-04-07 15:21:41");
INSERT INTO payments VALUES("14","spr-20250407-032858","1","","22","","1","1700","","0","Cash","","2025-04-07 15:28:58","2025-04-07 15:28:58");
INSERT INTO payments VALUES("15","spr-20250407-034218","1","","23","","1","600","","0","Cash","","2025-04-07 15:42:18","2025-04-07 15:42:18");
INSERT INTO payments VALUES("16","spr-20250407-041709","1","","24","","1","650","","0","Cash","","2025-04-07 16:17:09","2025-04-07 16:17:09");
INSERT INTO payments VALUES("17","spr-20250407-042405","1","","25","","1","1360","","0","Cash","","2025-04-07 16:24:05","2025-04-07 16:24:05");
INSERT INTO payments VALUES("18","spr-20250407-042555","1","","26","","1","200","","0","Cash","","2025-04-07 16:25:55","2025-04-07 16:25:55");
INSERT INTO payments VALUES("19","spr-20250407-043946","1","","27","","1","5500","","0","Cash","","2025-04-07 16:39:46","2025-04-07 16:39:46");
INSERT INTO payments VALUES("20","spr-20250407-044654","1","","28","","1","3890","","0","Cash","","2025-04-07 16:46:54","2025-04-07 16:46:54");
INSERT INTO payments VALUES("21","spr-20250407-050454","1","","29","","4","1700","","0","Cash","","2025-04-07 17:04:54","2025-09-12 17:43:45");
INSERT INTO payments VALUES("22","spr-20250407-055946","1","","30","","1","350","","0","Cash","","2025-04-07 17:59:46","2025-04-07 17:59:46");
INSERT INTO payments VALUES("24","spr-20250407-062544","1","","33","","1","2050","","0","Cash","","2025-04-07 18:25:44","2025-04-07 18:25:44");
INSERT INTO payments VALUES("25","spr-20250407-063225","1","","35","","1","4100","","0","Cash","","2025-04-07 18:32:25","2025-04-07 18:32:25");
INSERT INTO payments VALUES("26","spr-20250407-070203","1","","36","","1","1815","","0","Cash","","2025-04-07 19:02:03","2025-04-07 19:02:03");
INSERT INTO payments VALUES("27","spr-20250407-071254","1","","37","","1","5100","","0","Cash","","2025-04-07 19:12:54","2025-04-07 19:12:54");
INSERT INTO payments VALUES("28","spr-20250408-123234","1","","38","","1","1200","","0","Cash","","2025-04-08 12:32:34","2025-04-08 12:32:34");
INSERT INTO payments VALUES("29","spr-20250408-124041","1","","39","","1","4850","","0","Cash","","2025-04-08 12:40:41","2025-04-08 12:40:41");
INSERT INTO payments VALUES("30","spr-20250408-060812","1","","41","","1","9500","","0","Cash","","2025-04-08 18:08:12","2025-04-08 18:08:12");
INSERT INTO payments VALUES("31","spr-20250408-061349","1","","42","","1","4030","","0","Cash","","2025-04-08 18:13:49","2025-05-02 17:29:55");
INSERT INTO payments VALUES("32","spr-20250408-070732","1","","43","","1","750","","0","Cash","","2025-04-08 19:07:32","2025-04-08 19:07:32");
INSERT INTO payments VALUES("33","spr-20250409-020355","1","","44","","1","500","","0","Cash","","2025-04-09 14:03:55","2025-04-09 14:03:55");
INSERT INTO payments VALUES("34","spr-20250409-020556","1","","45","","1","1500","","0","Cash","","2025-04-09 14:05:56","2025-04-09 14:05:56");
INSERT INTO payments VALUES("35","spr-20250410-123956","1","","46","","1","3100","","0","Cash","","2025-04-10 12:39:56","2025-04-10 12:39:56");
INSERT INTO payments VALUES("37","spr-20250410-042802","1","","47","","1","2000","","0","Cash","","2025-04-10 16:28:02","2025-04-10 16:28:02");
INSERT INTO payments VALUES("39","spr-20250411-064334","1","","49","","1","3770","","0","Cash","","2025-04-11 18:43:34","2025-04-11 18:43:34");
INSERT INTO payments VALUES("40","spr-20250416-125410","1","","55","","1","4000","","0","Cash","","2025-04-16 12:54:10","2025-04-16 12:54:10");
INSERT INTO payments VALUES("41","spr-20250417-073959","1","","59","","1","1140","","0","Cash","IN SHOP","2025-04-17 19:39:59","2025-04-17 19:39:59");
INSERT INTO payments VALUES("43","spr-20250418-062514","1","","63","","1","2740","","0","Cash","SHOP","2025-04-18 18:25:14","2025-04-18 18:25:14");
INSERT INTO payments VALUES("44","spr-20250418-062840","1","","64","","1","2450","","0","Cash","JK INDIA","2025-04-18 18:28:40","2025-04-18 18:28:40");
INSERT INTO payments VALUES("45","spr-20250418-063158","1","","66","","1","1800","","0","Cash","","2025-04-18 18:31:58","2025-04-18 18:31:58");
INSERT INTO payments VALUES("46","spr-20250418-063347","1","","67","","1","800","","0","Cash","JK INDIA","2025-04-18 18:33:47","2025-04-18 18:33:47");
INSERT INTO payments VALUES("47","spr-20250418-063631","1","","68","","1","60","","0","Cash","SHOP","2025-04-18 18:36:31","2025-04-18 18:36:31");
INSERT INTO payments VALUES("48","spr-20250418-063933","1","","69","","1","350","","0","Cash","SHOP","2025-04-18 18:39:33","2025-04-18 18:39:33");
INSERT INTO payments VALUES("49","spr-20250418-064052","1","","70","","1","60","","0","Cash","SHOP","2025-04-18 18:40:52","2025-04-18 18:40:52");
INSERT INTO payments VALUES("50","spr-20250418-064149","1","","71","","1","100","","0","Cash","SHOP","2025-04-18 18:41:49","2025-04-18 18:41:49");
INSERT INTO payments VALUES("51","spr-20250418-064348","1","","72","","1","900","","0","Cash","JK INDIA","2025-04-18 18:43:48","2025-04-18 18:43:48");
INSERT INTO payments VALUES("52","spr-20250418-064623","1","","73","","1","200","","0","Cash","SHOP","2025-04-18 18:46:23","2025-04-18 18:46:23");
INSERT INTO payments VALUES("53","spr-20250418-065000","1","","74","","1","100","","0","Cash","SHOP 8/4/25","2025-04-18 18:50:00","2025-04-18 18:50:00");
INSERT INTO payments VALUES("54","spr-20250418-065032","1","","75","","1","60","","0","Cash","SHOP 9/4/25","2025-04-18 18:50:32","2025-04-18 18:50:32");
INSERT INTO payments VALUES("55","spr-20250418-065202","1","","76","","1","200","","0","Cash","SHOP 7/4/25","2025-04-18 18:52:02","2025-04-18 18:52:02");
INSERT INTO payments VALUES("56","spr-20250419-021046","32","","77","","1","2650","","0","Cash","kishan 4/4/25","2025-04-19 14:10:46","2025-04-19 14:10:46");
INSERT INTO payments VALUES("57","spr-20250424-114602","1","","79","","1","28090","","0","Cash","JK INDIA","2025-04-24 11:46:02","2025-04-24 11:46:02");
INSERT INTO payments VALUES("58","spr-20250424-114631","1","","80","","1","28090","","0","Cash","","2025-04-24 11:46:31","2025-04-24 11:46:31");
INSERT INTO payments VALUES("59","spr-20250424-115209","30","","81","","1","250","","0","Cash","SHOP","2025-04-24 11:52:09","2025-04-24 11:52:09");
INSERT INTO payments VALUES("60","spr-20250424-115727","30","","82","","1","3100","","0","Cash","SHOP CASH","2025-04-24 11:57:27","2025-04-24 11:57:27");
INSERT INTO payments VALUES("61","spr-20250424-115950","30","","83","","1","3000","","0","Deposit","JK INDIA","2025-04-24 11:59:50","2025-04-24 11:59:50");
INSERT INTO payments VALUES("62","spr-20250424-120134","30","","84","","1","1600","","0","Cash","JK INDIA UPI","2025-04-24 12:01:34","2025-04-24 12:01:34");
INSERT INTO payments VALUES("63","spr-20250424-120249","30","","85","","1","50","","0","Cash","SHOP","2025-04-24 12:02:49","2025-04-24 12:02:49");
INSERT INTO payments VALUES("64","spr-20250425-120755","30","","86","","1","400","","0","Cash","JK INDIA UPI","2025-04-25 12:07:55","2025-04-25 12:07:55");
INSERT INTO payments VALUES("65","spr-20250425-124617","30","","87","","1","2400","","0","Cash","JK INDIA UPI","2025-04-25 12:46:17","2025-04-25 12:46:17");
INSERT INTO payments VALUES("66","spr-20250425-033206","1","","88","","1","9500","","0","Deposit","","2025-04-25 15:32:06","2025-04-25 15:32:06");
INSERT INTO payments VALUES("67","spr-20250425-061327","32","","90","","1","6151.32","","0","Cash","","2025-04-25 18:13:27","2025-04-25 18:13:27");
INSERT INTO payments VALUES("68","spr-20250425-072731","32","","91","","1","1800","","0","Cash","","2025-04-25 19:27:31","2025-04-25 19:27:31");
INSERT INTO payments VALUES("69","spr-20250425-074507","32","","92","","1","920","","0","Deposit","","2025-04-25 19:45:07","2025-04-25 19:45:07");
INSERT INTO payments VALUES("71","spr-20250426-060800","32","","99","","6","1400","","0","Deposit","","2025-04-26 18:08:00","2025-04-26 18:08:00");
INSERT INTO payments VALUES("72","spr-20250426-061207","30","","100","","6","2700","","0","Deposit","","2025-04-26 18:12:07","2025-04-26 18:12:07");
INSERT INTO payments VALUES("73","spr-20250426-080818","32","","101","","6","2400","","0","Deposit","","2025-04-26 20:08:18","2025-04-26 20:08:18");
INSERT INTO payments VALUES("74","spr-20250428-113816","30","","102","","6","1500","","0","Deposit","","2025-04-28 11:38:16","2025-04-28 11:38:16");
INSERT INTO payments VALUES("75","spr-20250428-114014","30","","103","","6","300","","0","Cash","","2025-04-28 11:40:14","2025-04-28 11:40:14");
INSERT INTO payments VALUES("76","spr-20250428-054258","1","","104","","6","6810","","0","Deposit","","2025-04-28 17:42:58","2025-04-28 17:42:58");
INSERT INTO payments VALUES("77","spr-20250428-054436","1","","105","","4","2000","","2000","Deposit","2000 DUE FROM DHAVAL","2025-04-28 17:44:36","2025-05-26 17:50:10");
INSERT INTO payments VALUES("78","spr-20250429-013419","30","","106","","6","4200","","0","Deposit","","2025-04-29 13:34:19","2025-04-29 13:34:19");
INSERT INTO payments VALUES("79","spr-20250430-124201","1","","107","","6","6700","","0","Deposit","UPI JK INDIA HDFC 28/04/2025","2025-04-30 12:42:01","2025-04-30 12:42:01");
INSERT INTO payments VALUES("80","spr-20250430-010153","30","","108","","6","810","","0","Deposit","","2025-04-30 13:01:53","2025-04-30 13:01:53");
INSERT INTO payments VALUES("81","spr-20250430-011142","30","","109","","6","120","","0","Deposit","","2025-04-30 13:11:42","2025-04-30 13:11:42");
INSERT INTO payments VALUES("83","spr-20250430-060450","1","","111","","6","3800","","0","Cash","","2025-04-30 18:04:50","2025-04-30 18:04:50");
INSERT INTO payments VALUES("84","spr-20250430-061925","1","","112","","6","1260","","0","Deposit","","2025-04-30 18:19:25","2025-04-30 18:19:25");
INSERT INTO payments VALUES("85","spr-20250430-074409","29","","113","","6","2694","","0","Cash","","2025-04-30 19:44:09","2025-05-02 17:33:00");
INSERT INTO payments VALUES("86","spr-20250430-074609","1","","114","","6","160","","0","Cash","","2025-04-30 19:46:09","2025-04-30 19:46:09");
INSERT INTO payments VALUES("89","spr-20250501-035233","1","","116","","4","770","","0","Deposit","","2025-05-01 15:52:33","2025-05-30 18:14:27");
INSERT INTO payments VALUES("90","spr-20250501-042729","1","","117","","8","2800","","0","Cash","","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO payments VALUES("91","spr-20250501-071031","1","","118","","8","930","","0","Cash","","2025-05-01 19:10:31","2025-05-01 19:10:31");
INSERT INTO payments VALUES("93","spr-20250505-060251","32","","121","","8","350","","0","Cash","","2025-05-05 18:02:51","2025-05-05 18:02:51");
INSERT INTO payments VALUES("94","spr-20250505-063212","32","","123","","8","2220","","0","Cash","","2025-05-05 18:32:12","2025-05-05 18:32:12");
INSERT INTO payments VALUES("97","spr-20250508-115950","32","","124","","8","60","","0","Cash","","2025-05-08 11:59:50","2025-05-08 11:59:50");
INSERT INTO payments VALUES("98","spr-20250508-121912","32","","125","","8","2200","","1500","Cash","","2025-05-08 12:19:12","2025-05-10 16:19:00");
INSERT INTO payments VALUES("99","spr-20250510-103201","32","","126","","8","100","","0","Cash","","2025-05-10 10:32:01","2025-05-10 10:32:01");
INSERT INTO payments VALUES("102","spr-20250510-032038","1","","134","","8","1300","","700","Cash","","2025-05-10 15:20:38","2025-05-10 15:20:38");
INSERT INTO payments VALUES("103","spr-20250510-032054","1","","134","","4","700","","0","Deposit","","2025-05-10 15:20:54","2025-05-10 15:20:54");
INSERT INTO payments VALUES("104","spr-20250510-041229","1","","135","","8","4350","","0","Cash","","2025-05-10 16:12:29","2025-05-10 16:12:29");
INSERT INTO payments VALUES("105","spr-20250510-041343","1","","132","","4","5000","","3000","Deposit","","2025-05-10 16:13:43","2025-05-10 16:13:43");
INSERT INTO payments VALUES("106","spr-20250510-041808","1","","131","","4","150","","0","Deposit","","2025-05-10 16:18:08","2025-05-10 16:18:08");
INSERT INTO payments VALUES("107","spr-20250510-041927","1","","125","","4","1500","","0","Cash","","2025-05-10 16:19:27","2025-05-10 16:19:27");
INSERT INTO payments VALUES("108","spr-20250510-043426","1","","137","","8","1950","","0","Cash","","2025-05-10 16:34:26","2025-05-10 16:34:26");
INSERT INTO payments VALUES("109","spr-20250512-114257","32","","138","","8","100","","250","Cash","","2025-05-12 11:42:57","2025-05-29 18:13:59");
INSERT INTO payments VALUES("110","spr-20250512-115252","32","","139","","4","2900","","0","Deposit","","2025-05-12 11:52:52","2025-05-29 18:05:09");
INSERT INTO payments VALUES("111","spr-20250512-115732","32","","140","","4","1250","","0","Cash","","2025-05-12 11:57:32","2025-05-26 18:40:21");
INSERT INTO payments VALUES("112","spr-20250512-115845","32","","141","","8","100","","0","Cash","","2025-05-12 11:58:45","2025-05-12 11:58:45");
INSERT INTO payments VALUES("113","spr-20250514-042725","32","","142","","8","100","","0","Cash","","2025-05-14 16:27:25","2025-05-14 16:27:25");
INSERT INTO payments VALUES("114","spr-20250514-042851","32","","143","","8","100","","0","Cash","","2025-05-14 16:28:51","2025-05-14 16:28:51");
INSERT INTO payments VALUES("116","spr-20250517-084535","1","","148","","4","1550","","0","Deposit","","2025-05-17 20:45:35","2025-05-17 21:02:33");
INSERT INTO payments VALUES("117","spr-20250517-084739","1","","149","","8","3500","","200","Cash","","2025-05-17 20:47:39","2025-05-17 20:47:39");
INSERT INTO payments VALUES("118","spr-20250517-085244","1","","150","","4","4500","","0","Deposit","","2025-05-17 20:52:44","2025-05-17 21:01:39");
INSERT INTO payments VALUES("119","spr-20250517-085749","1","","151","","8","2600","","0","Cash","","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO payments VALUES("120","spr-20250517-090000","1","","152","","8","1520","","80","Cash","","2025-05-17 21:00:00","2025-05-17 21:01:00");
INSERT INTO payments VALUES("121","spr-20250517-090116","1","","152","","4","80","","0","Deposit","","2025-05-17 21:01:16","2025-05-29 17:48:16");
INSERT INTO payments VALUES("122","spr-20250517-090415","1","","153","","8","350","","0","Cash","","2025-05-17 21:04:15","2025-05-17 21:04:15");
INSERT INTO payments VALUES("123","spr-20250519-115551","32","","154","","8","60","","0","Cash","","2025-05-19 11:55:51","2025-05-19 11:55:51");
INSERT INTO payments VALUES("124","spr-20250519-120403","32","","155","","8","7676","","0","Cash","","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO payments VALUES("125","spr-20250519-031914","32","","156","","8","2390","","1110","Cash","","2025-05-19 15:19:14","2025-05-26 18:46:55");
INSERT INTO payments VALUES("126","spr-20250520-125639","32","","157","","4","720","","0","Cash","","2025-05-20 12:56:39","2025-05-26 18:47:35");
INSERT INTO payments VALUES("127","spr-20250520-074226","32","","158","","8","5000","","1800","Cash","","2025-05-20 19:42:26","2025-05-26 18:48:01");
INSERT INTO payments VALUES("128","spr-20250520-101922","29","","149","","4","200","","0","Deposit","","2025-05-20 22:19:22","2025-05-20 22:19:22");
INSERT INTO payments VALUES("129","spr-20250522-123512","30","","159","","4","3500","","0","Cash","","2025-05-22 12:35:12","2025-05-26 18:48:57");
INSERT INTO payments VALUES("130","spr-20250522-124936","30","","160","","8","9000","","0","Cash","","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO payments VALUES("132","spr-20250522-064306","30","","162","","8","500","","0","Cash","","2025-05-22 18:43:06","2025-05-22 18:43:06");
INSERT INTO payments VALUES("133","spr-20250522-073658","32","","163","","8","100","","0","Cash","","2025-05-22 19:36:58","2025-05-22 19:36:58");
INSERT INTO payments VALUES("134","spr-20250522-075917","32","","165","","8","4000","","0","Cash","","2025-05-22 19:59:17","2025-05-22 19:59:17");
INSERT INTO payments VALUES("137","spr-20250524-053808","30","","167","","4","850","","0","Deposit","HDFC","2025-05-24 17:38:08","2025-05-29 17:56:37");
INSERT INTO payments VALUES("138","spr-20250524-054045","30","","165","","4","200","","0","Cash","HDFC","2025-05-24 17:40:45","2025-05-26 18:50:53");
INSERT INTO payments VALUES("139","spr-20250524-055515","30","","169","","8","3800","","0","Cash","Cash","2025-05-24 17:55:15","2025-05-24 17:55:15");
INSERT INTO payments VALUES("140","spr-20250524-055555","30","","170","","8","2600","","0","Cash","1000 Advance Cash
1600 Cash","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO payments VALUES("141","ppr-20250526-053639","1","29","","","4","11422.4","","0","Bank Transfer","DELTA SOUVENIRS PVT. LTD.  :  INVOICE NO : T/25-26/404","2025-05-26 17:36:39","2025-05-26 17:36:39");
INSERT INTO payments VALUES("142","ppr-20250526-053916","1","30","","","4","19233","","0","Bank Transfer","H B SPORTS AND FITNESS LLP : INVOICE NO : SH-212","2025-05-26 17:39:16","2025-05-26 17:39:16");
INSERT INTO payments VALUES("143","spr-20250526-064714","1","","156","","4","1110","","0","Deposit","","2025-05-26 18:47:14","2025-05-26 18:47:14");
INSERT INTO payments VALUES("144","spr-20250526-064815","1","","158","","4","1800","","0","Deposit","","2025-05-26 18:48:15","2025-05-26 18:48:15");
INSERT INTO payments VALUES("145","spr-20250526-065214","1","","171","","4","12000","","0","Deposit","","2025-05-26 18:52:14","2025-06-14 19:38:08");
INSERT INTO payments VALUES("146","spr-20250527-023649","32","","172","","8","100","","0","Cash","","2025-05-27 14:36:49","2025-05-27 14:36:49");
INSERT INTO payments VALUES("147","spr-20250527-024059","32","","173","","8","2000","","100","Cash","","2025-05-27 14:40:59","2025-05-29 16:59:09");
INSERT INTO payments VALUES("148","spr-20250528-061600","30","","174","","4","6400","","0","Deposit","","2025-05-28 18:16:00","2025-05-29 16:58:40");
INSERT INTO payments VALUES("149","spr-20250528-075555","32","","175","","4","2550","","2000","Deposit","","2025-05-28 19:55:55","2025-05-31 17:24:33");
INSERT INTO payments VALUES("150","spr-20250529-045934","1","","173","","4","100","","0","Deposit","","2025-05-29 16:59:34","2025-05-29 16:59:34");
INSERT INTO payments VALUES("151","spr-20250529-055041","30","","176","","8","3100","","0","Cash","","2025-05-29 17:50:41","2025-05-29 17:50:41");
INSERT INTO payments VALUES("152","spr-20250529-061419","1","","138","","4","250","","0","Deposit","","2025-05-29 18:14:19","2025-05-29 18:14:19");
INSERT INTO payments VALUES("155","spr-20250530-013558","32","","179","","4","300","","0","Deposit","","2025-05-30 13:35:58","2025-05-30 16:11:09");
INSERT INTO payments VALUES("157","spr-20250530-061352","1","","116","","8","-550","","550","Cash","","2025-05-30 18:13:52","2025-05-30 18:13:52");
INSERT INTO payments VALUES("158","spr-20250531-102602","32","","181","","8","60","","0","Cash","","2025-05-31 10:26:02","2025-05-31 10:26:02");
INSERT INTO payments VALUES("159","spr-20250531-103739","32","","182","","4","700","","0","Deposit","","2025-05-31 10:37:39","2025-05-31 20:05:11");
INSERT INTO payments VALUES("160","spr-20250531-104009","32","","183","","4","170","","0","Deposit","","2025-05-31 10:40:09","2025-05-31 20:04:50");
INSERT INTO payments VALUES("161","spr-20250531-104510","32","","184","","4","470","","0","Deposit","","2025-05-31 10:45:10","2025-05-31 20:04:28");
INSERT INTO payments VALUES("162","spr-20250531-123145","32","","185","","4","410","","0","Deposit","","2025-05-31 12:31:45","2025-05-31 20:04:08");
INSERT INTO payments VALUES("163","spr-20250531-040058","32","","186","","8","350","","0","Cash","","2025-05-31 16:00:58","2025-05-31 16:00:58");
INSERT INTO payments VALUES("164","spr-20250531-052342","32","","175","","8","2000","","1550","Cash","","2025-05-31 17:23:42","2025-05-31 17:23:42");
INSERT INTO payments VALUES("165","spr-20250531-080005","1","","187","","8","4600","","1000","Cash","","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO payments VALUES("166","spr-20250531-080042","1","","187","","4","1000","","0","Deposit","","2025-05-31 20:00:42","2025-05-31 20:00:42");
INSERT INTO payments VALUES("167","ppr-20250531-085136","1","31","","","4","25749","","3107.9","Bank Transfer","","2025-05-31 20:51:36","2025-05-31 20:51:36");
INSERT INTO payments VALUES("168","spr-20250603-072809","32","","190","","4","9500","","0","Deposit","","2025-06-03 19:28:09","2025-06-03 19:28:54");
INSERT INTO payments VALUES("169","spr-20250604-070755","1","","191","","9","400","","11800","Cash","","2025-06-04 19:07:55","2025-06-04 19:21:29");
INSERT INTO payments VALUES("170","spr-20250604-070824","1","","191","","4","11800","","0","Deposit","","2025-06-04 19:08:24","2025-06-04 19:08:24");
INSERT INTO payments VALUES("171","spr-20250604-071151","1","","192","","9","460","","0","Cash","","2025-06-04 19:11:51","2025-06-04 19:21:43");
INSERT INTO payments VALUES("172","spr-20250604-071323","1","","193","","4","450","","0","Deposit","","2025-06-04 19:13:23","2025-06-04 19:14:52");
INSERT INTO payments VALUES("173","spr-20250604-072111","1","","194","","9","3900","","0","Cash","","2025-06-04 19:21:11","2025-06-07 13:26:59");
INSERT INTO payments VALUES("174","spr-20250604-073110","1","","196","","9","1000","","0","Cash","","2025-06-04 19:31:10","2025-06-14 19:36:05");
INSERT INTO payments VALUES("175","spr-20250604-074654","1","","197","","8","500","","1500","Cash","advance","2025-06-04 19:46:54","2025-06-06 12:36:30");
INSERT INTO payments VALUES("176","spr-20250604-074718","1","","197","","4","650","","0","Deposit","","2025-06-04 19:47:18","2025-06-04 19:47:18");
INSERT INTO payments VALUES("177","spr-20250604-081416","32","","199","","4","6820","","0","Deposit","","2025-06-04 20:14:16","2025-06-04 20:15:02");
INSERT INTO payments VALUES("179","spr-20250605-021417","1","","189","","4","5300","","0","Deposit","","2025-06-05 14:14:17","2025-06-12 16:09:02");
INSERT INTO payments VALUES("180","spr-20250606-123654","32","","197","","8","850","","0","Cash","done","2025-06-06 12:36:54","2025-06-06 12:36:54");
INSERT INTO payments VALUES("181","spr-20250606-011333","32","","195","","4","9000","","150","Deposit","9000 HDFC 
150 CASH","2025-06-06 13:13:33","2025-06-06 13:13:33");
INSERT INTO payments VALUES("182","spr-20250606-011343","32","","195","","9","150","","0","Cash","","2025-06-06 13:13:43","2025-06-06 13:13:43");
INSERT INTO payments VALUES("183","spr-20250607-015023","1","","202","","4","8300","","0","Deposit","","2025-06-07 13:50:23","2025-06-07 14:23:53");
INSERT INTO payments VALUES("184","spr-20250607-022317","1","","203","","9","200","","250","Cash","","2025-06-07 14:23:17","2025-06-07 14:23:17");
INSERT INTO payments VALUES("185","spr-20250607-022340","1","","203","","4","250","","0","Deposit","","2025-06-07 14:23:40","2025-06-07 14:23:40");
INSERT INTO payments VALUES("186","spr-20250607-022623","1","","204","","9","100","","0","Cash","","2025-06-07 14:26:23","2025-06-07 14:26:23");
INSERT INTO payments VALUES("187","spr-20250607-022802","1","","205","","4","550","","0","Deposit","","2025-06-07 14:28:02","2025-06-07 14:28:32");
INSERT INTO payments VALUES("188","spr-20250607-023155","1","","206","","4","4450","","0","Deposit","","2025-06-07 14:31:55","2025-06-07 14:34:17");
INSERT INTO payments VALUES("189","spr-20250607-072459","1","","203","","4","100","","0","Deposit","","2025-06-07 19:24:59","2025-06-07 19:24:59");
INSERT INTO payments VALUES("190","spr-20250609-031823","32","","208","","9","1300","","0","Deposit","","2025-06-09 15:18:23","2025-06-09 15:18:23");
INSERT INTO payments VALUES("191","spr-20250610-103433","32","","210","","9","60","","0","Cash","","2025-06-10 10:34:33","2025-06-10 10:34:33");
INSERT INTO payments VALUES("192","spr-20250610-064150","30","","201","","4","4000","","0","Deposit","HDFC","2025-06-10 18:41:50","2025-06-12 16:17:31");
INSERT INTO payments VALUES("193","spr-20250612-115730","32","","211","","9","4500","","300","Cash","","2025-06-12 11:57:30","2025-06-14 19:23:59");
INSERT INTO payments VALUES("195","spr-20250612-040623","32","","213","","9","100","","4000","Cash","","2025-06-12 16:06:23","2025-06-12 16:06:23");
INSERT INTO payments VALUES("196","spr-20250612-040710","32","","213","","4","4000","","0","Deposit","","2025-06-12 16:07:10","2025-06-12 16:07:10");
INSERT INTO payments VALUES("197","spr-20250612-062629","1","","214","","4","6500","","0","Deposit","","2025-06-12 18:26:29","2025-06-12 18:45:48");
INSERT INTO payments VALUES("198","spr-20250612-063203","1","","215","","9","1300","","0","Cash","","2025-06-12 18:32:03","2025-06-12 18:43:24");
INSERT INTO payments VALUES("199","spr-20250612-063608","1","","216","","4","2500","","0","Deposit","","2025-06-12 18:36:08","2025-06-12 18:45:29");
INSERT INTO payments VALUES("200","spr-20250612-063728","1","","217","","4","2500","","0","Deposit","","2025-06-12 18:37:28","2025-06-12 18:43:41");
INSERT INTO payments VALUES("201","spr-20250612-071316","30","","218","","9","1950","","0","Cash","","2025-06-12 19:13:16","2025-06-12 19:13:16");
INSERT INTO payments VALUES("202","spr-20250614-012807","30","","219","","4","2000","","6500","Deposit","","2025-06-14 13:28:07","2025-06-14 13:28:51");
INSERT INTO payments VALUES("203","spr-20250614-014009","30","","220","","9","8000","","0","Cash","","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO payments VALUES("204","spr-20250614-014455","30","","221","","9","1000","","2000","Cash","","2025-06-14 13:44:55","2025-06-14 13:44:55");
INSERT INTO payments VALUES("205","spr-20250614-015012","30","","223","","9","700","","2200","Cash","","2025-06-14 13:50:12","2025-06-14 13:51:33");
INSERT INTO payments VALUES("206","spr-20250614-015151","30","","223","","4","2200","","0","Deposit","","2025-06-14 13:51:51","2025-06-14 13:51:51");
INSERT INTO payments VALUES("207","spr-20250614-065257","30","","221","","9","1000","","1000","Cash","","2025-06-14 18:52:57","2025-06-14 18:52:57");
INSERT INTO payments VALUES("208","spr-20250614-065315","30","","221","","4","1000","","0","Deposit","","2025-06-14 18:53:15","2025-06-14 18:53:15");
INSERT INTO payments VALUES("209","spr-20250614-072250","1","","211","","4","300","","3500","Deposit","","2025-06-14 19:22:50","2025-06-14 19:22:50");
INSERT INTO payments VALUES("210","spr-20250617-042246","32","","224","","9","300","","0","Cash","","2025-06-17 16:22:46","2025-06-17 16:22:46");
INSERT INTO payments VALUES("211","spr-20250617-042424","32","","224","","9","50","","0","Cash","","2025-06-17 16:24:24","2025-06-17 16:24:24");
INSERT INTO payments VALUES("214","spr-20250621-124315","32","","227","","9","500","","1900","Cash","","2025-06-21 12:43:15","2025-06-21 12:45:14");
INSERT INTO payments VALUES("215","spr-20250621-124602","32","","227","","4","1900","","0","Deposit","","2025-06-21 12:46:02","2025-06-21 18:18:41");
INSERT INTO payments VALUES("216","spr-20250621-043310","32","","228","","9","3000","","0","Cash","","2025-06-21 16:33:10","2025-06-21 16:33:10");
INSERT INTO payments VALUES("217","spr-20250621-061533","30","","229","","4","4000","","0","Cash","HDFC","2025-06-21 18:15:33","2025-06-21 18:15:33");
INSERT INTO payments VALUES("218","spr-20250621-061821","30","","230","","4","250","","0","Deposit","HDFC","2025-06-21 18:18:21","2025-06-21 18:18:21");
INSERT INTO payments VALUES("219","spr-20250623-040130","32","","231","","4","3900","","0","Deposit","","2025-06-23 16:01:30","2025-06-23 16:01:30");
INSERT INTO payments VALUES("220","spr-20250628-050328","30","","232","","9","4500","","0","Cash","","2025-06-28 17:03:28","2025-06-28 17:03:28");
INSERT INTO payments VALUES("221","spr-20250628-051009","30","","233","","4","5500","","0","Deposit","","2025-06-28 17:10:09","2025-06-28 17:10:09");
INSERT INTO payments VALUES("222","ppr-20250630-055907","1","32","","","4","79774","","4194.64","Bank Transfer","","2025-06-30 17:59:07","2025-06-30 17:59:07");
INSERT INTO payments VALUES("223","spr-20250630-071131","1","","234","","9","2000","","0","Cash","","2025-06-30 19:11:31","2025-06-30 19:11:31");
INSERT INTO payments VALUES("224","spr-20250630-072518","1","","136","","4","300","","0","Deposit","","2025-06-30 19:25:18","2025-06-30 19:25:18");
INSERT INTO payments VALUES("225","spr-20250701-120926","32","","235","","10","1300","","0","Cash","","2025-07-01 12:09:26","2025-07-01 12:09:26");
INSERT INTO payments VALUES("227","spr-20250701-015155","32","","236","","4","90","","0","Deposit","","2025-07-01 13:51:55","2025-07-05 19:27:31");
INSERT INTO payments VALUES("229","spr-20250701-025604","32","","237","","4","850","","0","Deposit","","2025-07-01 14:56:04","2025-07-05 19:13:27");
INSERT INTO payments VALUES("231","ppr-20250705-063533","29","33","","","10","540","","0","Cash","","2025-07-05 18:35:33","2025-07-05 18:35:33");
INSERT INTO payments VALUES("232","spr-20250705-064816","32","","239","","10","3000","","1500","Cash","","2025-07-05 18:48:16","2025-07-05 18:48:16");
INSERT INTO payments VALUES("233","spr-20250705-064830","32","","239","","4","1500","","0","Deposit","","2025-07-05 18:48:30","2025-07-05 18:48:30");
INSERT INTO payments VALUES("234","spr-20250705-065131","32","","240","","10","1000","","2250","Cash","","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO payments VALUES("235","spr-20250705-065152","32","","240","","4","2250","","0","Deposit","","2025-07-05 18:51:52","2025-07-05 18:51:52");
INSERT INTO payments VALUES("236","spr-20250705-065419","32","","241","","4","2900","","0","Deposit","","2025-07-05 18:54:19","2025-07-05 18:54:41");
INSERT INTO payments VALUES("237","spr-20250705-073824","30","","242","","10","1995","","0","Cash","","2025-07-05 19:38:24","2025-07-05 19:38:24");
INSERT INTO payments VALUES("238","spr-20250705-080120","30","","242","","10","320","","0","Cash","","2025-07-05 20:01:20","2025-07-05 20:01:20");
INSERT INTO payments VALUES("239","spr-20250708-021337","30","","238","","4","15130","","0","Deposit","","2025-07-08 14:13:37","2025-07-08 14:13:37");
INSERT INTO payments VALUES("240","spr-20250709-052445","32","","243","","10","1300","","0","Cash","","2025-07-09 17:24:45","2025-07-09 17:24:45");
INSERT INTO payments VALUES("241","spr-20250711-033355","30","","244","","10","650","","0","Cash","","2025-07-11 15:33:55","2025-07-11 15:33:55");
INSERT INTO payments VALUES("244","spr-20250712-010011","30","","248","","4","2300","","1000","Deposit","","2025-07-12 13:00:11","2025-07-12 13:00:11");
INSERT INTO payments VALUES("245","spr-20250712-010023","30","","248","","10","1000","","0","Cash","","2025-07-12 13:00:23","2025-07-12 13:00:23");
INSERT INTO payments VALUES("246","spr-20250712-073500","30","","249","","4","1000","","0","Deposit","","2025-07-12 19:35:00","2025-07-12 19:35:30");
INSERT INTO payments VALUES("247","spr-20250712-082533","30","","250","","4","1400","","0","Deposit","","2025-07-12 20:25:33","2025-07-12 20:25:33");
INSERT INTO payments VALUES("248","spr-20250713-123621","30","","251","","10","1000","","1000","Cash","","2025-07-13 12:36:21","2025-07-13 12:36:21");
INSERT INTO payments VALUES("249","spr-20250713-123717","30","","251","","4","900","","0","Deposit","","2025-07-13 12:37:17","2025-07-13 12:37:17");
INSERT INTO payments VALUES("250","spr-20250714-015200","32","","252","","10","180","","0","Cash","","2025-07-14 13:52:00","2025-07-14 13:52:00");
INSERT INTO payments VALUES("251","spr-20250714-020255","32","","252","","10","250","","0","Cash","","2025-07-14 14:02:55","2025-07-14 14:02:55");
INSERT INTO payments VALUES("252","spr-20250715-112356","32","","253","","10","600","","0","Cash","","2025-07-15 11:23:56","2025-07-15 11:23:56");
INSERT INTO payments VALUES("253","spr-20250719-042243","30","","254","","10","2100","","0","Cash","","2025-07-19 16:22:43","2025-07-19 18:24:13");
INSERT INTO payments VALUES("254","spr-20250719-060959","30","","255","","10","500","","1800","Cash","","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO payments VALUES("255","spr-20250719-062439","30","","256","","4","3500","","300","Deposit","","2025-07-19 18:24:39","2025-07-19 18:24:39");
INSERT INTO payments VALUES("256","spr-20250719-062642","30","","256","","10","250","","0","Cash","","2025-07-19 18:26:42","2025-07-19 18:26:42");
INSERT INTO payments VALUES("257","spr-20250719-072318","30","","255","","10","1800","","0","Cash","","2025-07-19 19:23:18","2025-07-19 19:23:18");
INSERT INTO payments VALUES("258","spr-20250719-072718","30","","257","","4","450","","0","Deposit","","2025-07-19 19:27:18","2025-07-19 19:27:18");
INSERT INTO payments VALUES("259","spr-20250721-021156","32","","258","","4","2090","","0","Deposit","","2025-07-21 14:11:56","2025-07-21 14:11:56");
INSERT INTO payments VALUES("260","ppr-20250722-072018","1","34","","","4","17686","","0","Bank Transfer","","2025-07-22 19:20:18","2025-07-22 19:20:18");
INSERT INTO payments VALUES("261","spr-20250726-034643","32","","259","","10","60","","0","Cash","","2025-07-26 15:46:43","2025-07-26 15:46:43");
INSERT INTO payments VALUES("262","spr-20250731-070853","1","","260","","10","100","","0","Cash","","2025-07-31 19:08:53","2025-07-31 19:08:53");
INSERT INTO payments VALUES("263","spr-20250731-070934","1","","260","","4","0","","0","Deposit","","2025-07-31 19:09:34","2025-07-31 19:09:34");
INSERT INTO payments VALUES("264","spr-20250731-080249","30","","261","","10","4900","","0","Cash","","2025-07-31 20:02:49","2025-07-31 20:02:49");
INSERT INTO payments VALUES("265","spr-20250802-070419","30","","262","","4","4000","","0","Cash","","2025-08-02 19:04:19","2025-08-02 19:04:19");
INSERT INTO payments VALUES("266","spr-20250802-070441","30","","264","","10","200","","1570","Cash","","2025-08-02 19:04:41","2025-08-02 19:04:41");
INSERT INTO payments VALUES("267","spr-20250802-071021","30","","265","","10","3000","","0","Cash","","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO payments VALUES("268","spr-20250804-060855","30","","263","","4","800","","0","Deposit","","2025-08-04 18:08:55","2025-09-13 18:49:22");
INSERT INTO payments VALUES("269","spr-20250804-060945","30","","264","","10","1500","","70","Cash","","2025-08-04 18:09:45","2025-08-04 18:10:04");
INSERT INTO payments VALUES("270","spr-20250804-061013","30","","264","","4","70","","0","Deposit","","2025-08-04 18:10:13","2025-08-05 17:43:42");
INSERT INTO payments VALUES("271","spr-20250805-051025","30","","266","","10","650","","0","Cash","","2025-08-05 17:10:25","2025-08-05 17:10:25");
INSERT INTO payments VALUES("272","spr-20250805-064107","30","","267","","10","5000","","11599.38","Cash","","2025-08-05 18:41:07","2025-08-05 18:41:07");
INSERT INTO payments VALUES("273","spr-20250806-041802","29","","268","","10","1120","","0","Cash","sponsorship","2025-08-06 16:18:02","2025-08-06 16:35:50");
INSERT INTO payments VALUES("274","spr-20250806-043844","29","","269","","10","180","","0","Cash","DUMMY","2025-08-06 16:38:44","2025-08-06 16:38:44");
INSERT INTO payments VALUES("275","spr-20250806-044402","29","","270","","10","770","","0","Cash","","2025-08-06 16:44:02","2025-08-06 18:06:09");
INSERT INTO payments VALUES("276","spr-20250807-040354","29","","271","","4","10300","","0","Deposit","","2025-08-07 16:03:54","2025-08-08 14:42:14");
INSERT INTO payments VALUES("277","spr-20250808-043424","32","","272","","4","200","","0","Deposit","","2025-08-08 16:34:24","2025-08-08 18:48:12");
INSERT INTO payments VALUES("278","spr-20250808-062028","29","","222","","10","2000","","0","Cash","PAYMENT WITH DIP , ALSO CONSIDERED IN SALARY","2025-08-08 18:20:28","2025-08-08 18:23:27");
INSERT INTO payments VALUES("279","spr-20250815-032718","30","","273","","4","2200","","0","Deposit","","2025-08-15 15:27:18","2025-08-15 15:27:18");
INSERT INTO payments VALUES("280","spr-20250815-033127","30","","274","","10","4200","","0","Cash","","2025-08-15 15:31:27","2025-08-15 15:31:27");
INSERT INTO payments VALUES("281","spr-20250818-122558","30","","275","","10","1530","","0","Cash","","2025-08-18 12:25:58","2025-08-18 12:25:58");
INSERT INTO payments VALUES("282","spr-20250902-124957","32","","276","","11","350","","0","Cash","","2025-09-02 12:49:57","2025-09-08 16:29:12");
INSERT INTO payments VALUES("283","spr-20250905-044933","32","","277","","11","2000","","0","Cash","","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO payments VALUES("284","spr-20250905-045515","32","","278","","4","4750","","70","Deposit","HDFC","2025-09-05 16:55:15","2025-09-08 16:28:01");
INSERT INTO payments VALUES("285","spr-20250908-042817","1","","278","","11","70","","0","Cash","","2025-09-08 16:28:17","2025-09-08 16:28:17");
INSERT INTO payments VALUES("286","spr-20250908-043745","32","","279","","11","800","","0","Deposit","","2025-09-08 16:37:45","2025-09-08 16:37:45");
INSERT INTO payments VALUES("287","spr-20250908-043824","32","","279","","4","0","","0","Deposit","","2025-09-08 16:38:24","2025-09-08 16:38:24");
INSERT INTO payments VALUES("288","ppr-20250908-045949","29","35","","","4","28904","","4808.6","Bank Transfer","","2025-09-08 16:59:49","2025-09-08 16:59:49");
INSERT INTO payments VALUES("289","spr-20250913-063803","30","","280","","11","2900","","0","Cash","","2025-09-13 18:38:03","2025-09-13 18:38:03");
INSERT INTO payments VALUES("290","spr-20250915-023829","29","","281","","11","1100","","0","Deposit","","2025-09-15 14:38:29","2025-09-15 14:38:29");
INSERT INTO payments VALUES("291","spr-20250916-050342","32","","282","","11","400","","0","Cash","","2025-09-16 17:03:42","2025-09-16 17:03:42");
INSERT INTO payments VALUES("292","spr-20251003-060746","29","","283","","4","1900","","100","Deposit","","2025-09-23 18:07:46","2025-10-03 19:01:47");
INSERT INTO payments VALUES("293","spr-20251003-062147","29","","284","","4","3700","","0","Deposit","","2025-09-24 18:21:47","2025-10-03 19:03:13");
INSERT INTO payments VALUES("294","spr-20251003-062821","29","","285","","11","2700","","0","Cash","","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO payments VALUES("295","spr-20251003-063037","29","","286","","11","0","","1650","Cash","","2025-09-26 18:30:37","2025-10-03 18:58:57");
INSERT INTO payments VALUES("296","spr-20251003-063603","29","","287","","4","1650","","0","Deposit","","2025-09-27 18:36:03","2025-10-03 19:03:41");
INSERT INTO payments VALUES("297","spr-20251003-070241","29","","283","","11","100","","0","Cash","","2025-09-29 19:02:41","2025-10-03 19:02:41");
INSERT INTO payments VALUES("298","spr-20251004-063935","29","","267","","4","11600","","0","Deposit","","2025-10-04 18:39:35","2025-10-04 18:39:35");
INSERT INTO payments VALUES("299","spr-20251006-023543","32","","291","","4","380","","0","Deposit","","2025-10-06 14:35:43","2025-10-06 14:38:45");
INSERT INTO payments VALUES("300","spr-20251007-022044","32","","292","","12","2700","","0","Cash","","2025-10-07 14:20:44","2025-10-07 14:20:44");
INSERT INTO payments VALUES("301","spr-20251007-022420","32","","293","","12","1700","","0","Cash","","2025-10-07 14:24:20","2025-10-07 14:24:20");
INSERT INTO payments VALUES("303","spr-20251009-025236","32","","294","","4","1000","","0","Deposit","","2025-10-09 14:52:36","2025-10-09 14:53:24");
INSERT INTO payments VALUES("304","spr-20251009-025524","32","","295","","4","1150","","0","Deposit","","2025-10-09 14:55:24","2025-10-09 14:56:32");
INSERT INTO payments VALUES("305","spr-20251009-051534","32","","296","","12","2550","","0","Cash","","2025-10-09 17:15:34","2025-10-09 17:15:34");
INSERT INTO payments VALUES("306","spr-20251009-055136","32","","290","","4","10980","","0","Deposit","","2025-10-09 17:51:36","2025-10-09 17:51:36");
INSERT INTO payments VALUES("307","ppr-20251010-033131","29","36","","","4","15623.2","","0","Bank Transfer","","2025-10-10 15:31:31","2025-10-10 15:31:31");
INSERT INTO payments VALUES("308","ppr-20251010-035056","29","37","","","4","15183","","0","Bank Transfer","","2025-10-10 15:50:56","2025-10-10 15:50:56");
INSERT INTO payments VALUES("309","spr-20251011-043529","1","","207","","12","4200","","0","Cash","","2025-10-11 16:35:29","2025-10-11 16:35:29");
INSERT INTO payments VALUES("310","spr-20251011-043619","1","","105","","12","2000","","0","Cash","","2025-10-11 16:36:19","2025-10-11 16:36:19");
INSERT INTO payments VALUES("311","spr-20251014-062303","32","","299","","4","100","","0","Deposit","","2025-10-14 18:23:03","2025-10-14 18:24:07");
INSERT INTO payments VALUES("312","spr-20251016-044650","32","","300","","12","3600","","0","Cash","","2025-10-16 16:46:50","2025-10-16 16:46:50");
INSERT INTO payments VALUES("313","spr-20251017-031531","32","","301","","12","250","","0","Cash","","2025-10-17 15:15:31","2025-10-17 15:15:31");
INSERT INTO payments VALUES("315","spr-20251018-051548","30","","306","","4","1860","","0","Deposit","","2025-10-18 17:15:48","2025-10-18 17:15:48");
INSERT INTO payments VALUES("316","spr-20251020-123430","32","","307","","12","100","","0","Cash","","2025-10-20 12:34:30","2025-10-20 12:34:30");
INSERT INTO payments VALUES("317","spr-20251020-123512","32","","307","","12","0","","0","Cash","","2025-10-20 12:35:12","2025-10-20 12:35:12");
INSERT INTO payments VALUES("319","spr-20251020-124234","32","","305","","12","1205","","0","Cash","","2025-10-20 12:42:34","2025-10-20 12:42:34");
INSERT INTO payments VALUES("320","spr-20251020-124915","32","","308","","4","3500","","0","Deposit","","2025-10-20 12:49:15","2025-10-20 12:50:08");
INSERT INTO payments VALUES("322","spr-20251020-125242","32","","309","","4","2250","","0","Deposit","","2025-10-20 12:52:42","2025-10-20 12:53:01");
INSERT INTO payments VALUES("323","spr-20251020-012033","32","","310","","12","1600","","0","Cash","","2025-10-20 13:20:33","2025-10-20 13:20:33");
INSERT INTO payments VALUES("325","spr-20251022-114359","32","","312","","12","200","","0","Cash","","2025-10-22 11:43:59","2025-10-22 11:43:59");
INSERT INTO payments VALUES("326","spr-20251027-112932","32","","314","","4","5100","","0","Deposit","","2025-10-27 11:29:32","2025-10-27 11:30:04");
INSERT INTO payments VALUES("327","spr-20251027-041112","32","","315","","12","2200","","800","Cash","","2025-10-27 16:11:12","2025-10-29 19:33:51");
INSERT INTO payments VALUES("328","spr-20251029-073406","29","","315","","4","800","","0","Deposit","","2025-10-29 19:34:06","2025-10-29 19:34:06");
INSERT INTO payments VALUES("329","spr-20251029-073505","29","","304","","4","1050","","0","Deposit","","2025-10-29 19:35:05","2025-10-29 19:35:05");
INSERT INTO payments VALUES("330","spr-20251031-062219","32","","316","","12","1000","","0","Cash","","2025-10-31 18:22:19","2025-10-31 18:22:19");
INSERT INTO payments VALUES("331","spr-20251031-070615","29","","317","","4","1500","","0","Deposit","","2025-10-31 19:06:15","2025-10-31 19:06:42");
INSERT INTO payments VALUES("332","spr-20251101-122101","32","","318","","4","100","","0","Deposit","","2025-11-01 12:21:01","2025-11-01 12:21:31");
INSERT INTO payments VALUES("333","spr-20251101-013501","32","","319","","4","120","","0","Deposit","","2025-11-01 13:35:01","2025-11-01 13:36:47");
INSERT INTO payments VALUES("334","spr-20251101-025931","32","","320","","13","2800","","0","Cash","","2025-11-01 14:59:31","2025-11-01 14:59:31");
INSERT INTO payments VALUES("335","spr-20251101-054313","32","","321","","13","60","","0","Cash","","2025-11-01 17:43:13","2025-11-01 17:43:13");
INSERT INTO payments VALUES("336","spr-20251101-072154","32","","322","","13","1450","","100","Cash","","2025-11-01 19:21:54","2025-11-01 19:23:58");
INSERT INTO payments VALUES("337","spr-20251101-072433","32","","322","","4","100","","0","Deposit","","2025-11-01 19:24:33","2025-11-01 19:24:33");
INSERT INTO payments VALUES("338","spr-20251101-075108","32","","323","","13","180","","0","Cash","","2025-11-01 19:51:08","2025-11-01 19:51:08");
INSERT INTO payments VALUES("339","spr-20251103-120141","32","","324","","13","1100","","0","Cash","","2025-11-03 12:01:41","2025-11-03 12:01:41");
INSERT INTO payments VALUES("340","spr-20251104-044904","32","","289","","13","1650","","0","Cash","","2025-11-04 16:49:04","2025-11-04 16:49:04");
INSERT INTO payments VALUES("341","spr-20251106-051222","32","","325","","13","60","","0","Cash","","2025-11-06 17:12:22","2025-11-06 17:12:22");
INSERT INTO payments VALUES("342","spr-20251106-055804","32","","326","","13","3480","","0","Cash","","2025-11-06 17:58:04","2025-11-06 17:58:04");
INSERT INTO payments VALUES("343","spr-20251110-122808","1","","328","","4","1760","","0","Deposit","","2025-11-10 12:28:08","2025-11-10 12:28:44");
INSERT INTO payments VALUES("344","spr-20251110-012440","32","","327","","4","0","","1400","Deposit","","2025-11-10 13:24:40","2025-11-10 13:25:08");
INSERT INTO payments VALUES("345","spr-20251110-012650","32","","329","","4","1400","","0","Deposit","","2025-11-10 13:26:50","2025-11-10 17:59:41");
INSERT INTO payments VALUES("346","spr-20251112-063039","32","","330","","4","100","","0","Deposit","","2025-11-12 18:30:39","2025-11-12 18:31:00");
INSERT INTO payments VALUES("347","spr-20251117-024433","32","","332","","13","2200","","0","Cash","","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO payments VALUES("348","spr-20251118-022640","32","","333","","13","1800","","0","Cash","","2025-11-18 14:26:40","2025-11-18 14:26:40");
INSERT INTO payments VALUES("349","spr-20251118-023731","32","","334","","13","220","","0","Cash","","2025-11-18 14:37:31","2025-11-18 14:37:31");
INSERT INTO payments VALUES("350","spr-20251120-021741","32","","335","","13","200","","0","Cash","","2025-11-20 14:17:41","2025-11-20 14:17:41");
INSERT INTO payments VALUES("351","spr-20251121-070636","1","","298","","4","2900","","0","Deposit","HIREN BILL","2025-11-21 19:06:36","2025-11-21 19:06:36");
INSERT INTO payments VALUES("352","spr-20251121-071926","1","","336","","13","1500","","150","Cash","","2025-11-21 19:19:26","2025-11-21 19:20:45");
INSERT INTO payments VALUES("353","spr-20251121-072103","1","","336","","4","150","","0","Deposit","","2025-11-21 19:21:03","2025-11-21 19:21:03");
INSERT INTO payments VALUES("356","spr-20251122-015940","1","","338","","13","200","","0","Cash","","2025-11-22 13:59:40","2025-11-22 13:59:40");
INSERT INTO payments VALUES("357","spr-20251122-055421","1","","339","","13","2200","","0","Cash","","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO payments VALUES("358","spr-20251122-055707","1","","340","","13","860","","140","Cash","","2025-11-22 17:57:07","2025-11-22 18:30:38");
INSERT INTO payments VALUES("359","spr-20251122-060220","1","","341","","13","3000","","0","Cash","","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO payments VALUES("360","spr-20251122-060457","1","","342","","13","1600","","0","Cash","","2025-11-22 18:04:57","2025-11-22 18:04:57");
INSERT INTO payments VALUES("361","spr-20251122-063057","1","","340","","4","140","","0","Upi","","2025-11-22 18:30:57","2025-11-22 18:30:57");
INSERT INTO payments VALUES("362","spr-20251122-071458","1","","343","","4","4000","","0","Cash","","2025-11-22 19:14:58","2025-11-29 19:51:32");
INSERT INTO payments VALUES("363","spr-20251123-122009","29","","346","","13","855","","0","Cash","","2025-11-23 12:20:09","2025-11-23 12:20:09");
INSERT INTO payments VALUES("364","spr-20251124-020914","32","","347","","4","2000","","0","Upi","","2025-11-24 14:09:14","2025-11-24 14:09:14");
INSERT INTO payments VALUES("365","spr-20251126-070557","32","","348","","4","6800","","0","Upi","","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO payments VALUES("366","spr-20251127-025743","30","","349","","13","6250","","0","Cash","","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO payments VALUES("367","spr-20251128-015815","29","","351","","13","1000","","0","Cash","","2025-11-28 13:58:15","2025-11-28 13:58:15");
INSERT INTO payments VALUES("368","spr-20251128-060921","32","","352","","13","1250","","550","Cash","","2025-11-28 18:09:21","2025-11-28 18:12:02");
INSERT INTO payments VALUES("369","spr-20251128-061218","32","","352","","4","550","","0","Upi","","2025-11-28 18:12:18","2025-11-28 18:12:18");
INSERT INTO payments VALUES("370","spr-20251128-061448","32","","353","","4","240","","0","Upi","","2025-11-28 18:14:48","2025-11-28 18:14:48");
INSERT INTO payments VALUES("371","spr-20251128-061738","32","","354","","13","120","","0","Cash","","2025-11-28 18:17:38","2025-11-28 18:17:38");
INSERT INTO payments VALUES("372","spr-20251128-090956","29","","355","","4","11000","","1805","Upi","","2025-11-28 21:09:56","2025-11-28 21:09:56");
INSERT INTO payments VALUES("373","ppr-20251129-063101","29","44","","","13","450","","0","Cash","","2025-11-29 18:31:01","2025-11-29 18:31:01");
INSERT INTO payments VALUES("374","spr-20251129-074154","29","","356","","13","120","","0","Cash","","2025-11-29 19:41:54","2025-11-29 19:41:54");
INSERT INTO payments VALUES("375","spr-20251129-080506","29","","357","","4","100","","0","Upi","","2025-11-29 20:05:06","2025-11-29 20:05:06");
INSERT INTO payments VALUES("376","spr-20251129-080626","29","","358","","13","550","","0","Cash","","2025-11-29 20:06:26","2025-11-29 20:06:26");
INSERT INTO payments VALUES("377","spr-20251129-082339","29","","359","","4","5300","","0","Upi","","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO payments VALUES("378","spr-20251129-082639","29","","360","","4","920","","0","Upi","","2025-11-29 20:26:39","2025-11-29 20:26:39");
INSERT INTO payments VALUES("379","spr-20251129-082948","29","","361","","13","750","","250","Cash","","2025-11-29 20:29:48","2025-11-29 20:29:48");
INSERT INTO payments VALUES("380","spr-20251129-083016","29","","361","","4","250","","0","Upi","","2025-11-29 20:30:16","2025-11-29 20:30:16");
INSERT INTO payments VALUES("381","spr-20251129-083548","29","","362","","13","6000","","0","Cash","","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO payments VALUES("382","spr-20251129-083938","29","","363","","13","3160","","0","Cash","","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO payments VALUES("383","spr-20251129-084707","29","","364","","13","1400","","0","Cash","","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO payments VALUES("384","spr-20251201-053213","32","","365","","14","750","","0","Cash","","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO payments VALUES("386","spr-20251201-054033","32","","366","","14","800","","0","Cash","","2025-12-01 17:40:33","2025-12-01 17:40:33");
INSERT INTO payments VALUES("387","spr-20251201-054340","32","","366","","4","360","","0","Upi","","2025-12-01 17:43:40","2025-12-01 17:43:40");
INSERT INTO payments VALUES("388","spr-20251201-055505","32","","367","","4","3700","","0","Upi","","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO payments VALUES("389","spr-20251201-070258","32","","368","","14","3500","","0","Cash","","2025-12-01 19:02:58","2025-12-01 19:02:58");
INSERT INTO payments VALUES("390","spr-20251202-022402","32","","369","","4","2000","","0","Upi","","2025-12-02 14:24:02","2025-12-02 14:24:02");
INSERT INTO payments VALUES("391","spr-20251202-065402","32","","370","","14","1330","","0","Cash","","2025-12-02 18:54:02","2025-12-02 18:54:02");
INSERT INTO payments VALUES("392","spr-20251203-044644","32","","372","","14","2200","","5000","Cash","","2025-12-03 16:46:44","2025-12-03 16:46:44");
INSERT INTO payments VALUES("393","spr-20251203-050823","32","","374","","14","1050","","4000","Cash","","2025-12-03 17:08:23","2025-12-03 17:08:23");
INSERT INTO payments VALUES("394","spr-20251204-062051","29","","219","","4","6500","","0","Upi","","2025-12-04 18:20:51","2025-12-04 18:20:51");
INSERT INTO payments VALUES("396","spr-20251204-065527","29","","376","","4","4500","","5500","Upi","","2025-12-04 18:55:27","2025-12-04 18:55:27");
INSERT INTO payments VALUES("397","spr-20251204-070329","29","","371","","4","11000","","0","Upi","","2025-12-04 19:03:29","2025-12-04 19:03:29");
INSERT INTO payments VALUES("398","spr-20251204-071529","29","","378","","14","16000","","0","Cash","","2025-12-04 19:15:29","2025-12-04 19:15:29");
INSERT INTO payments VALUES("399","spr-20251204-071859","29","","379","","14","1600","","0","Cash","","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO payments VALUES("400","spr-20251205-080321","32","","380","","14","250","","0","Cash","","2025-12-05 20:03:21","2025-12-05 20:03:21");
INSERT INTO payments VALUES("401","spr-20251205-080857","32","","381","","4","2700","","0","Upi","","2025-12-05 20:08:57","2025-12-05 20:08:57");
INSERT INTO payments VALUES("402","spr-20251206-052715","29","","382","","14","1800","","0","Cash","","2025-12-06 17:27:15","2025-12-06 17:27:15");
INSERT INTO payments VALUES("403","spr-20251206-053141","29","","383","","14","70","","0","Cash","","2025-12-06 17:31:41","2025-12-06 17:31:41");
INSERT INTO payments VALUES("404","spr-20251206-053836","29","","384","","14","1000","","0","Cash","","2025-12-06 17:38:36","2025-12-06 17:38:36");
INSERT INTO payments VALUES("405","spr-20251206-061112","29","","385","","4","6200","","0","Upi","","2025-12-06 18:11:12","2025-12-06 18:11:12");
INSERT INTO payments VALUES("406","spr-20251206-093658","29","","389","","14","2600","","0","Cash","","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO payments VALUES("407","spr-20251206-093929","29","","390","","14","500","","0","Cash","","2025-12-06 21:39:29","2025-12-06 21:39:29");
INSERT INTO payments VALUES("408","spr-20251206-111638","32","","372","","4","5000","","0","Upi","","2025-12-06 23:16:38","2025-12-06 23:16:38");
INSERT INTO payments VALUES("409","spr-20251206-111755","32","","373","","14","400","","5200","Cash","","2025-12-06 23:17:55","2025-12-06 23:17:55");
INSERT INTO payments VALUES("410","spr-20251206-111834","32","","373","","4","200","","5000","Upi","","2025-12-06 23:18:34","2025-12-06 23:18:34");
INSERT INTO payments VALUES("411","spr-20251207-124931","30","","374","","14","4000","","0","Cash","","2025-12-07 12:49:31","2025-12-07 12:49:31");
INSERT INTO payments VALUES("412","spr-20251207-125138","30","","376","","14","5500","","0","Cash","","2025-12-07 12:51:38","2025-12-07 12:51:38");
INSERT INTO payments VALUES("413","spr-20251207-031357","30","","391","","4","40","","0","Upi","","2025-12-07 15:13:57","2025-12-07 15:13:57");
INSERT INTO payments VALUES("414","spr-20251207-031440","30","","391","","14","50","","0","Cash","","2025-12-07 15:14:40","2025-12-07 15:14:40");
INSERT INTO payments VALUES("415","spr-20251207-032147","30","","377","","4","3500","","8500","Upi","","2025-12-07 15:21:47","2025-12-07 15:21:47");
INSERT INTO payments VALUES("416","spr-20251208-113935","32","","393","","4","160","","0","Upi","","2025-12-08 11:39:35","2025-12-08 11:39:35");
INSERT INTO payments VALUES("417","spr-20251208-033706","29","","394","","4","1500","","500","Upi","","2025-12-08 15:37:06","2025-12-08 15:37:06");
INSERT INTO payments VALUES("418","spr-20251210-115425","32","","395","","4","3230","","0","Upi","","2025-12-10 11:54:25","2025-12-10 11:54:25");
INSERT INTO payments VALUES("419","spr-20251210-115617","32","","396","","14","110","","0","Cash","","2025-12-10 11:56:17","2025-12-10 11:56:17");
INSERT INTO payments VALUES("420","spr-20251212-031129","32","","397","","4","3600","","1050","Cash","","2025-12-12 15:11:29","2025-12-12 15:12:33");
INSERT INTO payments VALUES("421","spr-20251212-031256","32","","397","","14","1050","","0","Cash","","2025-12-12 15:12:56","2025-12-12 15:12:56");
INSERT INTO payments VALUES("422","spr-20251212-031912","32","","355","","4","1100","","0","Upi","","2025-12-12 15:19:12","2025-12-12 15:19:12");
INSERT INTO payments VALUES("423","ppr-20251215-032114","29","46","","","4","26461.5","","0","Bank Transfer","","2025-12-15 15:21:14","2025-12-15 15:21:14");
INSERT INTO payments VALUES("424","spr-20251215-075919","32","","373","","14","5000","","0","Cash","","2025-12-15 19:59:19","2025-12-15 19:59:19");
INSERT INTO payments VALUES("425","spr-20251215-080018","32","","344","","4","4650","","0","Upi","","2025-12-15 20:00:18","2025-12-15 20:00:18");
INSERT INTO payments VALUES("426","spr-20251215-080823","32","","398","","4","1100","","0","Upi","","2025-12-15 20:08:23","2025-12-15 20:08:23");
INSERT INTO payments VALUES("427","spr-20251215-081335","32","","399","","14","450","","0","Cash","","2025-12-15 20:13:35","2025-12-15 20:13:35");
INSERT INTO payments VALUES("428","spr-20251215-082131","32","","400","","14","3000","","0","Cash","","2025-12-15 20:21:31","2025-12-15 20:21:31");
INSERT INTO payments VALUES("429","spr-20251215-082903","32","","401","","14","1400","","0","Cash","","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO payments VALUES("430","spr-20251218-112232","32","","402","","4","3000","","0","Upi","","2025-12-18 11:22:32","2025-12-18 11:22:32");
INSERT INTO payments VALUES("431","spr-20251218-113923","32","","403","","14","800","","0","Cash","","2025-12-18 11:39:23","2025-12-18 11:39:23");
INSERT INTO payments VALUES("432","spr-20251218-114234","32","","404","","4","300","","550","Upi","","2025-12-18 11:42:34","2025-12-18 11:42:34");
INSERT INTO payments VALUES("433","spr-20251218-115634","32","","406","","14","2500","","0","Cash","","2025-12-18 11:56:34","2025-12-18 11:56:34");
INSERT INTO payments VALUES("434","spr-20251218-122404","32","","407","","4","8250","","0","Upi","","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO payments VALUES("435","spr-20251218-122748","32","","408","","14","320","","0","Cash","","2025-12-18 12:27:48","2025-12-18 12:27:48");
INSERT INTO payments VALUES("436","spr-20251218-123353","32","","409","","14","900","","0","Cash","","2025-12-18 12:33:53","2025-12-18 12:33:53");
INSERT INTO payments VALUES("438","spr-20251218-123946","32","","411","","14","160","","0","Cash","","2025-12-18 12:39:46","2025-12-18 12:39:46");
INSERT INTO payments VALUES("439","spr-20251218-124735","32","","412","","14","7700","","0","Cash","","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO payments VALUES("440","spr-20251218-125114","32","","413","","14","1150","","0","Cash","","2025-12-18 12:51:14","2025-12-18 12:51:14");
INSERT INTO payments VALUES("441","spr-20251218-125937","32","","414","","14","8100","","0","Cash","","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO payments VALUES("442","spr-20251218-010419","32","","404","","14","500","","250","Cash","","2025-12-18 13:04:19","2025-12-18 13:04:19");
INSERT INTO payments VALUES("443","spr-20251218-012135","32","","415","","14","1595","","0","Cash","","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO payments VALUES("446","spr-20251218-014939","32","","418","","14","1950","","0","Cash","","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO payments VALUES("447","spr-20251218-020552","32","","395","","14","1080","","440","Cash","","2025-12-18 14:05:52","2025-12-18 14:05:52");
INSERT INTO payments VALUES("448","spr-20251218-020606","32","","395","","4","440","","0","Upi","","2025-12-18 14:06:06","2025-12-18 14:06:06");
INSERT INTO payments VALUES("449","spr-20251218-021048","32","","419","","14","120","","0","Cash","","2025-12-18 14:10:48","2025-12-18 14:10:48");
INSERT INTO payments VALUES("450","spr-20251218-023316","30","","420","","4","3850","","0","Upi","","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO payments VALUES("451","spr-20251219-083207","32","","421","","14","1000","","950","Cash","","2025-12-19 20:32:07","2025-12-19 20:32:07");
INSERT INTO payments VALUES("452","spr-20251220-030958","29","","421","","14","950","","0","Cash","","2025-12-20 15:09:58","2025-12-20 15:09:58");
INSERT INTO payments VALUES("453","spr-20251220-031049","29","","404","","4","250","","0","Upi","","2025-12-20 15:10:49","2025-12-20 15:10:49");
INSERT INTO payments VALUES("455","spr-20251220-032935","29","","423","","14","3900","","0","Cash","","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO payments VALUES("456","spr-20251220-074114","30","","425","","14","850","","0","Cash","","2025-12-20 19:41:14","2025-12-20 19:41:14");
INSERT INTO payments VALUES("457","spr-20251220-080056","30","","427","","14","650","","0","Cash","","2025-12-20 20:00:56","2025-12-20 20:00:56");
INSERT INTO payments VALUES("458","spr-20251222-062151","30","","428","","4","5300","","0","Upi","","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO payments VALUES("459","spr-20251222-081422","30","","424","","4","11490","","0","Upi","","2025-12-22 20:14:22","2025-12-22 20:14:22");
INSERT INTO payments VALUES("460","spr-20251222-082214","30","","431","","4","1800","","4000","Upi","","2025-12-22 20:22:14","2025-12-22 20:22:14");
INSERT INTO payments VALUES("461","spr-20251223-013704","30","","431","","14","150","","4000","Cash","","2025-12-23 13:37:04","2025-12-23 13:37:04");
INSERT INTO payments VALUES("462","spr-20251223-061604","30","","433","","14","5100","","0","Cash","","2025-12-23 18:16:04","2025-12-23 18:16:04");
INSERT INTO payments VALUES("463","spr-20251223-062226","30","","434","","4","6340","","0","Upi","","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO payments VALUES("464","spr-20251223-064637","30","","431","","14","4000","","0","Cash","","2025-12-23 18:46:37","2025-12-23 18:46:37");
INSERT INTO payments VALUES("465","spr-20251223-065450","30","","426","","14","3800","","0","Cash","","2025-12-23 18:54:50","2025-12-23 18:54:50");
INSERT INTO payments VALUES("466","spr-20251223-083630","30","","435","","4","6750","","0","Upi","","2025-12-23 20:36:30","2025-12-23 20:36:30");
INSERT INTO payments VALUES("467","spr-20251225-115945","30","","436","","14","510","","0","Cash","","2025-12-25 11:59:45","2025-12-25 11:59:45");
INSERT INTO payments VALUES("468","spr-20251225-120418","30","","437","","14","1250","","720","Cash","","2025-12-25 12:04:18","2025-12-25 12:04:18");
INSERT INTO payments VALUES("469","spr-20251225-120538","30","","437","","4","650","","0","Upi","","2025-12-25 12:05:38","2025-12-25 12:05:38");
INSERT INTO payments VALUES("470","ppr-20251225-051703","29","50","","","4","15260","","0","Bank Transfer","","2025-12-25 17:17:03","2025-12-25 17:17:03");
INSERT INTO payments VALUES("471","ppr-20251225-052014","29","51","","","4","1320","","0","Bank Transfer","","2025-12-25 17:20:14","2025-12-25 17:20:14");
INSERT INTO payments VALUES("472","spr-20251225-062947","30","","432","","4","1400","","0","Upi","","2025-12-25 18:29:47","2025-12-25 18:29:47");
INSERT INTO payments VALUES("473","ppr-20251225-063804","29","53","","","4","15183","","0","Cash","","2025-12-25 18:38:04","2025-12-25 18:38:04");
INSERT INTO payments VALUES("474","spr-20251225-074702","29","","440","","4","100","","0","Upi","","2025-12-25 19:47:02","2025-12-25 19:47:02");
INSERT INTO payments VALUES("475","spr-20251225-074940","29","","441","","14","50","","0","Cash","","2025-12-25 19:49:40","2025-12-25 19:49:40");
INSERT INTO payments VALUES("476","spr-20251229-062701","32","","444","","14","60","","0","Cash","","2025-12-29 18:27:01","2025-12-29 18:27:01");
INSERT INTO payments VALUES("477","spr-20251230-073237","30","","429","","14","4000","","6999.92","Cash","","2025-12-30 19:32:37","2025-12-30 19:32:37");
INSERT INTO payments VALUES("478","spr-20251230-073255","30","","429","","4","6999.92","","0","Upi","","2025-12-30 19:32:55","2025-12-30 19:32:55");
INSERT INTO payments VALUES("479","spr-20251231-011820","32","","439","","4","3050","","0","Upi","","2025-12-31 13:18:20","2025-12-31 13:18:20");
INSERT INTO payments VALUES("480","spr-20251231-013357","32","","405","","14","2000","","430","Cash","","2025-12-31 13:33:57","2025-12-31 13:33:57");
INSERT INTO payments VALUES("481","spr-20251231-013540","30","","442","","4","3100","","0","Upi","","2025-12-31 13:35:40","2025-12-31 13:35:40");
INSERT INTO payments VALUES("482","spr-20251231-013926","32","","394","","4","500","","0","Upi","","2025-12-31 13:39:26","2025-12-31 13:39:26");
INSERT INTO payments VALUES("483","spr-20251231-032744","32","","446","","4","950","","0","Upi","","2025-12-31 15:27:44","2025-12-31 15:27:44");
INSERT INTO payments VALUES("484","spr-20251231-042538","32","","448","","14","2450","","0","Cash","","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO payments VALUES("485","spr-20260101-111706","30","","438","","4","2040","","0","Upi","","2026-01-01 11:17:06","2026-01-01 11:17:06");
INSERT INTO payments VALUES("486","spr-20260102-070637","32","","449","","15","500","","7600","Cash","","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO payments VALUES("487","spr-20260102-070955","32","","450","","15","1050","","0","Cash","","2026-01-02 19:09:55","2026-01-02 19:09:55");
INSERT INTO payments VALUES("489","spr-20260103-070659","30","","452","","15","1870","","1110","Cash","","2026-01-03 19:06:59","2026-01-03 19:06:59");
INSERT INTO payments VALUES("490","spr-20260103-070737","30","","452","","4","1110","","0","Upi","","2026-01-03 19:07:37","2026-01-03 19:07:37");
INSERT INTO payments VALUES("491","spr-20260103-071030","30","","453","","15","2880","","0","Cash","","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO payments VALUES("492","spr-20260105-015355","32","","443","","4","5880","","0","Upi","","2026-01-05 13:53:55","2026-01-05 13:53:55");
INSERT INTO payments VALUES("493","spr-20260105-015752","32","","454","","15","70","","0","Cash","","2026-01-05 13:57:52","2026-01-05 13:57:52");
INSERT INTO payments VALUES("494","spr-20260105-071620","32","","445","","4","1000","","920","Upi","","2026-01-05 19:16:20","2026-01-05 19:16:20");
INSERT INTO payments VALUES("495","spr-20260106-040729","32","","456","","15","2500","","0","Cash","","2026-01-06 16:07:29","2026-01-06 16:07:29");
INSERT INTO payments VALUES("496","spr-20260107-022206","32","","457","","15","4500","","0","Cash","","2026-01-07 14:22:06","2026-01-07 14:22:06");
INSERT INTO payments VALUES("497","spr-20260109-011128","30","","458","","4","8000","","0","Upi","","2026-01-09 13:11:28","2026-01-09 13:11:28");
INSERT INTO payments VALUES("498","spr-20260111-014448","30","","460","","15","1450","","100","Cash","","2026-01-11 13:44:48","2026-01-11 13:44:48");
INSERT INTO payments VALUES("499","spr-20260111-014459","30","","460","","4","100","","0","Upi","","2026-01-11 13:44:59","2026-01-11 13:44:59");
INSERT INTO payments VALUES("500","spr-20260111-021125","30","","463","","4","1500","","1940","Upi","","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO payments VALUES("501","spr-20260111-021222","30","","463","","15","1940","","0","Cash","","2026-01-11 14:12:22","2026-01-11 14:12:22");
INSERT INTO payments VALUES("502","spr-20260111-022353","30","","464","","4","3000","","10500","Upi","","2026-01-11 14:23:53","2026-01-11 14:23:53");
INSERT INTO payments VALUES("503","spr-20260111-024959","30","","470","","15","7185","","3000","Cash","","2026-01-11 14:49:59","2026-01-11 14:49:59");
INSERT INTO payments VALUES("504","spr-20260111-025007","30","","470","","15","3000","","0","Cash","","2026-01-11 14:50:07","2026-01-11 14:50:07");
INSERT INTO payments VALUES("505","spr-20260111-025223","30","","471","","4","1300","","0","Upi","","2026-01-11 14:52:23","2026-01-11 14:52:23");
INSERT INTO payments VALUES("506","spr-20260111-025536","30","","472","","4","3500","","0","Upi","","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO payments VALUES("507","spr-20260111-025657","30","","473","","4","1400","","0","Upi","","2026-01-11 14:56:57","2026-01-11 14:56:57");
INSERT INTO payments VALUES("508","spr-20260111-030754","30","","474","","4","5000","","1000","Upi","","2026-01-11 15:07:54","2026-01-11 15:07:54");
INSERT INTO payments VALUES("509","spr-20260111-031522","30","","476","","4","950","","0","Upi","","2026-01-11 15:15:22","2026-01-11 15:15:22");
INSERT INTO payments VALUES("510","spr-20260111-034014","30","","478","","4","300","","0","Upi","","2026-01-11 15:40:14","2026-01-11 15:40:14");
INSERT INTO payments VALUES("511","spr-20260111-034337","30","","479","","4","6500","","0","Upi","","2026-01-11 15:43:37","2026-01-11 15:43:37");
INSERT INTO payments VALUES("512","spr-20260111-034640","30","","480","","15","6800","","0","Cash","","2026-01-11 15:46:40","2026-01-11 15:46:40");
INSERT INTO payments VALUES("513","spr-20260111-035404","1","","481","","4","4000","","2700","Upi","","2026-01-11 15:54:04","2026-01-11 15:54:04");
INSERT INTO payments VALUES("514","spr-20260111-035419","1","","481","","15","2700","","0","Cash","","2026-01-11 15:54:19","2026-01-11 15:54:19");
INSERT INTO payments VALUES("515","spr-20260111-040801","30","","482","","15","1000","","14950","Cash","","2026-01-11 16:08:01","2026-01-11 16:08:01");
INSERT INTO payments VALUES("516","spr-20260111-041228","30","","459","","15","5390","","0","Cash","","2026-01-11 16:12:28","2026-01-11 16:12:28");
INSERT INTO payments VALUES("517","spr-20260111-042144","30","","483","","4","5700","","0","Upi","","2026-01-11 16:21:44","2026-01-11 16:21:44");
INSERT INTO payments VALUES("518","spr-20260111-042758","30","","486","","15","3500","","0","Cash","","2026-01-11 16:27:58","2026-01-11 16:27:58");
INSERT INTO payments VALUES("519","spr-20260111-043114","30","","487","","15","4500","","0","Cash","","2026-01-11 16:31:14","2026-01-11 16:31:14");
INSERT INTO payments VALUES("520","spr-20260111-043715","1","","488","","15","2500","","0","Cash","","2026-01-11 16:37:15","2026-01-11 16:37:15");
INSERT INTO payments VALUES("521","spr-20260111-044042","1","","430","","14","2700","","0","Cash","","2026-01-11 16:40:42","2026-01-11 16:40:42");
INSERT INTO payments VALUES("522","spr-20260112-032018","30","","489","","15","1200","","0","Cash","","2026-01-12 15:20:18","2026-01-12 15:20:18");
INSERT INTO payments VALUES("523","spr-20260112-032143","30","","490","","15","3300","","0","Cash","","2026-01-12 15:21:43","2026-01-12 15:21:43");
INSERT INTO payments VALUES("525","spr-20260112-054743","30","","464","","4","200","","0","Cash","","2026-01-12 17:47:43","2026-01-12 17:56:23");
INSERT INTO payments VALUES("526","spr-20260112-055327","30","","464","","15","5500","","5000","Cash","","2026-01-12 17:53:27","2026-01-12 17:53:27");
INSERT INTO payments VALUES("527","spr-20260112-055341","30","","464","","4","5000","","0","Upi","","2026-01-12 17:53:41","2026-01-12 17:53:41");
INSERT INTO payments VALUES("528","spr-20260112-061346","30","","388","","4","2500","","3000","Upi","","2026-01-12 18:13:46","2026-01-12 18:13:46");
INSERT INTO payments VALUES("529","spr-20260112-062142","30","","477","","15","5000","","10550","Cash","","2026-01-12 18:21:42","2026-01-12 18:21:42");



CREATE TABLE `payrolls` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` double NOT NULL,
  `paying_method` varchar(191) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `permissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `guard_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO permissions VALUES("4","products-edit","web","2018-06-03 01:00:09","2018-06-03 01:00:09");
INSERT INTO permissions VALUES("5","products-delete","web","2018-06-03 22:54:22","2018-06-03 22:54:22");
INSERT INTO permissions VALUES("6","products-add","web","2018-06-04 00:34:14","2018-06-04 00:34:14");
INSERT INTO permissions VALUES("7","products-index","web","2018-06-04 03:34:27","2018-06-04 03:34:27");
INSERT INTO permissions VALUES("8","purchases-index","web","2018-06-04 08:03:19","2018-06-04 08:03:19");
INSERT INTO permissions VALUES("9","purchases-add","web","2018-06-04 08:12:25","2018-06-04 08:12:25");
INSERT INTO permissions VALUES("10","purchases-edit","web","2018-06-04 09:47:36","2018-06-04 09:47:36");
INSERT INTO permissions VALUES("11","purchases-delete","web","2018-06-04 09:47:36","2018-06-04 09:47:36");
INSERT INTO permissions VALUES("12","sales-index","web","2018-06-04 10:49:08","2018-06-04 10:49:08");
INSERT INTO permissions VALUES("13","sales-add","web","2018-06-04 10:49:52","2018-06-04 10:49:52");
INSERT INTO permissions VALUES("14","sales-edit","web","2018-06-04 10:49:52","2018-06-04 10:49:52");
INSERT INTO permissions VALUES("15","sales-delete","web","2018-06-04 10:49:53","2018-06-04 10:49:53");
INSERT INTO permissions VALUES("16","quotes-index","web","2018-06-04 22:05:10","2018-06-04 22:05:10");
INSERT INTO permissions VALUES("17","quotes-add","web","2018-06-04 22:05:10","2018-06-04 22:05:10");
INSERT INTO permissions VALUES("18","quotes-edit","web","2018-06-04 22:05:10","2018-06-04 22:05:10");
INSERT INTO permissions VALUES("19","quotes-delete","web","2018-06-04 22:05:10","2018-06-04 22:05:10");
INSERT INTO permissions VALUES("20","transfers-index","web","2018-06-04 22:30:03","2018-06-04 22:30:03");
INSERT INTO permissions VALUES("21","transfers-add","web","2018-06-04 22:30:03","2018-06-04 22:30:03");
INSERT INTO permissions VALUES("22","transfers-edit","web","2018-06-04 22:30:03","2018-06-04 22:30:03");
INSERT INTO permissions VALUES("23","transfers-delete","web","2018-06-04 22:30:03","2018-06-04 22:30:03");
INSERT INTO permissions VALUES("24","returns-index","web","2018-06-04 22:50:24","2018-06-04 22:50:24");
INSERT INTO permissions VALUES("25","returns-add","web","2018-06-04 22:50:24","2018-06-04 22:50:24");
INSERT INTO permissions VALUES("26","returns-edit","web","2018-06-04 22:50:25","2018-06-04 22:50:25");
INSERT INTO permissions VALUES("27","returns-delete","web","2018-06-04 22:50:25","2018-06-04 22:50:25");
INSERT INTO permissions VALUES("28","customers-index","web","2018-06-04 23:15:54","2018-06-04 23:15:54");
INSERT INTO permissions VALUES("29","customers-add","web","2018-06-04 23:15:55","2018-06-04 23:15:55");
INSERT INTO permissions VALUES("30","customers-edit","web","2018-06-04 23:15:55","2018-06-04 23:15:55");
INSERT INTO permissions VALUES("31","customers-delete","web","2018-06-04 23:15:55","2018-06-04 23:15:55");
INSERT INTO permissions VALUES("32","suppliers-index","web","2018-06-04 23:40:12","2018-06-04 23:40:12");
INSERT INTO permissions VALUES("33","suppliers-add","web","2018-06-04 23:40:12","2018-06-04 23:40:12");
INSERT INTO permissions VALUES("34","suppliers-edit","web","2018-06-04 23:40:12","2018-06-04 23:40:12");
INSERT INTO permissions VALUES("35","suppliers-delete","web","2018-06-04 23:40:12","2018-06-04 23:40:12");
INSERT INTO permissions VALUES("36","product-report","web","2018-06-24 23:05:33","2018-06-24 23:05:33");
INSERT INTO permissions VALUES("37","purchase-report","web","2018-06-24 23:24:56","2018-06-24 23:24:56");
INSERT INTO permissions VALUES("38","sale-report","web","2018-06-24 23:33:13","2018-06-24 23:33:13");
INSERT INTO permissions VALUES("39","customer-report","web","2018-06-24 23:36:51","2018-06-24 23:36:51");
INSERT INTO permissions VALUES("40","due-report","web","2018-06-24 23:39:52","2018-06-24 23:39:52");
INSERT INTO permissions VALUES("41","users-index","web","2018-06-25 00:00:10","2018-06-25 00:00:10");
INSERT INTO permissions VALUES("42","users-add","web","2018-06-25 00:00:10","2018-06-25 00:00:10");
INSERT INTO permissions VALUES("43","users-edit","web","2018-06-25 00:01:30","2018-06-25 00:01:30");
INSERT INTO permissions VALUES("44","users-delete","web","2018-06-25 00:01:30","2018-06-25 00:01:30");
INSERT INTO permissions VALUES("45","profit-loss","web","2018-07-14 21:50:05","2018-07-14 21:50:05");
INSERT INTO permissions VALUES("46","best-seller","web","2018-07-14 22:01:38","2018-07-14 22:01:38");
INSERT INTO permissions VALUES("47","daily-sale","web","2018-07-14 22:24:21","2018-07-14 22:24:21");
INSERT INTO permissions VALUES("48","monthly-sale","web","2018-07-14 22:30:41","2018-07-14 22:30:41");
INSERT INTO permissions VALUES("49","daily-purchase","web","2018-07-14 22:36:46","2018-07-14 22:36:46");
INSERT INTO permissions VALUES("50","monthly-purchase","web","2018-07-14 22:48:17","2018-07-14 22:48:17");
INSERT INTO permissions VALUES("51","payment-report","web","2018-07-14 23:10:41","2018-07-14 23:10:41");
INSERT INTO permissions VALUES("52","warehouse-stock-report","web","2018-07-14 23:16:55","2018-07-14 23:16:55");
INSERT INTO permissions VALUES("53","product-qty-alert","web","2018-07-14 23:33:21","2018-07-14 23:33:21");
INSERT INTO permissions VALUES("54","supplier-report","web","2018-07-30 03:00:01","2018-07-30 03:00:01");
INSERT INTO permissions VALUES("55","expenses-index","web","2018-09-05 01:07:10","2018-09-05 01:07:10");
INSERT INTO permissions VALUES("56","expenses-add","web","2018-09-05 01:07:10","2018-09-05 01:07:10");
INSERT INTO permissions VALUES("57","expenses-edit","web","2018-09-05 01:07:10","2018-09-05 01:07:10");
INSERT INTO permissions VALUES("58","expenses-delete","web","2018-09-05 01:07:11","2018-09-05 01:07:11");
INSERT INTO permissions VALUES("59","general_setting","web","2018-10-19 23:10:04","2018-10-19 23:10:04");
INSERT INTO permissions VALUES("60","mail_setting","web","2018-10-19 23:10:04","2018-10-19 23:10:04");
INSERT INTO permissions VALUES("61","pos_setting","web","2018-10-19 23:10:04","2018-10-19 23:10:04");
INSERT INTO permissions VALUES("62","hrm_setting","web","2019-01-02 10:30:23","2019-01-02 10:30:23");
INSERT INTO permissions VALUES("63","purchase-return-index","web","2019-01-02 21:45:14","2019-01-02 21:45:14");
INSERT INTO permissions VALUES("64","purchase-return-add","web","2019-01-02 21:45:14","2019-01-02 21:45:14");
INSERT INTO permissions VALUES("65","purchase-return-edit","web","2019-01-02 21:45:14","2019-01-02 21:45:14");
INSERT INTO permissions VALUES("66","purchase-return-delete","web","2019-01-02 21:45:14","2019-01-02 21:45:14");
INSERT INTO permissions VALUES("67","account-index","web","2019-01-02 22:06:13","2019-01-02 22:06:13");
INSERT INTO permissions VALUES("68","balance-sheet","web","2019-01-02 22:06:14","2019-01-02 22:06:14");
INSERT INTO permissions VALUES("69","account-statement","web","2019-01-02 22:06:14","2019-01-02 22:06:14");
INSERT INTO permissions VALUES("70","department","web","2019-01-02 22:30:01","2019-01-02 22:30:01");
INSERT INTO permissions VALUES("71","attendance","web","2019-01-02 22:30:01","2019-01-02 22:30:01");
INSERT INTO permissions VALUES("72","payroll","web","2019-01-02 22:30:01","2019-01-02 22:30:01");
INSERT INTO permissions VALUES("73","employees-index","web","2019-01-02 22:52:19","2019-01-02 22:52:19");
INSERT INTO permissions VALUES("74","employees-add","web","2019-01-02 22:52:19","2019-01-02 22:52:19");
INSERT INTO permissions VALUES("75","employees-edit","web","2019-01-02 22:52:19","2019-01-02 22:52:19");
INSERT INTO permissions VALUES("76","employees-delete","web","2019-01-02 22:52:19","2019-01-02 22:52:19");
INSERT INTO permissions VALUES("77","user-report","web","2019-01-16 06:48:18","2019-01-16 06:48:18");
INSERT INTO permissions VALUES("78","stock_count","web","2019-02-17 10:32:01","2019-02-17 10:32:01");
INSERT INTO permissions VALUES("79","adjustment","web","2019-02-17 10:32:02","2019-02-17 10:32:02");
INSERT INTO permissions VALUES("80","sms_setting","web","2019-02-22 05:18:03","2019-02-22 05:18:03");
INSERT INTO permissions VALUES("81","create_sms","web","2019-02-22 05:18:03","2019-02-22 05:18:03");
INSERT INTO permissions VALUES("82","print_barcode","web","2019-03-07 05:02:19","2019-03-07 05:02:19");
INSERT INTO permissions VALUES("83","empty_database","web","2019-03-07 05:02:19","2019-03-07 05:02:19");
INSERT INTO permissions VALUES("84","customer_group","web","2019-03-07 05:37:15","2019-03-07 05:37:15");
INSERT INTO permissions VALUES("85","unit","web","2019-03-07 05:37:15","2019-03-07 05:37:15");
INSERT INTO permissions VALUES("86","tax","web","2019-03-07 05:37:15","2019-03-07 05:37:15");
INSERT INTO permissions VALUES("87","gift_card","web","2019-03-07 06:29:38","2019-03-07 06:29:38");
INSERT INTO permissions VALUES("88","coupon","web","2019-03-07 06:29:38","2019-03-07 06:29:38");
INSERT INTO permissions VALUES("89","holiday","web","2019-10-19 08:57:15","2019-10-19 08:57:15");
INSERT INTO permissions VALUES("90","warehouse-report","web","2019-10-22 06:00:23","2019-10-22 06:00:23");
INSERT INTO permissions VALUES("91","warehouse","web","2020-02-26 06:47:32","2020-02-26 06:47:32");
INSERT INTO permissions VALUES("92","brand","web","2020-02-26 06:59:59","2020-02-26 06:59:59");
INSERT INTO permissions VALUES("93","billers-index","web","2020-02-26 07:11:15","2020-02-26 07:11:15");
INSERT INTO permissions VALUES("94","billers-add","web","2020-02-26 07:11:15","2020-02-26 07:11:15");
INSERT INTO permissions VALUES("95","billers-edit","web","2020-02-26 07:11:15","2020-02-26 07:11:15");
INSERT INTO permissions VALUES("96","billers-delete","web","2020-02-26 07:11:15","2020-02-26 07:11:15");
INSERT INTO permissions VALUES("97","money-transfer","web","2020-03-02 05:41:48","2020-03-02 05:41:48");
INSERT INTO permissions VALUES("98","category","web","2020-07-13 12:13:16","2020-07-13 12:13:16");
INSERT INTO permissions VALUES("99","delivery","web","2020-07-13 12:13:16","2020-07-13 12:13:16");
INSERT INTO permissions VALUES("100","send_notification","web","2020-10-31 06:21:31","2020-10-31 06:21:31");
INSERT INTO permissions VALUES("101","today_sale","web","2020-10-31 06:57:04","2020-10-31 06:57:04");
INSERT INTO permissions VALUES("102","today_profit","web","2020-10-31 06:57:04","2020-10-31 06:57:04");
INSERT INTO permissions VALUES("103","currency","web","2020-11-09 00:23:11","2020-11-09 00:23:11");
INSERT INTO permissions VALUES("104","backup_database","web","2020-11-15 00:16:55","2020-11-15 00:16:55");
INSERT INTO permissions VALUES("105","reward_point_setting","web","2021-06-27 04:34:42","2021-06-27 04:34:42");
INSERT INTO permissions VALUES("106","sale-report-ca","web","2025-07-31 20:05:18","2025-07-31 20:05:18");
INSERT INTO permissions VALUES("107","sale-report-summary","web","2025-07-31 20:05:18","2025-07-31 20:05:18");



CREATE TABLE `pos_setting` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `biller_id` int(11) NOT NULL,
  `product_number` int(11) NOT NULL,
  `keybord_active` tinyint(1) NOT NULL,
  `stripe_public_key` varchar(191) DEFAULT NULL,
  `stripe_secret_key` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `pos_setting_id_unique` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO pos_setting VALUES("1","3","1","1","5","0","pk_test_ITN7KOYiIsHSCQ0UMRcgaYUB","sk_test_TtQQaawhEYRwa3mU9CzttrEy","2018-09-02 03:17:04","2025-10-20 16:17:24");



CREATE TABLE `product_adjustments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `adjustment_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `qty` double NOT NULL,
  `action` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `product_batches` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `batch_no` varchar(191) NOT NULL,
  `expired_date` date NOT NULL,
  `qty` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `product_purchases` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `purchase_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `imei_number` text DEFAULT NULL,
  `qty` double NOT NULL,
  `recieved` double NOT NULL,
  `purchase_unit_id` int(11) NOT NULL,
  `net_unit_cost` double NOT NULL,
  `discount` double NOT NULL,
  `tax_rate` double NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1680 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO product_purchases VALUES("194","6","262","","","","7","7","1","1050","0","12","882","8232","2025-04-01 18:51:39","2025-04-01 18:51:39");
INSERT INTO product_purchases VALUES("195","6","260","","","","8","8","1","1050","0","12","1008","9408","2025-04-01 18:51:39","2025-04-01 18:51:39");
INSERT INTO product_purchases VALUES("196","6","261","","","","7","7","1","800","0","12","672","6272","2025-04-01 18:51:39","2025-04-01 18:51:39");
INSERT INTO product_purchases VALUES("197","6","259","","","","5","5","1","1500","0","12","900","8400","2025-04-01 18:51:39","2025-04-01 18:51:39");
INSERT INTO product_purchases VALUES("198","6","258","","","","10","10","1","2000","0","12","2400","22400","2025-04-01 18:51:39","2025-04-01 18:51:39");
INSERT INTO product_purchases VALUES("426","5","282","","","","23","23","1","10","0","12","27.6","257.6","2025-04-03 18:55:41","2025-04-03 18:55:41");
INSERT INTO product_purchases VALUES("427","5","285","","","","15","15","1","1054.5","0","12","1898.1","17715.6","2025-04-03 18:55:41","2025-04-03 18:55:41");
INSERT INTO product_purchases VALUES("454","8","282","","","","204","204","1","10","0","12","244.8","2284.8","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("455","8","278","","","","2","2","1","4875","0","12","1170","10920","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("456","8","279","","","","2","2","1","4150","0","12","996","9296","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("457","8","280","","","","2","2","1","2894","0","12","694.56","6482.56","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("458","8","277","","","","2","2","1","1419","0","12","340.56","3178.56","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("459","8","276","","","","2","2","1","1188","0","12","285.12","2661.12","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("460","8","275","","","","1","1","1","2820","0","12","338.4","3158.4","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("461","8","274","","","","1","1","1","2120","0","12","254.4","2374.4","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("462","8","273","","","","1","1","1","1620","0","12","194.4","1814.4","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("463","8","272","","","","1","1","1","2920","0","12","350.4","3270.4","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("464","8","271","","","","1","1","1","2190","0","12","262.8","2452.8","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("465","8","270","","","","1","1","1","1670","0","12","200.4","1870.4","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("466","8","269","","","","1","1","1","6200","0","12","744","6944","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("467","8","268","","","","1","1","1","4800","0","12","576","5376","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("468","8","267","","","","1","1","1","3575","0","12","429","4004","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("469","8","266","","","","1","1","1","2815","0","12","337.8","3152.8","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("470","8","265","","","","1","1","1","2540","0","12","304.8","2844.8","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_purchases VALUES("485","10","283","","","","550","550","1","10","0","18","990","6490","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("486","10","186","","","","4","4","1","573.75","0","12","275.4","2570.4","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("487","10","185","","","","6","6","1","423.75","0","12","305.1","2847.6","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("488","10","184","","","","6","6","1","333.75","0","12","240.3","2242.8","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("489","10","183","","","","6","6","1","746.25","0","12","537.3","5014.8","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("490","10","182","","","","3","3","1","1383.75","0","12","498.15","4649.4","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("491","10","181","","","","3","3","1","1083.75","0","12","390.15","3641.4","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("492","10","180","","","","3","3","1","892.5","0","12","321.3","2998.8","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("493","10","179","","","","3","3","1","633.75","0","12","228.15","2129.4","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("494","10","178","","","","2","2","1","2756.25","0","12","661.5","6174","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("495","10","177","","","","2","2","1","2171.25","0","12","521.1","4863.6","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("496","10","176","","","","2","2","1","1721.25","0","12","413.1","3855.6","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("497","10","175","","","","2","2","1","2756.25","0","12","661.5","6174","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("498","10","174","","","","2","2","1","2173.5","0","12","521.64","4868.64","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("499","10","173","","","","2","2","1","1721.25","0","12","413.1","3855.6","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("500","10","172","","","","2","2","1","2242.5","0","12","538.2","5023.2","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("501","10","171","","","","2","2","1","1758.75","0","12","422.1","3939.6","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("502","10","170","","","","2","2","1","1338.75","0","12","321.3","2998.8","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("503","10","169","","","","2","2","1","1087.5","0","12","261","2436","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("504","10","168","","","","2","2","1","2242.5","0","12","538.2","5023.2","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("505","10","167","","","","2","2","1","1758.75","0","12","422.1","3939.6","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("506","10","166","","","","2","2","1","1338.75","0","12","321.3","2998.8","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("507","10","165","","","","2","2","1","1087.5","0","12","261","2436","2025-04-04 19:37:33","2025-04-04 19:37:33");
INSERT INTO product_purchases VALUES("508","11","283","","","","935","935","1","10","0","18","1683","11033","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("509","11","142","","","","10","10","1","121.5","0","18","218.7","1433.7","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("510","11","141","","","","10","10","1","85.5","0","18","153.9","1008.9","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("511","11","140","","","","6","6","1","633.75","0","12","456.3","4258.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("512","11","139","","","","6","6","1","450","0","12","324","3024","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("513","11","138","","","","5","5","1","510","0","18","459","3009","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("514","11","137","","","","6","6","1","420","0","18","453.6","2973.6","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("515","11","136","","","","6","6","1","326.25","0","18","352.35","2309.88","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("516","11","135","","","","6","6","1","228.75","0","18","247.05","1619.58","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("517","11","134","","","","30","30","1","71.25","0","18","384.77","2522.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("518","11","133","","","","30","30","1","56.25","0","18","303.77","1991.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("519","11","132","","","","10","10","1","121.5","0","18","218.7","1433.7","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("520","11","131","","","","10","10","1","85.5","0","18","153.9","1008.9","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("521","11","43","","","","3","3","1","1383.75","0","12","498.15","4649.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("522","11","42","","","","3","3","1","1083.75","0","12","390.15","3641.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("523","11","40","","","","3","3","1","892.5","0","12","321.3","2998.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("524","11","39","","","","3","3","1","633.75","0","12","228.15","2129.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("525","11","130","","","","1","1","1","4038.75","0","12","484.65","4523.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("526","11","129","","","","1","1","1","2996.25","0","12","359.55","3355.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("527","11","128","","","","1","1","1","2471.25","0","12","296.55","2767.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("528","11","127","","","","1","1","1","2992.5","0","12","359.1","3351.6","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("529","11","126","","","","1","1","1","2542.5","0","12","305.1","2847.6","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("530","11","125","","","","1","1","1","1938.75","0","12","232.65","2171.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("531","11","124","","","","1","1","1","1841.25","0","12","220.95","2062.2","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("532","11","123","","","","1","1","1","1605","0","12","192.6","1797.6","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("533","11","122","","","","1","1","1","1395","0","12","167.4","1562.4","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("534","11","121","","","","1","1","1","3300","0","12","396","3696","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("535","11","120","","","","1","1","1","2700","0","12","324","3024","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("536","11","119","","","","1","1","1","2212.5","0","12","265.5","2478","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("537","11","118","","","","1","1","1","1837.5","0","12","220.5","2058","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("538","11","117","","","","2","2","1","3300","0","12","792","7392","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("539","11","116","","","","2","2","1","2700","0","12","648","6048","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("540","11","115","","","","2","2","1","2212.5","0","12","531","4956","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("541","11","114","","","","2","2","1","1837.5","0","12","441","4116","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("542","11","113","","","","2","2","1","3300","0","12","792","7392","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("543","11","111","","","","2","2","1","2700","0","12","648","6048","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("544","11","68","","","","2","2","1","2212.5","0","12","531","4956","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("545","11","65","","","","2","2","1","1837.5","0","12","441","4116","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("546","11","63","","","","1","1","1","2171.25","0","12","260.55","2431.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("547","11","61","","","","1","1","1","1721.25","0","12","206.55","1927.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("548","11","59","","","","1","1","1","1271.25","0","12","152.55","1423.8","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("549","11","57","","","","2","2","1","971.25","0","12","233.1","2175.6","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("550","11","55","","","","2","2","1","806.25","0","12","193.5","1806","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("551","11","53","","","","2","2","1","596.25","0","12","143.1","1335.6","2025-04-04 19:48:52","2025-04-04 19:48:52");
INSERT INTO product_purchases VALUES("552","12","283","","","","880","880","1","10","0","18","1584","10384","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("553","12","75","","","","12","12","1","261","0","18","563.76","3695.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("554","12","74","","","","12","12","1","191.25","0","18","413.11","2708.16","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("555","12","110","","","","12","12","1","221.25","0","18","477.91","3132.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("556","12","109","","","","12","12","1","183.75","0","18","396.91","2601.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("557","12","108","","","","12","12","1","123.75","0","18","267.31","1752.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("558","12","107","","","","6","6","1","127.5","0","18","137.7","902.7","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("559","12","106","","","","6","6","1","93.75","0","18","101.25","663.78","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("560","12","105","","","","6","6","1","73.5","0","18","79.38","520.38","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("561","12","104","","","","12","12","1","108.75","0","18","234.91","1539.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("562","12","103","","","","12","12","1","91.5","0","18","197.64","1295.64","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("563","12","102","","","","12","12","1","71.25","0","18","153.91","1008.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("564","12","101","","","","12","12","1","108.75","0","18","234.91","1539.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("565","12","100","","","","12","12","1","91.5","0","18","197.64","1295.64","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("566","12","99","","","","12","12","1","71.25","0","18","153.91","1008.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("567","12","98","","","","24","24","1","86.25","0","18","372.62","2442.72","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("568","12","97","","","","24","24","1","66","0","18","285.12","1869.12","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("569","12","96","","","","12","12","1","105","0","18","226.8","1486.8","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("570","12","95","","","","12","12","1","90","0","18","194.4","1274.4","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("571","12","94","","","","12","12","1","67.5","0","18","145.8","955.8","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("572","12","93","","","","12","12","1","101.25","0","18","218.71","1433.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("573","12","92","","","","12","12","1","86.25","0","18","186.31","1221.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("574","12","91","","","","12","12","1","66","0","18","142.56","934.56","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("575","12","90","","","","12","12","1","123.75","0","18","267.31","1752.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("576","12","89","","","","12","12","1","101.25","0","18","218.71","1433.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("577","12","88","","","","12","12","1","82.5","0","18","178.2","1168.2","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("578","12","87","","","","12","12","1","120","0","18","259.2","1699.2","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("579","12","86","","","","12","12","1","101.25","0","18","218.71","1433.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("580","12","85","","","","12","12","1","74.25","0","18","160.39","1051.44","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("581","12","84","","","","60","60","1","40.5","0","18","437.4","2867.4","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("582","12","83","","","","60","60","1","43.5","0","18","469.8","3079.8","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("583","12","82","","","","12","12","1","88.5","0","18","191.16","1253.16","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("584","12","81","","","","12","12","1","73.5","0","18","158.76","1040.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("585","12","80","","","","12","12","1","59.25","0","18","127.99","839.04","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("586","12","79","","","","6","6","1","217.5","0","18","234.9","1539.9","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("587","12","78","","","","6","6","1","146.25","0","18","157.95","1035.48","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("588","12","77","","","","6","6","1","116.25","0","18","125.55","823.08","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("589","12","76","","","","6","6","1","213.75","0","18","230.85","1513.38","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("590","12","73","","","","6","6","1","146.25","0","18","157.95","1035.48","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("591","12","71","","","","6","6","1","111","0","18","119.88","785.88","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("592","12","70","","","","12","12","1","146.25","0","18","315.91","2070.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("593","12","69","","","","12","12","1","93.75","0","18","202.51","1327.56","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("594","12","67","","","","12","12","1","78.75","0","18","170.11","1115.16","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("595","12","66","","","","12","12","1","48.75","0","18","105.31","690.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("596","12","64","","","","12","12","1","141.75","0","18","306.19","2007.24","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("597","12","62","","","","12","12","1","101.25","0","18","218.71","1433.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("598","12","60","","","","12","12","1","74.25","0","18","160.39","1051.44","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("599","12","58","","","","4","4","1","760.75","0","18","547.74","3590.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("600","12","56","","","","4","4","1","590.75","0","18","425.34","2788.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("601","12","54","","","","4","4","1","420.75","0","18","302.94","1985.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("602","12","52","","","","4","4","1","803.25","0","18","578.34","3791.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("603","12","51","","","","4","4","1","633.25","0","18","455.94","2988.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("604","12","50","","","","4","4","1","463.25","0","18","333.54","2186.56","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("605","12","49","","","","4","4","1","760.75","0","18","547.74","3590.76","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("606","12","48","","","","4","4","1","590.75","0","18","425.34","2788.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("607","12","47","","","","4","4","1","420.75","0","18","302.94","1985.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("608","12","46","","","","4","4","1","803.25","0","18","578.34","3791.36","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("609","12","45","","","","4","4","1","633.25","0","18","455.94","2988.96","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("610","12","44","","","","4","4","1","463.25","0","18","333.54","2186.56","2025-04-05 14:30:03","2025-04-05 14:30:03");
INSERT INTO product_purchases VALUES("611","12","43","","","","1","1","1","1383.75","0","12","166.05","1549.8","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("612","12","42","","","","1","1","1","1083.75","0","12","130.05","1213.8","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("613","12","40","","","","1","1","1","892.5","0","12","107.1","999.6","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("614","12","39","","","","1","1","1","633.75","0","12","76.05","709.8","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("615","12","41","","","","1","1","1","1383.75","0","12","166.05","1549.8","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("616","12","38","","","","1","1","1","1083.75","0","12","130.05","1213.8","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("617","12","37","","","","1","1","1","892.5","0","12","107.1","999.6","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("618","12","36","","","","1","1","1","633.75","0","12","76.05","709.8","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("619","12","35","","","","1","1","1","2992.5","0","12","359.1","3351.6","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("620","12","34","","","","1","1","1","2542.5","0","12","305.1","2847.6","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("621","12","33","","","","1","1","1","1938.75","0","12","232.65","2171.4","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("622","12","32","","","","1","1","1","2767.5","0","12","332.1","3099.6","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("623","12","31","","","","1","1","1","2385","0","12","286.2","2671.2","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("624","12","30","","","","1","1","1","1987.5","0","12","238.5","2226","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("625","12","29","","","","1","1","1","2767.5","0","12","332.1","3099.6","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("626","12","28","","","","1","1","1","2385","0","12","286.2","2671.2","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("627","12","27","","","","1","1","1","1987.5","0","12","238.5","2226","2025-04-05 14:30:04","2025-04-05 14:30:04");
INSERT INTO product_purchases VALUES("676","16","242","","","","5","5","1","550","0","12","330","3080","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("677","16","203","","","","1","1","1","3500","0","12","420","3920","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("678","16","202","","","","1","1","1","3000","0","12","360","3360","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("679","16","201","","","","1","1","1","188","0","12","22.56","210.56","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("680","16","200","","","","1","1","1","5250","0","12","630","5880","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("681","16","199","","","","1","1","1","3375","0","12","405","3780","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("682","16","198","","","","1","1","1","2625","0","12","315","2940","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("683","16","264","","","","2","2","1","1950","0","12","468","4368","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("684","16","263","","","","2","2","1","850","0","12","204","1904","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("685","16","195","","","","2","2","1","3200","0","12","768","7168","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("686","16","194","","","","6","6","1","1890","0","12","1360.8","12700.8","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("687","16","193","","","","2","2","1","1990","0","12","477.6","4457.6","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("688","16","192","","","","1","1","1","1350","0","12","162","1512","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("689","16","191","","","","3","3","1","850","0","12","306","2856","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("690","16","190","","","","50","50","1","60","0","12","360","3360","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("691","16","189","","","","1","1","1","3938","0","12","472.56","4410.56","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("692","16","188","","","","1","1","1","3000","0","12","360","3360","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("693","16","187","","","","1","1","1","2250","0","12","270","2520","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_purchases VALUES("694","17","282","","","","85","85","1","10","0","12","102","952","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("695","17","241","","","","50","50","1","40","0","12","240","2240","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("696","17","240","","","","1","1","1","6000","0","12","720","6720","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("697","17","239","","","","1","1","1","9175","0","12","1101","10276","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("698","17","238","","","","1","1","1","6650","0","12","798","7448","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("699","17","237","","","","10","10","1","531","0","12","637.2","5947.2","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("700","17","236","","","","1","1","1","1719","0","12","206.28","1925.28","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("701","17","235","","","","1","1","1","3500","0","12","420","3920","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("702","17","234","","","","1","1","1","2750","0","12","330","3080","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("703","17","233","","","","1","1","1","2125","0","12","255","2380","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_purchases VALUES("710","13","309","","","","1","1","1","5670.93","0","12","680.51","6351.44","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("711","13","299","","","","1","1","1","777.48","0","18","139.95","917.43","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("712","13","298","","","","1","1","1","673.74","0","18","121.27","795.01","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("713","13","297","","","","1","1","1","3137.85","0","12","376.54","3514.39","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("714","13","296","","","","1","1","1","1144","0","12","137.28","1281.28","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("715","13","295","","","","3","3","1","988","0","12","355.68","3319.68","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("716","13","294","","","","3","3","1","1560","0","12","561.6","5241.6","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("717","13","293","","","","12","12","1","713","0","12","1026.72","9582.72","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("718","13","292","","","","12","12","1","620","0","12","892.8","8332.8","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("719","13","291","","","","1","1","1","2860","0","12","343.2","3203.2","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("720","13","290","","","","1","1","1","1404","0","12","168.48","1572.48","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("721","13","289","","","","2","2","1","1768","0","12","424.32","3960.32","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("722","13","288","","","","1","1","1","1872","0","12","224.64","2096.64","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("723","13","287","","","","1","1","1","8550","0","12","1026","9576","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("724","13","286","","","","1","1","1","5720","0","12","686.4","6406.4","2025-04-08 18:00:16","2025-04-08 18:00:16");
INSERT INTO product_purchases VALUES("725","19","303","","","","6","6","1","40","0","0","0","240","2025-04-10 12:26:50","2025-04-10 12:26:50");
INSERT INTO product_purchases VALUES("726","18","308","","","","50","50","1","9","0","0","0","450","2025-04-11 17:55:53","2025-04-11 17:55:53");
INSERT INTO product_purchases VALUES("727","18","307","","","","50","50","1","4.5","0","0","0","225","2025-04-11 17:55:53","2025-04-11 17:55:53");
INSERT INTO product_purchases VALUES("728","18","306","","","","50","50","1","9","0","0","0","450","2025-04-11 17:55:53","2025-04-11 17:55:53");
INSERT INTO product_purchases VALUES("729","18","304","","","","50","50","1","4.5","0","0","0","225","2025-04-11 17:55:53","2025-04-11 17:55:53");
INSERT INTO product_purchases VALUES("730","18","305","","","","50","50","1","9","0","0","0","450","2025-04-11 17:55:53","2025-04-11 17:55:53");
INSERT INTO product_purchases VALUES("731","18","303","","","","50","50","1","4.5","0","0","0","225","2025-04-11 17:55:53","2025-04-11 17:55:53");
INSERT INTO product_purchases VALUES("732","20","315","","","","100","100","1","5","0","0","0","500","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("733","20","314","","","","200","200","1","5","0","0","0","1000","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("734","20","313","","","","200","200","1","5","0","0","0","1000","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("735","20","310","","","","50","50","1","3","0","0","0","150","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("736","20","311","","","","50","50","1","3","0","0","0","150","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("737","20","312","","","","50","50","1","3","0","0","0","150","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("738","20","306","","","","250","250","1","4.5","0","0","0","1125","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("739","20","305","","","","250","250","1","4.5","0","0","0","1125","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("740","20","304","","","","500","500","1","2.25","0","0","0","1125","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("741","20","303","","","","500","500","1","2.25","0","0","0","1125","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_purchases VALUES("742","21","337","","","","120","120","1","41.67","0","12","600.04","5600.4","2025-04-14 19:47:59","2025-04-14 19:47:59");
INSERT INTO product_purchases VALUES("743","21","336","","","","72","72","1","7.5","0","12","64.8","604.8","2025-04-14 19:47:59","2025-04-14 19:47:59");
INSERT INTO product_purchases VALUES("744","21","335","","","","72","72","1","5.83","0","12","50.37","470.16","2025-04-14 19:47:59","2025-04-14 19:47:59");
INSERT INTO product_purchases VALUES("745","21","334","","","","480","480","1","41.67","0","12","2400.17","22401.6","2025-04-14 19:47:59","2025-04-14 19:47:59");
INSERT INTO product_purchases VALUES("746","22","342","","","","30","30","1","12","0","0","0","360","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("747","22","341","","","","30","30","1","10","0","0","0","300","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("748","22","340","","","","30","30","1","9","0","0","0","270","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("749","22","339","","","","30","30","1","7","0","0","0","210","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("750","22","348","","","","10","10","1","50","0","0","0","500","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("751","22","347","","","","10","10","1","40","0","0","0","400","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("752","22","346","","","","10","10","1","32","0","0","0","320","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("753","22","350","","","","10","10","1","80","0","0","0","800","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("754","22","351","","","","10","10","1","100","0","0","0","1000","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("755","22","349","","","","10","10","1","70","0","0","0","700","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("756","22","345","","","","5","5","1","80","0","0","0","400","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("757","22","344","","","","5","5","1","70","0","0","0","350","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("758","22","343","","","","5","5","1","50","0","0","0","250","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("759","22","354","","","","10","10","1","60","0","0","0","600","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("760","22","353","","","","10","10","1","54","0","0","0","540","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("761","22","352","","","","10","10","1","44","0","0","0","440","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("762","22","338","","","","252","252","1","30","0","0","0","7560","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_purchases VALUES("763","23","330","","","","2","2","1","1110","0","12","266.4","2486.4","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("764","23","331","","","","2","2","1","885","0","12","212.4","1982.4","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("765","23","332","","","","2","2","1","735","0","12","176.4","1646.4","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("766","23","329","","","","1","1","1","1496.25","0","12","179.55","1675.8","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("767","23","328","","","","1","1","1","1192.5","0","12","143.1","1335.6","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("768","23","327","","","","1","1","1","1421.25","0","18","255.83","1677.08","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("769","23","326","","","","1","1","1","1196.25","0","18","215.33","1411.58","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("770","23","325","","","","1","1","1","885","0","18","159.3","1044.3","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("771","23","324","","","","1","1","1","633.75","0","18","114.08","747.83","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("772","23","323","","","","1","1","1","1421.25","0","18","255.83","1677.08","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("773","23","322","","","","1","1","1","1196.25","0","18","215.33","1411.58","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("774","23","321","","","","1","1","1","885","0","18","159.3","1044.3","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("775","23","320","","","","1","1","1","633.75","0","18","114.08","747.83","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("776","23","319","","","","2","2","1","971.25","0","18","349.65","2292.16","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("777","23","318","","","","2","2","1","783.75","0","18","282.15","1849.66","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("778","23","317","","","","2","2","1","971.25","0","18","349.65","2292.16","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("779","23","316","","","","2","2","1","768.75","0","18","276.75","1814.26","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("780","23","57","","","","4","4","1","971.25","0","12","466.2","4351.2","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("781","23","55","","","","2","2","1","806.25","0","12","193.5","1806","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_purchases VALUES("782","24","333","","","","3","3","1","1932.98","0","12","695.87","6494.82","2025-04-19 16:12:52","2025-04-19 16:12:52");
INSERT INTO product_purchases VALUES("845","25","112","","","","5","5","1","230","0","0","0","1150","2025-04-19 18:15:08","2025-04-19 18:15:08");
INSERT INTO product_purchases VALUES("846","26","361","","","","10","10","1","30.88","0","18","55.59","364.4","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("847","26","355","","","","100","100","1","16.5","0","18","297","1947","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("848","26","356","","","","100","100","1","11","0","18","198","1298","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("849","26","360","","","","100","100","1","27.5","0","18","495","3245","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("850","26","359","","","","100","100","1","16.5","0","18","297","1947","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("851","26","358","","","","100","100","1","27.5","0","18","495","3245","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("852","26","357","","","","100","100","1","22","0","18","396","2596","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO product_purchases VALUES("853","27","282","","","","100","100","1","10","0","0","0","1000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("854","27","386","","","","2","2","1","215","0","0","0","430","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("855","27","385","","","","2","2","1","190","0","0","0","380","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("856","27","384","","","","2","2","1","165","0","0","0","330","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("857","27","380","","","","1","1","1","3000","0","0","0","3000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("858","27","379","","","","1","1","1","2550","0","0","0","2550","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("859","27","378","","","","1","1","1","2150","0","0","0","2150","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("860","27","377","","","","1","1","1","1750","0","0","0","1750","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("861","27","376","","","","1","1","1","1325","0","0","0","1325","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("862","27","375","","","","1","1","1","1175","0","0","0","1175","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("863","27","374","","","","1","1","1","1075","0","0","0","1075","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("864","27","367","","","","1","1","1","3075","0","0","0","3075","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("865","27","366","","","","1","1","1","2475","0","0","0","2475","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("866","27","371","","","","1","1","1","1575","0","0","0","1575","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("867","27","370","","","","1","1","1","1175","0","0","0","1175","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("868","27","373","","","","1","1","1","1850","0","0","0","1850","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("869","27","372","","","","1","1","1","1550","0","0","0","1550","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("870","27","383","","","","2","2","1","3500","0","0","0","7000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("871","27","382","","","","2","2","1","3000","0","0","0","6000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("872","27","381","","","","2","2","1","2500","0","0","0","5000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("873","27","369","","","","1","1","1","2490","0","0","0","2490","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("874","27","368","","","","1","1","1","2190","0","0","0","2190","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("875","27","365","","","","1","1","1","3000","0","0","0","3000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("876","27","364","","","","1","1","1","2500","0","0","0","2500","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("877","27","363","","","","1","1","1","2000","0","0","0","2000","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("878","27","362","","","","1","1","1","1500","0","0","0","1500","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_purchases VALUES("879","15","282","","","","204","204","1","10","0","12","244.8","2284.8","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("880","15","232","","","","2","2","1","2360","0","12","566.4","5286.4","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("881","15","231","","","","1","1","1","3700","0","12","444","4144","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("882","15","230","","","","1","1","1","2800","0","12","336","3136","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("883","15","192","","","","1","1","1","1350","0","12","162","1512","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("884","15","229","","","","2","2","1","520","0","12","124.8","1164.8","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("885","15","228","","","","3","3","1","550","0","12","198","1848","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("886","15","227","","","","3","3","1","400","0","12","144","1344","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("887","15","226","","","","1","1","1","2688","0","12","322.56","3010.56","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("888","15","225","","","","1","1","1","2313","0","12","277.56","2590.56","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("889","15","224","","","","1","1","1","1931","0","12","231.72","2162.72","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("890","15","223","","","","1","1","1","1494","0","12","179.28","1673.28","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("891","15","222","","","","5","5","1","363","0","12","217.8","2032.8","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("892","15","221","","","","2","2","1","635","0","12","152.4","1422.4","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("893","15","220","","","","2","2","1","485","0","12","116.4","1086.4","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("894","15","219","","","","2","2","1","910","0","12","218.4","2038.4","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("895","15","218","","","","2","2","1","680","0","12","163.2","1523.2","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("896","15","217","","","","5","5","1","750","0","12","450","4200","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("897","15","216","","","","3","3","1","1750","0","12","630","5880","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("898","15","215","","","","3","3","1","2250","0","12","810","7560","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("899","15","214","","","","3","3","1","4000","0","12","1440","13440","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("900","15","213","","","","20","20","1","220","0","12","528","4928","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("901","15","212","","","","2","2","1","835","0","12","200.4","1870.4","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("902","15","211","","","","3","3","1","438","0","12","157.68","1471.68","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("903","15","210","","","","3","3","1","350","0","12","126","1176","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("904","15","209","","","","3","3","1","288","0","12","103.68","967.68","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("905","15","208","","","","3","3","1","438","0","12","157.68","1471.68","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("906","15","207","","","","3","3","1","350","0","12","126","1176","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("907","15","206","","","","3","3","1","288","0","12","103.68","967.68","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("908","15","205","","","","5","5","1","475","0","12","285","2660","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("909","15","204","","","","5","5","1","575","0","12","345","3220","2025-04-28 17:55:10","2025-04-28 17:55:10");
INSERT INTO product_purchases VALUES("910","9","387","","","","1","1","1","1633.93","0","12","196.07","1830","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("911","9","257","","","","1","1","1","589","0","18","106.02","695.02","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("912","9","256","","","","1","1","1","843.2","0","18","151.78","994.98","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("913","9","255","","","","1","1","1","2185.27","0","12","262.23","2447.5","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("914","9","254","","","","1","1","1","1596","0","12","191.52","1787.52","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("915","9","253","","","","1","1","1","1596","0","12","191.52","1787.52","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("916","9","252","","","","2","2","1","1300","0","12","312","2912","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("917","9","251","","","","4","4","1","1716","0","12","823.68","7687.68","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("918","9","250","","","","2","2","1","1560","0","12","374.4","3494.4","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("919","9","249","","","","2","2","1","1728","0","12","414.72","3870.72","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("920","9","246","","","","1","1","1","4860","0","12","583.2","5443.2","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("921","9","248","","","","1","1","1","1596","0","12","191.52","1787.52","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("922","9","247","","","","1","1","1","1566","0","12","187.92","1753.92","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("923","9","245","","","","1","1","1","5940","0","12","712.8","6652.8","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("924","9","244","","","","1","1","1","3240","0","12","388.8","3628.8","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_purchases VALUES("925","28","396","","","","1","1","1","2000","0","0","0","2000","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("926","28","397","","","","1","1","1","2690","0","0","0","2690","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("927","28","395","","","","1","1","1","1750","0","0","0","1750","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("928","28","394","","","","1","1","1","1500","0","0","0","1500","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("929","28","393","","","","1","1","1","5100","0","0","0","5100","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("930","28","392","","","","1","1","1","4350","0","0","0","4350","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("931","28","391","","","","1","1","1","3000","0","0","0","3000","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("932","28","390","","","","1","1","1","2500","0","0","0","2500","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("933","28","389","","","","1","1","1","1690","0","0","0","1690","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("934","28","388","","","","1","1","1","1490","0","0","0","1490","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_purchases VALUES("935","29","138","","","","2","2","1","380","0","18","136.8","896.8","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("936","29","137","","","","2","2","1","315","0","18","113.4","743.4","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("937","29","408","","","","10","10","1","50","0","18","90","590","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("938","29","404","","","","10","10","1","75","0","18","135","885","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("939","29","403","","","","1","1","1","970","0","18","174.6","1144.6","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("940","29","402","","","","1","1","1","770","0","18","138.6","908.6","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("941","29","401","","","","1","1","1","1175","0","18","211.5","1386.5","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("942","29","400","","","","1","1","1","820","0","18","147.6","967.6","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("943","29","399","","","","1","1","1","860","0","18","154.8","1014.8","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("944","29","398","","","","1","1","1","725","0","18","130.5","855.5","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("945","29","406","","","","10","10","1","40","0","18","72","472","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("946","29","407","","","","10","10","1","22","0","18","39.6","259.6","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("947","29","405","","","","10","10","1","110","0","18","198","1298","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_purchases VALUES("1039","33","338","","","","3","3","1","180","0","0","0","540","2025-07-05 18:35:10","2025-07-05 18:35:10");
INSERT INTO product_purchases VALUES("1040","34","283","","","","100","100","1","10","0","18","180","1180","2025-07-22 19:18:49","2025-07-22 19:18:49");
INSERT INTO product_purchases VALUES("1041","34","98","","","","50","50","1","86.25","0","18","776.29","5089","2025-07-22 19:18:49","2025-07-22 19:18:49");
INSERT INTO product_purchases VALUES("1042","34","97","","","","50","50","1","66","0","18","594","3894","2025-07-22 19:18:49","2025-07-22 19:18:49");
INSERT INTO product_purchases VALUES("1043","34","134","","","","50","50","1","71.25","0","18","641.29","4204","2025-07-22 19:18:49","2025-07-22 19:18:49");
INSERT INTO product_purchases VALUES("1044","34","133","","","","50","50","1","56.25","0","18","506.29","3319","2025-07-22 19:18:49","2025-07-22 19:18:49");
INSERT INTO product_purchases VALUES("1063","32","282","","","","55","55","1","10","0","12","66","616","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1064","32","447","","","","1","1","1","617.5","0","12","74.1","691.6","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1065","32","446","","","","1","1","1","1141.79","0","12","137.01","1278.8","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1066","32","12","","","","1","1","1","1030.75","0","12","123.69","1154.44","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1067","32","445","","","","1","1","1","712.5","0","12","85.5","798","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1068","32","444","","","","1","1","1","1235","0","12","148.2","1383.2","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1069","32","2","","","","35","35","1","1805","0","12","7581","70756","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1070","32","18","","","","10","10","1","157.5","0","12","189","1764","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1071","32","441","","","","12","12","1","47.5","0","12","68.4","638.4","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1072","32","23","","","","12","12","1","52.25","0","12","75.24","702.24","2025-07-31 17:42:29","2025-07-31 17:42:29");
INSERT INTO product_purchases VALUES("1073","7","26","","","","24","24","1","26.6","0","12","76.61","715.01","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1074","7","282","","","","93","93","1","10","0","12","111.6","1041.6","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1075","7","24","","","","5","5","1","42.75","0","12","25.65","239.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1076","7","23","","","","20","20","1","52.25","0","12","125.4","1170.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1077","7","25","","","","10","10","1","190","0","12","228","2128","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1078","7","22","","","","50","50","1","27.55","0","12","165.3","1542.8","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1079","7","21","","","","20","20","1","7.6","0","12","18.24","170.24","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1080","7","20","","","","20","20","1","90.25","0","12","216.6","2021.6","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1081","7","19","","","","5","5","1","94.5","0","12","56.7","529.2","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1082","7","18","","","","5","5","1","157.5","0","12","94.5","882","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1083","7","17","","","","10","10","1","162","0","12","194.4","1814.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1084","7","16","","","","25","25","1","180","0","12","540","5040","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1085","7","15","","","","15","15","1","124.2","0","12","223.56","2086.56","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1086","7","14","","","","15","15","1","94.5","0","12","170.1","1587.6","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1087","7","13","","","","15","15","1","82.8","0","12","149.04","1391.04","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1088","7","11","","","","5","5","1","1387","0","12","832.2","7767.2","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1089","7","12","","","","5","5","1","1030.75","0","12","618.45","5772.2","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1090","7","10","","","","5","5","1","332.5","0","12","199.5","1862","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1091","7","9","","","","5","5","1","323","0","12","193.8","1808.8","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1092","7","8","","","","5","5","1","313.5","0","12","188.1","1755.6","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1093","7","7","","","","5","5","1","304","0","12","182.4","1702.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1094","7","6","","","","20","20","1","408.5","0","12","980.4","9150.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1095","7","5","","","","20","20","1","489.25","0","12","1174.2","10959.2","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1096","7","4","","","","10","10","1","745.75","0","12","894.9","8352.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1097","7","3","","","","10","10","1","959.5","0","12","1151.4","10746.4","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1098","7","2","","","","5","5","1","1719.5","0","12","1031.7","9629.2","2025-07-31 17:43:12","2025-07-31 17:43:12");
INSERT INTO product_purchases VALUES("1180","36","283","","","","40","40","1","10","0","18","72","472","2025-10-04 18:10:44","2025-10-04 18:10:44");
INSERT INTO product_purchases VALUES("1181","36","475","","","","24","24","1","120","0","18","518.4","3398.4","2025-10-04 18:10:44","2025-10-04 18:10:44");
INSERT INTO product_purchases VALUES("1182","36","474","","","","24","24","1","100","0","18","432","2832","2025-10-04 18:10:44","2025-10-04 18:10:44");
INSERT INTO product_purchases VALUES("1183","36","473","","","","54","54","1","80","0","18","777.6","5097.6","2025-10-04 18:10:44","2025-10-04 18:10:44");
INSERT INTO product_purchases VALUES("1184","36","472","","","","54","54","1","60","0","18","583.2","3823.2","2025-10-04 18:10:44","2025-10-04 18:10:44");
INSERT INTO product_purchases VALUES("1185","14","302","","","","360","360","1","40.17","0","12","1735.33","16196.4","2025-10-10 15:42:12","2025-10-10 15:42:12");
INSERT INTO product_purchases VALUES("1186","14","301","","","","240","240","1","40.17","0","12","1156.89","10797.6","2025-10-10 15:42:12","2025-10-10 15:42:12");
INSERT INTO product_purchases VALUES("1187","14","300","","","","240","240","1","40.17","0","12","1156.89","10797.6","2025-10-10 15:42:12","2025-10-10 15:42:12");
INSERT INTO product_purchases VALUES("1188","37","300","","","","360","360","1","40.17","0","5","723","15183","2025-10-10 15:49:48","2025-10-10 15:49:48");
INSERT INTO product_purchases VALUES("1215","31","440","","","","50","50","1","2","0","18","18","118","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1216","31","439","","","","50","50","1","18","0","18","162","1062","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1217","31","426","","","","1","1","1","600","0","18","108","708","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1218","31","425","","","","2","2","1","500","0","18","180","1180","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1219","31","424","","","","1","1","1","370","0","18","66.6","436.6","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1220","31","434","","","","1","1","1","965","0","18","173.7","1138.7","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1221","31","433","","","","1","1","1","685","0","18","123.3","808.3","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1222","31","436","","","","1","1","1","700","0","12","84","784","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1223","31","435","","","","1","1","1","650","0","12","78","728","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1224","31","432","","","","2","2","1","370","0","18","133.2","873.2","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1225","31","431","","","","2","2","1","310","0","18","111.6","731.6","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1226","31","428","","","","2","2","1","240","0","18","86.4","566.4","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1227","31","427","","","","2","2","1","190","0","18","68.4","448.4","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1228","31","430","","","","2","2","1","370","0","18","133.2","873.2","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1229","31","429","","","","2","2","1","310","0","18","111.6","731.6","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1230","31","423","","","","2","2","1","580","0","18","208.8","1368.8","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1231","31","422","","","","6","6","1","380","0","18","410.4","2690.4","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1232","31","421","","","","4","4","1","315","0","18","226.8","1486.8","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1233","31","420","","","","1","1","1","1075","0","12","129","1204","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1234","31","419","","","","1","1","1","1000","0","12","120","1120","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1235","31","399","","","","2","2","1","860","0","18","309.6","2029.6","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1236","31","398","","","","2","2","1","725","0","18","261","1711","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1237","31","437","","","","1","1","1","500","0","18","90","590","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1238","31","438","","","","1","1","1","650","0","18","117","767","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1239","31","401","","","","2","2","1","1175","0","18","423","2773","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1240","31","400","","","","3","3","1","820","0","18","442.8","2902.8","2025-10-10 16:56:10","2025-10-10 16:56:10");
INSERT INTO product_purchases VALUES("1271","40","535","","","","2","2","1","285","0","18","102.6","672.6","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1272","40","534","","","","2","2","1","221.25","0","18","79.65","522.16","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1273","40","533","","","","2","2","1","168.75","0","18","60.75","398.26","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1274","40","186","","","","4","4","1","573.75","0","5","114.75","2409.76","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1275","40","532","","","","3","3","1","772.5","0","18","417.15","2734.65","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1276","40","531","","","","6","6","1","585","0","18","631.8","4141.8","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1277","40","530","","","","1","1","1","772.5","0","18","139.05","911.55","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1278","40","529","","","","1","1","1","585","0","18","105.3","690.3","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1279","40","528","","","","2","2","1","971.25","0","18","349.65","2292.16","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1280","40","527","","","","3","3","1","652.5","0","18","352.35","2309.85","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1281","40","526","","","","2","2","1","285.38","0","18","102.74","673.5","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1282","40","525","","","","1","1","1","1083.75","0","5","54.19","1137.94","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1283","40","524","","","","1","1","1","873.75","0","5","43.69","917.44","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1284","40","523","","","","1","1","1","1083.75","0","5","54.19","1137.94","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1285","40","522","","","","1","1","1","873.75","0","5","43.69","917.44","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1286","40","521","","","","1","1","1","1117.5","0","5","55.88","1173.38","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1287","40","520","","","","1","1","1","877.5","0","5","43.88","921.38","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1288","40","519","","","","1","1","1","1117.5","0","5","55.88","1173.38","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1289","40","518","","","","1","1","1","877.5","0","5","43.88","921.38","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1290","40","517","","","","1","1","1","971.25","0","18","174.83","1146.08","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1291","40","516","","","","1","1","1","783.75","0","18","141.08","924.83","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1292","40","515","","","","2","2","1","971.25","0","18","349.65","2292.16","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1293","40","514","","","","2","2","1","768.75","0","18","276.75","1814.26","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1294","40","513","","","","1","1","1","821.25","0","5","41.06","862.31","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1295","40","512","","","","1","1","1","708.75","0","5","35.44","744.19","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1296","40","511","","","","1","1","1","596.25","0","5","29.81","626.06","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1297","40","510","","","","1","1","1","1001.25","0","5","50.06","1051.31","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1298","40","509","","","","1","1","1","821.25","0","5","41.06","862.31","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1299","40","508","","","","1","1","1","708.75","0","5","35.44","744.19","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1300","40","507","","","","1","1","1","596.25","0","5","29.81","626.06","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1301","40","506","","","","2","2","1","971.25","0","5","97.12","2039.62","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1302","40","505","","","","3","3","1","814.25","0","5","122.14","2564.88","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1303","40","504","","","","2","2","1","596.25","0","5","59.62","1252.12","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1304","40","57","","","","2","2","1","971.25","0","5","97.12","2039.62","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1305","40","55","","","","2","2","1","814.25","0","5","81.42","1709.92","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1306","40","53","","","","2","2","1","596.25","0","5","59.62","1252.12","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_purchases VALUES("1307","38","503","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1308","38","502","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1309","38","501","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1310","38","500","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1311","38","499","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1312","38","498","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1313","38","497","","","","10","10","1","225","0","0","0","2250","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1314","38","496","","","","5","5","1","280","0","0","0","1400","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1315","38","495","","","","5","5","1","260","0","0","0","1300","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1316","38","494","","","","5","5","1","260","0","0","0","1300","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1317","38","493","","","","10","10","1","260","0","0","0","2600","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1318","38","492","","","","5","5","1","225","0","0","0","1125","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1319","38","490","","","","10","10","1","225","0","0","0","2250","2025-10-31 18:42:01","2025-10-31 18:42:01");
INSERT INTO product_purchases VALUES("1320","38","491","","","","5","5","1","225","0","0","0","1125","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1321","38","489","","","","1","1","1","1970","0","0","0","1970","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1322","38","488","","","","1","1","1","1610","0","0","0","1610","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1323","38","487","","","","2","2","1","1250","0","0","0","2500","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1324","38","486","","","","2","2","1","1055","0","0","0","2110","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1325","38","485","","","","1","1","1","1440","0","0","0","1440","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1326","38","484","","","","1","1","1","1240","0","0","0","1240","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1327","38","483","","","","1","1","1","920","0","0","0","920","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1328","38","482","","","","1","1","1","790","0","0","0","790","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1329","38","481","","","","1","1","1","1470","0","0","0","1470","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1330","38","480","","","","1","1","1","1710","0","0","0","1710","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1331","38","479","","","","1","1","1","1340","0","0","0","1340","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1332","38","478","","","","1","1","1","1110","0","0","0","1110","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1333","38","477","","","","1","1","1","1340","0","0","0","1340","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1334","38","476","","","","1","1","1","1110","0","0","0","1110","2025-10-31 18:42:02","2025-10-31 18:42:02");
INSERT INTO product_purchases VALUES("1335","39","559","","","","1","1","1","800","0","18","144","944","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1336","39","560","","","","1","1","1","750","0","18","135","885","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1337","39","558","","","","1","1","1","900","0","18","162","1062","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1338","39","557","","","","1","1","1","800","0","18","144","944","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1339","39","555","","","","3","3","1","375","0","18","202.5","1327.5","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1340","39","556","","","","3","3","1","310","0","18","167.4","1097.4","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1341","39","553","","","","5","5","1","160","0","18","144","944","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1342","39","554","","","","5","5","1","145","0","18","130.5","855.5","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1343","39","551","","","","5","5","1","165","0","18","148.5","973.5","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1344","39","552","","","","5","5","1","155","0","18","139.5","914.5","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1345","39","550","","","","1","1","1","1100","0","18","198","1298","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1346","39","549","","","","1","1","1","1000","0","18","180","1180","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1347","39","548","","","","5","5","1","185","0","18","166.5","1091.5","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1348","39","547","","","","5","5","1","170","0","18","153","1003","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1349","39","546","","","","5","5","1","300","0","18","270","1770","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1350","39","545","","","","5","5","1","250","0","18","225","1475","2025-10-31 18:45:20","2025-10-31 18:45:20");
INSERT INTO product_purchases VALUES("1369","41","561","","","","1","1","1","950","0","18","171","1121","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1370","41","542","","","","1","1","1","830","0","18","149.4","979.4","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1371","41","401","","","","3","3","1","940","0","18","507.6","3327.6","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1372","41","423","","","","2","2","1","580","0","18","208.8","1368.8","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1373","41","422","","","","1","1","1","380","0","18","68.4","448.4","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1374","41","356","","","","50","50","1","10","0","18","90","590","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1375","41","544","","","","50","50","1","15","0","18","135","885","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1376","41","543","","","","50","50","1","15","0","18","135","885","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1377","41","420","","","","1","1","1","1007.81","0","12","120.94","1128.75","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1378","41","419","","","","1","1","1","1000","0","5","50","1050","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1379","41","541","","","","1","1","1","1030","0","18","185.4","1215.4","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1380","41","540","","","","1","1","1","925","0","18","166.5","1091.5","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1381","41","433","","","","1","1","1","772","0","18","138.96","910.96","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1382","41","539","","","","1","1","1","1050","0","18","189","1239","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1383","41","538","","","","1","1","1","950","0","18","171","1121","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1384","41","537","","","","1","1","1","1115","0","18","200.7","1315.7","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1385","41","536","","","","1","1","1","1000","0","18","180","1180","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1386","41","426","","","","2","2","1","600","0","18","216","1416","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1387","41","425","","","","1","1","1","500","0","18","90","590","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_purchases VALUES("1388","42","576","","","","20","20","1","133.5","0","18","480.6","3150.6","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1389","42","575","","","","6","6","1","573.75","0","18","619.65","4062.18","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1390","42","574","","","","6","6","1","446.25","0","18","481.95","3159.48","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1391","42","573","","","","6","6","1","193.5","0","18","208.98","1369.98","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1392","42","572","","","","6","6","1","141","0","18","152.28","998.28","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1393","42","571","","","","6","6","1","193.5","0","18","208.98","1369.98","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1394","42","570","","","","6","6","1","141","0","18","152.28","998.28","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1395","42","569","","","","6","6","1","596.25","0","18","643.95","4221.48","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1396","42","568","","","","6","6","1","498.75","0","18","538.65","3531.18","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1397","42","567","","","","1","1","1","1083.75","0","5","54.19","1137.94","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1398","42","566","","","","1","1","1","873.75","0","5","43.69","917.44","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1399","42","565","","","","1","1","1","1383.75","0","5","69.19","1452.94","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1400","42","564","","","","1","1","1","1083.75","0","5","54.19","1137.94","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1401","42","563","","","","1","1","1","892.5","0","5","44.63","937.13","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1402","42","562","","","","1","1","1","633.75","0","5","31.69","665.44","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_purchases VALUES("1403","35","459","","","","2","2","1","500","0","18","180","1180","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1404","35","471","","","","1","1","1","850","0","18","153","1003","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1405","35","470","","","","1","1","1","950","0","18","171","1121","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1406","35","467","","","","2","2","1","410","0","18","147.6","967.6","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1407","35","466","","","","2","2","1","425","0","18","153","1003","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1408","35","465","","","","20","20","1","80","0","18","288","1888","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1409","35","464","","","","1","1","1","165","0","18","29.7","194.7","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1410","35","463","","","","2","2","1","210","0","18","75.6","495.6","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1411","35","460","","","","2","2","1","280","0","18","100.8","660.8","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1412","35","458","","","","2","2","1","600","0","18","216","1416","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1413","35","457","","","","2","2","1","720","0","18","259.2","1699.2","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1414","35","456","","","","1","1","1","1200","0","18","216","1416","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1415","35","454","","","","2","2","1","400","0","18","144","944","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1416","35","453","","","","2","2","1","460","0","18","165.6","1085.6","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1417","35","452","","","","2","2","1","550","0","18","198","1298","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1418","35","451","","","","2","2","1","625","0","18","225","1475","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1419","35","450","","","","2","2","1","700","0","18","252","1652","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1420","35","449","","","","2","2","1","575","0","18","207","1357","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1421","35","448","","","","2","2","1","675","0","18","243","1593","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1422","35","461","","","","3","3","1","200","0","18","108","708","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1423","35","462","","","","3","3","1","195","0","18","105.3","690.3","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1424","35","468","","","","1","1","1","925","0","18","166.5","1091.5","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1425","35","469","","","","1","1","1","785","0","18","141.3","926.3","2025-11-06 17:53:22","2025-11-06 17:53:22");
INSERT INTO product_purchases VALUES("1426","43","96","","","","24","24","1","105","0","18","453.6","2973.6","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1427","43","95","","","","24","24","1","90","0","18","388.8","2548.8","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1428","43","94","","","","24","24","1","67.5","0","18","291.6","1911.6","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1429","43","88","","","","30","30","1","82.5","0","18","445.5","2920.5","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1430","43","85","","","","30","30","1","74.25","0","18","400.97","2628.6","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1431","43","593","","","","30","30","1","69","0","18","372.6","2442.6","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1432","43","592","","","","30","30","1","55.5","0","18","299.7","1964.7","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1433","43","591","","","","30","30","1","46.34","0","5","69.51","1459.8","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1434","43","590","","","","30","30","1","46.34","0","5","69.51","1459.8","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1435","43","589","","","","1","1","1","1260","0","5","63","1323","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1436","43","588","","","","1","1","1","1035","0","5","51.75","1086.75","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1437","43","587","","","","1","1","1","885","0","5","44.25","929.25","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1438","43","586","","","","1","1","1","735","0","5","36.75","771.75","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1439","43","585","","","","1","1","1","1608.75","0","5","80.44","1689.19","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1440","43","584","","","","1","1","1","1308.75","0","5","65.44","1374.19","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1441","43","583","","","","1","1","1","1038.75","0","5","51.94","1090.69","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1442","43","582","","","","1","1","1","813.75","0","5","40.69","854.44","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1443","43","43","","","","1","1","1","1383.75","0","5","69.19","1452.94","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1444","43","42","","","","1","1","1","1083.75","0","5","54.19","1137.94","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1445","43","40","","","","1","1","1","892.5","0","5","44.63","937.13","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1446","43","39","","","","1","1","1","633.75","0","5","31.69","665.44","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1447","43","581","","","","1","1","1","972","0","5","48.6","1020.6","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1448","43","580","","","","1","1","1","652.5","0","5","32.63","685.13","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1449","43","119","","","","1","1","1","2212.5","0","5","110.63","2323.13","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1450","43","118","","","","1","1","1","1837.5","0","5","91.88","1929.38","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1451","43","579","","","","1","1","1","918.75","0","5","45.94","964.69","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1452","43","578","","","","1","1","1","768.75","0","5","38.44","807.19","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1453","43","577","","","","1","1","1","558.75","0","5","27.94","586.69","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_purchases VALUES("1454","44","307","","","","30","30","1","15","0","0","0","450","2025-11-28 21:06:43","2025-11-28 21:06:43");
INSERT INTO product_purchases VALUES("1455","45","493","","","","4","4","1","260","0","0","0","1040","2025-12-06 18:27:59","2025-12-06 18:27:59");
INSERT INTO product_purchases VALUES("1485","46","618","","","","2","2","1","215","0","18","77.4","507.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1486","46","617","","","","2","2","1","190","0","18","68.4","448.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1487","46","616","","","","2","2","1","195","0","18","70.2","460.2","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1488","46","615","","","","2","2","1","180","0","18","64.8","424.8","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1489","46","614","","","","2","2","1","170","0","18","61.2","401.2","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1490","46","613","","","","2","2","1","160","0","18","57.6","377.6","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1491","46","612","","","","1","1","1","375","0","18","67.5","442.5","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1492","46","611","","","","1","1","1","850","0","18","153","1003","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1493","46","610","","","","1","1","1","750","0","18","135","885","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1494","46","609","","","","2","2","1","525","0","18","189","1239","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1495","46","608","","","","2","2","1","475","0","18","171","1121","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1496","46","607","","","","1","1","1","900","0","18","162","1062","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1497","46","606","","","","1","1","1","800","0","18","144","944","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1498","46","605","","","","1","1","1","1050","0","18","189","1239","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1499","46","604","","","","1","1","1","950","0","18","171","1121","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1500","46","603","","","","2","2","1","165","0","18","59.4","389.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1501","46","602","","","","2","2","1","140","0","18","50.4","330.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1502","46","601","","","","2","2","1","215","0","18","77.4","507.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1503","46","600","","","","2","2","1","195","0","18","70.2","460.2","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1504","46","599","","","","2","2","1","350","0","18","126","826","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1505","46","598","","","","2","2","1","300","0","18","108","708","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1506","46","546","","","","6","6","1","300","0","18","324","2124","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1507","46","545","","","","6","6","1","250","0","18","270","1770","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1508","46","597","","","","2","2","1","440","0","18","158.4","1038.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1509","46","596","","","","2","2","1","385","0","18","138.6","908.6","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1510","46","595","","","","2","2","1","365","0","18","131.4","861.4","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1511","46","594","","","","2","2","1","310","0","18","111.6","731.6","2025-12-15 15:21:38","2025-12-15 15:21:38");
INSERT INTO product_purchases VALUES("1512","47","632","","","","2","2","1","650","0","18","234","1534","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1513","47","631","","","","2","2","1","550","0","18","198","1298","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1514","47","630","","","","20","20","1","68","0","18","244.8","1604.8","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1515","47","629","","","","20","20","1","68","0","18","244.8","1604.8","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1516","47","420","","","","1","1","1","1075","0","5","53.75","1128.75","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1517","47","419","","","","1","1","1","1000","0","5","50","1050","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1518","47","628","","","","1","1","1","315","0","18","56.7","371.7","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1519","47","627","","","","1","1","1","275","0","18","49.5","324.5","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1520","47","626","","","","2","2","1","531","0","0","0","1062","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1521","47","625","","","","2","2","1","400","0","18","144","944","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1522","47","624","","","","1","1","1","625","0","18","112.5","737.5","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1523","47","623","","","","1","1","1","520","0","18","93.6","613.6","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1524","47","622","","","","30","30","1","50","0","18","270","1770","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1525","47","621","","","","130","130","1","20","0","18","468","3068","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1526","47","426","","","","1","1","1","600","0","18","108","708","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1527","47","425","","","","2","2","1","500","0","18","180","1180","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1528","47","620","","","","2","2","1","550","0","18","198","1298","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1529","47","619","","","","2","2","1","500","0","18","180","1180","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1530","47","423","","","","2","2","1","580","0","18","208.8","1368.8","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1531","47","422","","","","2","2","1","380","0","18","136.8","896.8","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_purchases VALUES("1532","48","357","","","","50","50","1","22","0","18","198","1298","2025-12-18 11:43:39","2025-12-18 11:43:39");
INSERT INTO product_purchases VALUES("1558","51","635","","","","24","24","1","55","0","0","0","1320","2025-12-22 18:35:50","2025-12-22 18:35:50");
INSERT INTO product_purchases VALUES("1571","50","637","","","","200","200","1","12","0","0","0","2400","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1572","50","634","","","","3","3","1","1050","0","0","0","3150","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1573","50","496","","","","4","4","1","250","0","0","0","1000","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1574","50","477","","","","1","1","1","1340","0","0","0","1340","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1575","50","476","","","","1","1","1","1110","0","0","0","1110","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1576","50","495","","","","4","4","1","250","0","0","0","1000","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1577","50","494","","","","2","2","1","250","0","0","0","500","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1578","50","493","","","","8","8","1","250","0","0","0","2000","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1579","50","483","","","","3","3","1","920","0","0","0","2760","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_purchases VALUES("1580","52","644","","","","1","1","1","1290","0","0","0","1290","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1581","52","643","","","","1","1","1","1290","0","0","0","1290","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1582","52","642","","","","1","1","1","1930","0","0","0","1930","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1583","52","641","","","","1","1","1","2220","0","0","0","2220","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1584","52","640","","","","1","1","1","1950","0","0","0","1950","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1585","52","639","","","","1","1","1","1400","0","0","0","1400","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1586","52","638","","","","1","1","1","1570","0","0","0","1570","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1587","52","477","","","","2","2","1","1340","0","0","0","2680","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1588","52","476","","","","1","1","1","1100","0","0","0","1100","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1589","52","634","","","","1","1","1","1050","0","0","0","1050","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1590","52","483","","","","2","2","1","920","0","0","0","1840","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1591","52","482","","","","1","1","1","785","0","0","0","785","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1592","52","636","","","","1","1","1","1450","0","0","0","1450","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1593","52","478","","","","1","1","1","1000","0","0","0","1000","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_purchases VALUES("1594","53","302","","","","360","360","1","40.17","0","5","723","15183","2025-12-25 18:37:48","2025-12-25 18:37:48");
INSERT INTO product_purchases VALUES("1595","49","310","","","","50","50","1","4.29","0","5","10.71","225","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1596","49","311","","","","50","50","1","4.29","0","5","10.71","225","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1597","49","312","","","","100","100","1","4.29","0","5","21.43","450","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1598","49","307","","","","100","100","1","4.29","0","5","21.43","450","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1599","49","304","","","","300","300","1","4.29","0","5","64.29","1350","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1600","49","303","","","","700","700","1","4.29","0","5","150","3150","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1601","49","633","","","","54","54","1","60","0","5","162","3402","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1602","49","338","","","","54","54","1","70","0","5","189","3969","2025-12-31 15:16:41","2025-12-31 15:16:41");
INSERT INTO product_purchases VALUES("1603","54","87","","","","24","24","1","120","0","18","518.4","3398.4","2025-12-31 15:22:22","2025-12-31 15:22:22");
INSERT INTO product_purchases VALUES("1604","54","86","","","","24","24","1","101.25","0","18","437.42","2867.52","2025-12-31 15:22:22","2025-12-31 15:22:22");
INSERT INTO product_purchases VALUES("1605","54","85","","","","24","24","1","74.25","0","18","320.78","2102.88","2025-12-31 15:22:22","2025-12-31 15:22:22");
INSERT INTO product_purchases VALUES("1606","55","662","","","","200","200","1","5.5","0","5","55","1155","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1607","55","661","","","","1","1","1","1000","0","5","50","1050","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1608","55","660","","","","1","1","1","900","0","5","45","945","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1609","55","659","","","","1","1","1","600","0","5","30","630","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1610","55","658","","","","2","2","1","805","0","5","80.5","1690.5","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1611","55","657","","","","2","2","1","370","0","5","37","777","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1612","55","656","","","","2","2","1","865","0","5","86.5","1816.5","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1613","55","655","","","","2","2","1","265","0","5","26.5","556.5","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1614","55","654","","","","2","2","1","315","0","5","31.5","661.5","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1615","55","653","","","","1","1","1","700","0","5","35","735","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1616","55","652","","","","1","1","1","940","0","5","47","987","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1617","55","651","","","","1","1","1","830","0","5","41.5","871.5","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1618","55","650","","","","1","1","1","1940","0","5","97","2037","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1619","55","649","","","","1","1","1","2360","0","5","118","2478","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1620","55","648","","","","1","1","1","900","0","5","45","945","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1621","55","647","","","","1","1","1","1000","0","5","50","1050","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1622","55","646","","","","1","1","1","1100","0","5","55","1155","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1623","55","645","","","","1","1","1","1200","0","5","60","1260","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_purchases VALUES("1635","56","94","","","","50","50","1","61.44","0","18","552.97","3625","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1636","56","185","","","","6","6","1","423.75","0","5","127.13","2669.63","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1637","56","43","","","","2","2","1","1383.75","0","5","138.38","2905.88","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1638","56","42","","","","2","2","1","1083.75","0","5","108.38","2275.88","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1639","56","513","","","","1","1","1","821.25","0","5","41.06","862.31","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1640","56","512","","","","1","1","1","708.75","0","5","35.44","744.19","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1641","56","579","","","","2","2","1","918.75","0","5","91.88","1929.38","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1642","56","578","","","","2","2","1","768.75","0","5","76.88","1614.38","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1643","56","666","","","","2","2","1","1260","0","5","126","2646","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1644","56","665","","","","2","2","1","1035","0","5","103.5","2173.5","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1645","56","664","","","","2","2","1","847.62","0","5","84.76","1780","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1646","56","663","","","","2","2","1","735","0","5","73.5","1543.5","2026-01-03 17:18:16","2026-01-03 17:18:16");
INSERT INTO product_purchases VALUES("1647","57","20","","","","72","72","1","90.25","0","5","324.89","6822.72","2026-01-10 19:03:02","2026-01-10 19:03:02");
INSERT INTO product_purchases VALUES("1648","58","672","","","","2","2","1","220","0","18","79.2","519.2","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1649","58","673","","","","2","2","1","280","0","18","100.8","660.8","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1650","58","671","","","","2","2","1","31.19","0","18","11.23","73.62","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1651","58","627","","","","5","5","1","275","0","18","247.5","1622.5","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1652","58","628","","","","5","5","1","315","0","18","283.5","1858.5","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1653","58","670","","","","20","20","1","17","0","18","61.2","401.2","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1654","58","669","","","","30","30","1","11","0","18","59.4","389.4","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1655","58","359","","","","100","100","1","15","0","18","270","1770","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1656","58","621","","","","100","100","1","20","0","18","360","2360","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1657","58","358","","","","50","50","1","20","0","18","180","1180","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1658","58","357","","","","50","50","1","15","0","18","135","885","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1659","58","355","","","","100","100","1","15","0","18","270","1770","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1660","58","356","","","","100","100","1","10","0","18","180","1180","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1661","58","674","","","","100","100","1","20","0","18","360","2360","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1662","58","667","","","","20","20","1","40","0","18","144","944","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_purchases VALUES("1665","59","675","","","","100","100","1","50","0","5","250","5250","2026-01-11 15:35:21","2026-01-11 15:35:21");
INSERT INTO product_purchases VALUES("1666","59","633","","","","100","100","1","60","0","5","300","6300","2026-01-11 15:35:21","2026-01-11 15:35:21");
INSERT INTO product_purchases VALUES("1667","59","338","","","","100","100","1","70","0","5","350","7350","2026-01-11 15:35:21","2026-01-11 15:35:21");
INSERT INTO product_purchases VALUES("1668","30","410","","","","2","2","1","2710.76","0","5","271.08","5692.6","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1669","30","676","","","","2","2","1","1828.57","0","5","182.86","3840","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1670","30","409","","","","1","1","1","2630.36","0","12","315.64","2946","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1671","30","442","","","","1","1","1","1625","0","12","195","1820","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1672","30","418","","","","2","2","1","533.31","0","18","191.99","1258.6","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1673","30","417","","","","2","2","1","533.31","0","18","191.99","1258.6","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1674","30","416","","","","1","1","1","811.88","0","12","97.42","909.3","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1675","30","415","","","","1","1","1","749.38","0","12","89.92","839.3","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1676","30","414","","","","2","2","1","111.88","0","12","26.85","250.6","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1677","30","413","","","","2","2","1","111.88","0","12","26.85","250.6","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1678","30","412","","","","2","2","1","386.88","0","12","92.85","866.6","2026-01-11 16:36:23","2026-01-11 16:36:23");
INSERT INTO product_purchases VALUES("1679","30","411","","","","2","2","1","386.88","0","12","92.85","866.6","2026-01-11 16:36:23","2026-01-11 16:36:23");



CREATE TABLE `product_quotation` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `quotation_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `qty` double NOT NULL,
  `sale_unit_id` int(11) NOT NULL,
  `net_unit_price` double NOT NULL,
  `discount` double NOT NULL,
  `tax_rate` double NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `product_returns` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `return_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `imei_number` text DEFAULT NULL,
  `qty` double NOT NULL,
  `sale_unit_id` int(11) NOT NULL,
  `net_unit_price` double NOT NULL,
  `discount` double NOT NULL,
  `tax_rate` double NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `product_sales` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `imei_number` text DEFAULT NULL,
  `qty` double NOT NULL,
  `sale_unit_id` int(11) NOT NULL,
  `net_unit_price` double NOT NULL,
  `discount` double NOT NULL,
  `tax_rate` double NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1771 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO product_sales VALUES("24","9","306","","","","12","1","8.04","0","12","11.57","108","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("25","9","305","","","","12","1","8.04","0","12","11.57","108","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("26","9","190","","","","1","1","60","0","12","7.2","67.2","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("27","9","241","","","","10","1","40","0","12","48","448","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("28","9","87","","","","1","1","120","0","18","21.6","141.6","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("29","9","86","","","","1","1","101.25","0","18","18.23","119.48","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("30","9","85","","","","1","1","74.25","0","18","13.37","87.62","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("31","9","96","","","","1","1","105","0","18","18.9","123.9","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("32","9","97","","","","1","1","66","0","18","11.88","77.88","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("33","9","133","","","","1","1","56.25","0","18","10.13","66.38","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("34","9","42","","","","1","1","1083.75","0","12","130.05","1213.8","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("35","9","43","","","","1","1","1383.75","0","12","166.05","1549.8","2025-04-05 19:22:09","2025-05-02 15:29:46");
INSERT INTO product_sales VALUES("38","11","13","","","","1","1","89.29","0","12","10.71","100","2025-04-05 19:34:42","2025-05-02 15:30:11");
INSERT INTO product_sales VALUES("39","11","304","","","","10","1","8.93","0","12","10.71","100","2025-04-05 19:34:42","2025-05-02 15:30:11");
INSERT INTO product_sales VALUES("40","11","303","","","","10","1","8.93","0","12","10.71","100","2025-04-05 19:34:43","2025-05-02 15:30:11");
INSERT INTO product_sales VALUES("41","11","137","","","","1","1","466.1","0","18","83.9","550","2025-04-05 19:34:43","2025-05-02 15:30:11");
INSERT INTO product_sales VALUES("42","11","138","","","","1","1","550.85","0","18","99.15","650","2025-04-05 19:34:43","2025-05-02 15:30:11");
INSERT INTO product_sales VALUES("93","20","285","","","","1","1","1785.71","0","12","214.29","2000","2025-04-07 15:15:17","2025-05-02 15:30:39");
INSERT INTO product_sales VALUES("94","21","261","","","","1","1","1250","0","12","150","1400","2025-04-07 15:21:41","2025-05-02 15:31:50");
INSERT INTO product_sales VALUES("95","21","2","","","","1","1","3125","0","12","375","3500","2025-04-07 15:21:41","2025-05-02 15:31:50");
INSERT INTO product_sales VALUES("96","22","137","","","","1","1","635.59","0","18","114.41","750","2025-04-07 15:28:58","2025-05-02 15:32:26");
INSERT INTO product_sales VALUES("97","22","138","","","","1","1","805.08","0","18","144.92","950","2025-04-07 15:28:58","2025-05-02 15:32:26");
INSERT INTO product_sales VALUES("98","23","303","","","","6","1","8.93","0","12","6.43","60","2025-04-07 15:42:18","2025-08-07 15:48:51");
INSERT INTO product_sales VALUES("101","24","13","","","","1","1","133.93","0","12","16.07","150","2025-04-07 16:17:08","2025-05-02 15:33:48");
INSERT INTO product_sales VALUES("102","24","8","","","","1","1","446.43","0","12","53.57","500","2025-04-07 16:17:09","2025-05-02 15:33:48");
INSERT INTO product_sales VALUES("103","25","5","","","","1","1","714.29","0","12","85.71","800","2025-04-07 16:24:05","2025-05-02 15:34:10");
INSERT INTO product_sales VALUES("104","25","9","","","","1","1","500","0","12","60","560","2025-04-07 16:24:05","2025-05-02 15:34:10");
INSERT INTO product_sales VALUES("105","26","15","","","","1","1","178.57","0","12","21.43","200","2025-04-07 16:25:55","2025-05-02 15:34:46");
INSERT INTO product_sales VALUES("106","27","170","","","","1","1","1964.29","0","12","235.71","2200","2025-04-07 16:39:46","2025-05-02 15:35:08");
INSERT INTO product_sales VALUES("107","27","171","","","","1","1","2500","0","12","300","2800","2025-04-07 16:39:46","2025-05-02 15:35:08");
INSERT INTO product_sales VALUES("108","27","133","","","","1","1","84.75","0","18","15.25","100","2025-04-07 16:39:46","2025-05-02 15:35:08");
INSERT INTO product_sales VALUES("109","27","97","","","","1","1","87.29","0","18","15.71","103","2025-04-07 16:39:46","2025-05-02 15:35:08");
INSERT INTO product_sales VALUES("110","27","305","","","","11","1","24.11","0","12","31.82","297","2025-04-07 16:39:46","2025-05-02 15:35:08");
INSERT INTO product_sales VALUES("111","28","84","","","","1","1","76.27","0","18","13.73","90","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("112","28","89","","","","2","1","177.97","0","18","64.07","420","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("113","28","303","","","","6","1","17.86","0","12","12.86","120","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("114","28","83","","","","6","1","76.27","0","18","82.37","540","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("115","28","39","","","","1","1","982.14","0","12","117.86","1100","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("116","28","40","","","","1","1","1339.29","0","12","160.71","1500","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("117","29","83","","","","12","1","59.32","0","18","128.14","840","2025-04-07 17:04:54","2025-09-12 17:42:38");
INSERT INTO product_sales VALUES("118","29","304","","","","20","1","17.86","0","12","42.86","400","2025-04-07 17:04:54","2025-09-12 17:42:38");
INSERT INTO product_sales VALUES("119","29","303","","","","23","1","17.86","0","12","49.29","460","2025-04-07 17:04:54","2025-09-12 17:42:38");
INSERT INTO product_sales VALUES("120","30","17","","","","1","1","312.5","0","12","37.5","350","2025-04-07 17:59:46","2025-05-02 15:36:11");
INSERT INTO product_sales VALUES("130","33","306","","","","4","1","26.79","0","12","12.86","120","2025-04-07 18:25:44","2025-05-02 15:36:32");
INSERT INTO product_sales VALUES("131","33","305","","","","27","1","26.79","0","12","86.79","810","2025-04-07 18:25:44","2025-05-02 15:36:32");
INSERT INTO product_sales VALUES("132","33","83","","","","16","1","59.32","0","18","170.85","1120","2025-04-07 18:25:44","2025-05-02 15:36:32");
INSERT INTO product_sales VALUES("136","35","306","","","","11","1","26.79","0","12","35.36","330","2025-04-07 18:32:25","2025-05-02 15:36:49");
INSERT INTO product_sales VALUES("137","35","43","","","","1","1","1785.71","0","12","214.29","2000","2025-04-07 18:32:25","2025-05-02 15:36:49");
INSERT INTO product_sales VALUES("138","35","42","","","","1","1","1580.36","0","12","189.64","1770","2025-04-07 18:32:25","2025-05-02 15:36:49");
INSERT INTO product_sales VALUES("139","36","44","","","","3","1","512.71","0","18","276.86","1815","2025-04-07 19:02:03","2025-05-02 15:37:09");
INSERT INTO product_sales VALUES("140","37","102","","","","6","1","101.69","0","18","109.83","720","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("141","37","83","","","","7","1","59.32","0","18","74.75","490","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("142","37","91","","","","7","1","93.22","0","18","117.46","770","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("143","37","134","","","","1","1","93.22","0","18","16.78","110","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("144","37","98","","","","1","1","93.22","0","18","16.78","110","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("145","37","55","","","","1","1","1205.36","0","12","144.64","1350","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("146","37","57","","","","1","1","1383.93","0","12","166.07","1550","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO product_sales VALUES("147","38","3","","","","1","1","1071.43","0","12","128.57","1200","2025-04-08 12:32:34","2025-05-02 15:38:26");
INSERT INTO product_sales VALUES("148","39","97","","","","1","1","110.17","0","18","19.83","130","2025-04-08 12:40:41","2025-05-02 15:38:50");
INSERT INTO product_sales VALUES("149","39","133","","","","1","1","101.69","0","18","18.31","120","2025-04-08 12:40:41","2025-05-02 15:38:50");
INSERT INTO product_sales VALUES("150","39","42","","","","1","1","1857.14","0","12","222.86","2080","2025-04-08 12:40:41","2025-05-02 15:38:50");
INSERT INTO product_sales VALUES("151","39","43","","","","1","1","2053.57","0","12","246.43","2300","2025-04-08 12:40:41","2025-05-02 15:38:50");
INSERT INTO product_sales VALUES("155","41","292","","","","1","1","714.29","0","12","85.71","800","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO product_sales VALUES("156","41","248","","","","1","1","2053.57","0","12","246.43","2300","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO product_sales VALUES("157","41","23","","","","1","1","89.29","0","12","10.71","100","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO product_sales VALUES("158","41","298","","","","1","1","762.71","0","18","137.29","900","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO product_sales VALUES("159","41","299","","","","1","1","847.46","0","18","152.54","1000","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO product_sales VALUES("160","41","297","","","","1","1","3928.57","0","12","471.43","4400","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO product_sales VALUES("161","42","2","","","","1","1","3482.14","0","12","417.86","3900","2025-04-08 18:13:49","2025-05-02 15:39:34");
INSERT INTO product_sales VALUES("162","42","13","","","","1","1","116.07","0","12","13.93","130","2025-04-08 18:14:26","2025-05-02 15:39:34");
INSERT INTO product_sales VALUES("163","28","304","","","","6","1","17.86","0","12","12.86","120","2025-04-08 18:41:44","2025-05-02 15:35:27");
INSERT INTO product_sales VALUES("164","43","16","","","","1","1","321.43","0","12","38.57","360","2025-04-08 19:07:32","2025-05-02 15:39:53");
INSERT INTO product_sales VALUES("165","43","302","","","","2","1","53.57","0","12","12.86","120","2025-04-08 19:07:32","2025-05-02 15:39:53");
INSERT INTO product_sales VALUES("166","43","18","","","","1","1","241.07","0","12","28.93","270","2025-04-08 19:07:32","2025-05-02 15:39:53");
INSERT INTO product_sales VALUES("167","44","6","","","","1","1","446.43","0","12","53.57","500","2025-04-09 14:03:55","2025-05-02 15:40:09");
INSERT INTO product_sales VALUES("168","45","295","","","","1","1","1339.29","0","12","160.71","1500","2025-04-09 14:05:56","2025-05-02 15:40:32");
INSERT INTO product_sales VALUES("169","46","241","","","","1","1","44.64","0","12","5.36","50","2025-04-10 12:39:56","2025-05-02 15:40:52");
INSERT INTO product_sales VALUES("170","46","57","","","","1","1","1473.21","0","12","176.79","1650","2025-04-10 12:39:56","2025-05-02 15:40:52");
INSERT INTO product_sales VALUES("171","46","55","","","","1","1","1250","0","12","150","1400","2025-04-10 12:39:56","2025-05-02 15:40:52");
INSERT INTO product_sales VALUES("172","47","296","","","","1","1","1785.71","0","12","214.29","2000","2025-04-10 16:28:02","2025-05-02 15:41:15");
INSERT INTO product_sales VALUES("180","39","303","","","","11","1","17.86","0","12","23.57","220","2025-04-11 17:07:53","2025-05-02 15:38:50");
INSERT INTO product_sales VALUES("181","49","304","","","","16","1","17.86","0","12","34.29","320","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("182","49","303","","","","16","1","17.86","0","12","34.29","320","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("183","49","84","","","","1","1","59.32","0","18","10.68","70","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("184","49","76","","","","2","1","338.98","0","18","122.03","800","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("185","49","97","","","","1","1","101.69","0","18","18.31","120","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("186","49","95","","","","1","1","127.12","0","18","22.88","150","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("187","49","83","","","","1","1","59.32","0","18","10.68","70","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("188","49","133","","","","1","1","101.69","0","18","18.31","120","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("189","49","185","","","","1","1","714.29","0","12","85.71","800","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("190","49","186","","","","1","1","892.86","0","12","107.14","1000","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO product_sales VALUES("200","55","258","","","","1","1","3571.43","0","12","428.57","4000","2025-04-16 12:54:10","2025-05-02 15:42:01");
INSERT INTO product_sales VALUES("204","59","303","","","","10","1","17.86","0","12","21.43","200","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO product_sales VALUES("205","59","304","","","","10","1","17.86","0","12","21.43","200","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO product_sales VALUES("206","59","97","","","","1","1","101.69","0","18","18.31","120","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO product_sales VALUES("207","59","133","","","","1","1","101.69","0","18","18.31","120","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO product_sales VALUES("208","59","344","","","","1","1","178.57","0","12","21.43","200","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO product_sales VALUES("209","59","345","","","","1","1","267.86","0","12","32.14","300","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO product_sales VALUES("213","63","4","","","","1","1","1160.71","0","12","139.29","1300","2025-04-18 18:25:14","2025-05-02 15:42:32");
INSERT INTO product_sales VALUES("214","63","337","","","","12","1","53.57","0","12","77.14","720","2025-04-18 18:25:14","2025-05-02 15:42:32");
INSERT INTO product_sales VALUES("215","63","334","","","","12","1","53.57","0","12","77.14","720","2025-04-18 18:25:14","2025-05-02 15:42:32");
INSERT INTO product_sales VALUES("216","64","213","","","","7","1","312.5","0","12","262.5","2450","2025-04-18 18:28:40","2025-05-02 15:42:50");
INSERT INTO product_sales VALUES("219","66","185","","","","1","1","669.64","0","12","80.36","750","2025-04-18 18:31:58","2025-05-02 15:43:09");
INSERT INTO product_sales VALUES("220","66","186","","","","1","1","937.5","0","12","112.5","1050","2025-04-18 18:31:58","2025-05-02 15:43:09");
INSERT INTO product_sales VALUES("221","67","79","","","","1","1","322.03","0","18","57.97","380","2025-04-18 18:33:47","2025-05-02 15:43:25");
INSERT INTO product_sales VALUES("222","67","78","","","","1","1","203.39","0","18","36.61","240","2025-04-18 18:33:47","2025-05-02 15:43:25");
INSERT INTO product_sales VALUES("223","67","77","","","","1","1","152.54","0","18","27.46","180","2025-04-18 18:33:47","2025-05-02 15:43:25");
INSERT INTO product_sales VALUES("224","68","302","","","","1","1","53.57","0","12","6.43","60","2025-04-18 18:36:31","2025-05-02 15:43:43");
INSERT INTO product_sales VALUES("225","69","17","","","","1","1","312.5","0","12","37.5","350","2025-04-18 18:39:33","2025-04-25 15:56:50");
INSERT INTO product_sales VALUES("226","70","302","","","","1","1","53.57","0","12","6.43","60","2025-04-18 18:40:52","2025-04-18 18:40:52");
INSERT INTO product_sales VALUES("227","71","334","","","","1","1","89.29","0","12","10.71","100","2025-04-18 18:41:49","2025-05-02 15:43:59");
INSERT INTO product_sales VALUES("228","72","5","","","","1","1","803.57","0","12","96.43","900","2025-04-18 18:43:48","2025-05-02 15:44:21");
INSERT INTO product_sales VALUES("229","73","334","","","","2","1","89.29","0","12","21.43","200","2025-04-18 18:46:23","2025-05-02 15:48:06");
INSERT INTO product_sales VALUES("230","74","302","","","","2","1","44.64","0","12","10.71","100","2025-04-18 18:50:00","2025-05-02 15:48:26");
INSERT INTO product_sales VALUES("231","75","302","","","","1","1","53.57","0","12","6.43","60","2025-04-18 18:50:32","2025-05-02 15:48:43");
INSERT INTO product_sales VALUES("232","76","302","","","","2","1","89.29","0","12","21.43","200","2025-04-18 18:52:02","2025-05-02 15:49:07");
INSERT INTO product_sales VALUES("233","77","39","","","","1","1","937.5","0","12","112.5","1050","2025-04-19 14:10:46","2025-05-02 15:49:21");
INSERT INTO product_sales VALUES("234","77","40","","","","1","1","1428.57","0","12","171.43","1600","2025-04-19 14:10:46","2025-05-02 15:49:21");
INSERT INTO product_sales VALUES("241","80","112","","","","5","1","211.86","0","18","190.68","1250","2025-04-24 11:46:31","2025-05-02 15:50:07");
INSERT INTO product_sales VALUES("242","80","213","","","","9","1","294.64","0","12","318.21","2970","2025-04-24 11:46:31","2025-05-02 15:50:07");
INSERT INTO product_sales VALUES("243","80","338","","","","217","1","98.21","0","12","2557.5","23870","2025-04-24 11:46:31","2025-05-02 15:50:07");
INSERT INTO product_sales VALUES("244","81","15","","","","1","1","223.21","0","12","26.79","250","2025-04-24 11:52:09","2025-05-02 15:50:36");
INSERT INTO product_sales VALUES("245","82","331","","","","1","1","1517.86","0","12","182.14","1700","2025-04-24 11:57:27","2025-05-02 15:50:51");
INSERT INTO product_sales VALUES("246","82","332","","","","1","1","1250","0","12","150","1400","2025-04-24 11:57:27","2025-05-02 15:50:51");
INSERT INTO product_sales VALUES("247","83","285","","","","1","1","2678.57","0","12","321.43","3000","2025-04-24 11:59:50","2025-05-02 15:51:08");
INSERT INTO product_sales VALUES("248","84","261","","","","1","1","1428.57","0","12","171.43","1600","2025-04-24 12:01:34","2025-05-02 15:51:24");
INSERT INTO product_sales VALUES("249","85","302","","","","1","1","44.64","0","12","5.36","50","2025-04-24 12:02:49","2025-05-02 15:51:39");
INSERT INTO product_sales VALUES("250","86","7","","","","1","1","357.14","0","12","42.86","400","2025-04-25 12:07:55","2025-05-02 15:51:52");
INSERT INTO product_sales VALUES("251","87","108","","","","12","1","169.49","0","18","366.1","2400","2025-04-25 12:46:17","2025-05-02 15:52:05");
INSERT INTO product_sales VALUES("252","88","358","","","","8","1","46.61","0","18","67.12","440","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("253","88","98","","","","1","1","110.17","0","18","19.83","130","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("254","88","134","","","","1","1","101.69","0","18","18.31","120","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("255","88","302","","","","32","1","49.11","0","12","188.57","1760","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("256","88","311","","","","11","1","22.32","0","12","29.46","275","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("257","88","312","","","","11","1","22.32","0","12","29.46","275","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("258","88","119","","","","1","1","3125","0","12","375","3500","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("259","88","118","","","","1","1","2678.57","0","12","321.43","3000","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO product_sales VALUES("263","90","300","","","","36","1","40.06","0","12","173.07","1615.32","2025-04-25 18:13:27","2025-05-02 15:53:23");
INSERT INTO product_sales VALUES("264","90","115","","","","1","1","2212.5","0","12","265.5","2478","2025-04-25 18:13:27","2025-05-02 15:53:23");
INSERT INTO product_sales VALUES("265","90","114","","","","1","1","1837.5","0","12","220.5","2058","2025-04-25 18:13:27","2025-05-02 15:53:24");
INSERT INTO product_sales VALUES("266","91","136","","","","1","1","508.47","0","18","91.53","600","2025-04-25 19:27:31","2025-05-02 15:53:57");
INSERT INTO product_sales VALUES("267","91","137","","","","1","1","635.59","0","18","114.41","750","2025-04-25 19:27:31","2025-05-02 15:53:57");
INSERT INTO product_sales VALUES("268","91","361","","","","3","1","127.12","0","18","68.64","450","2025-04-25 19:27:31","2025-05-02 15:53:57");
INSERT INTO product_sales VALUES("269","92","302","","","","2","1","53.57","0","12","12.86","120","2025-04-25 19:45:07","2025-05-02 15:54:32");
INSERT INTO product_sales VALUES("270","92","8","","","","1","1","401.79","0","12","48.21","450","2025-04-25 19:45:07","2025-05-02 15:54:32");
INSERT INTO product_sales VALUES("271","92","7","","","","1","1","312.5","0","12","37.5","350","2025-04-25 19:45:07","2025-05-02 15:54:32");
INSERT INTO product_sales VALUES("293","99","4","","","","1","1","1250","0","12","150","1400","2025-04-26 18:08:00","2025-05-02 15:55:07");
INSERT INTO product_sales VALUES("294","100","105","","","","1","1","84.75","0","18","15.25","100","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO product_sales VALUES("295","100","82","","","","1","1","101.69","0","18","18.31","120","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO product_sales VALUES("296","100","98","","","","1","1","101.69","0","18","18.31","120","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO product_sales VALUES("297","100","134","","","","1","1","84.75","0","18","15.25","100","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO product_sales VALUES("298","100","140","","","","1","1","973.21","0","12","116.79","1090","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO product_sales VALUES("299","100","183","","","","1","1","1044.64","0","12","125.36","1170","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO product_sales VALUES("300","101","132","","","","1","1","186.44","0","18","33.56","220","2025-04-26 20:08:18","2025-05-02 15:56:15");
INSERT INTO product_sales VALUES("301","101","103","","","","2","1","144.07","0","18","51.86","340","2025-04-26 20:08:18","2025-05-02 15:56:15");
INSERT INTO product_sales VALUES("302","101","106","","","","2","1","144.07","0","18","51.86","340","2025-04-26 20:08:18","2025-05-02 15:56:15");
INSERT INTO product_sales VALUES("303","101","137","","","","1","1","550.85","0","18","99.15","650","2025-04-26 20:08:18","2025-05-02 15:56:15");
INSERT INTO product_sales VALUES("304","101","138","","","","1","1","720.34","0","18","129.66","850","2025-04-26 20:08:18","2025-05-02 15:56:15");
INSERT INTO product_sales VALUES("305","102","137","","","","1","1","550.85","0","18","99.15","650","2025-04-28 11:38:16","2025-05-02 15:56:48");
INSERT INTO product_sales VALUES("306","102","138","","","","1","1","720.34","0","18","129.66","850","2025-04-28 11:38:16","2025-05-02 15:56:48");
INSERT INTO product_sales VALUES("307","103","337","","","","3","1","89.29","0","12","32.14","300","2025-04-28 11:40:14","2025-05-02 15:57:22");
INSERT INTO product_sales VALUES("308","104","134","","","","1","1","90","0","18","16.2","106.2","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("309","104","98","","","","1","1","90","0","18","16.2","106.2","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("310","104","96","","","","1","1","120","0","18","21.6","141.6","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("311","104","82","","","","1","1","120","0","18","21.6","141.6","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("312","104","81","","","","12","1","90","0","18","194.4","1274.4","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("313","104","276","","","","1","1","2050","0","12","246","2296","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("314","104","277","","","","1","1","2450","0","12","294","2744","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO product_sales VALUES("315","105","84","","","","15","1","67.8","0","18","183.05","1200","2025-04-28 17:44:36","2025-05-02 15:58:22");
INSERT INTO product_sales VALUES("316","105","94","","","","1","1","118.64","0","18","21.36","140","2025-04-28 17:44:36","2025-05-02 15:58:22");
INSERT INTO product_sales VALUES("317","105","97","","","","1","1","118.64","0","18","21.36","140","2025-04-28 17:44:36","2025-05-02 15:58:22");
INSERT INTO product_sales VALUES("318","105","133","","","","1","1","101.69","0","18","18.31","120","2025-04-28 17:44:36","2025-05-02 15:58:22");
INSERT INTO product_sales VALUES("319","105","40","","","","1","1","1250","0","12","150","1400","2025-04-28 17:44:36","2025-05-02 15:58:22");
INSERT INTO product_sales VALUES("320","105","39","","","","1","1","892.86","0","12","107.14","1000","2025-04-28 17:44:36","2025-05-02 15:58:22");
INSERT INTO product_sales VALUES("321","106","300","","","","18","1","49.11","0","12","106.07","990","2025-04-29 13:34:19","2025-06-06 14:01:11");
INSERT INTO product_sales VALUES("322","106","95","","","","1","1","144.07","0","18","25.93","170","2025-04-29 13:34:19","2025-06-06 14:01:11");
INSERT INTO product_sales VALUES("323","106","133","","","","1","1","101.69","0","18","18.31","120","2025-04-29 13:34:19","2025-06-06 14:01:11");
INSERT INTO product_sales VALUES("324","106","97","","","","1","1","101.69","0","18","18.31","120","2025-04-29 13:34:19","2025-06-06 14:01:11");
INSERT INTO product_sales VALUES("327","107","11","","","","1","1","2142.86","0","12","257.14","2400","2025-04-30 12:42:01","2025-04-30 12:51:04");
INSERT INTO product_sales VALUES("328","107","255","","","","1","1","2142.86","0","12","257.14","2400","2025-04-30 12:42:01","2025-04-30 12:51:04");
INSERT INTO product_sales VALUES("329","107","256","","","","1","1","974.58","0","18","175.42","1150","2025-04-30 12:42:01","2025-04-30 12:51:04");
INSERT INTO product_sales VALUES("330","107","257","","","","1","1","635.59","0","18","114.41","750","2025-04-30 12:42:01","2025-04-30 12:51:04");
INSERT INTO product_sales VALUES("331","108","302","","","","1","1","53.57","0","12","6.43","60","2025-04-30 13:01:53","2025-05-02 15:59:32");
INSERT INTO product_sales VALUES("332","108","337","","","","1","1","89.29","0","12","10.71","100","2025-04-30 13:01:53","2025-05-02 15:59:32");
INSERT INTO product_sales VALUES("333","108","358","","","","10","1","55.08","0","18","99.15","650","2025-04-30 13:01:53","2025-05-02 15:59:32");
INSERT INTO product_sales VALUES("334","109","13","","","","1","1","107.14","0","12","12.86","120","2025-04-30 13:11:42","2025-05-02 15:59:49");
INSERT INTO product_sales VALUES("339","111","316","","","","1","1","1313.56","0","18","236.44","1550","2025-04-30 18:04:50","2025-04-30 18:04:50");
INSERT INTO product_sales VALUES("340","111","317","","","","1","1","1694.92","0","18","305.08","2000","2025-04-30 18:04:50","2025-04-30 18:04:50");
INSERT INTO product_sales VALUES("341","111","97","","","","1","1","110.17","0","18","19.83","130","2025-04-30 18:04:50","2025-04-30 18:04:50");
INSERT INTO product_sales VALUES("342","111","133","","","","1","1","101.69","0","18","18.31","120","2025-04-30 18:04:50","2025-04-30 18:04:50");
INSERT INTO product_sales VALUES("343","112","87","","","","3","1","148.31","0","18","80.08","525","2025-04-30 18:19:25","2025-04-30 18:20:48");
INSERT INTO product_sales VALUES("344","112","86","","","","3","1","118.64","0","18","64.07","420","2025-04-30 18:19:25","2025-04-30 18:20:48");
INSERT INTO product_sales VALUES("345","112","85","","","","3","1","88.98","0","18","48.05","315","2025-04-30 18:19:25","2025-04-30 18:20:48");
INSERT INTO product_sales VALUES("346","113","300","","","","60","1","40.09","0","12","288.64","2694","2025-04-30 19:44:09","2025-05-02 16:00:32");
INSERT INTO product_sales VALUES("347","114","337","","","","1","1","89.29","0","12","10.71","100","2025-04-30 19:46:09","2025-04-30 19:46:09");
INSERT INTO product_sales VALUES("348","114","302","","","","1","1","53.57","0","12","6.43","60","2025-04-30 19:46:09","2025-04-30 19:46:09");
INSERT INTO product_sales VALUES("350","116","300","","","","4","1","49.11","0","12","23.57","220","2025-05-01 15:52:33","2025-05-29 18:01:24");
INSERT INTO product_sales VALUES("351","117","110","","","","1","1","296.61","0","18","53.39","350","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO product_sales VALUES("352","117","98","","","","1","1","127.12","0","18","22.88","150","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO product_sales VALUES("353","117","134","","","","1","1","110.17","0","18","19.83","130","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO product_sales VALUES("354","117","76","","","","1","1","338.98","0","18","61.02","400","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO product_sales VALUES("355","117","73","","","","1","1","228.81","0","18","41.19","270","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO product_sales VALUES("356","117","358","","","","25","1","50.85","0","18","228.81","1500","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO product_sales VALUES("357","118","97","","","","1","1","118.64","0","18","21.36","140","2025-05-01 19:10:31","2025-05-01 19:10:31");
INSERT INTO product_sales VALUES("358","118","133","","","","1","1","101.69","0","18","18.31","120","2025-05-01 19:10:31","2025-05-01 19:10:31");
INSERT INTO product_sales VALUES("359","118","76","","","","1","1","338.98","0","18","61.02","400","2025-05-01 19:10:31","2025-05-01 19:10:31");
INSERT INTO product_sales VALUES("360","118","73","","","","1","1","228.81","0","18","41.19","270","2025-05-01 19:10:31","2025-05-01 19:10:31");
INSERT INTO product_sales VALUES("373","121","17","","","","1","1","312.5","0","12","37.5","350","2025-05-05 18:02:51","2025-05-10 16:21:14");
INSERT INTO product_sales VALUES("376","123","300","","","","4","1","49.11","0","12","23.57","220","2025-05-05 18:32:12","2025-05-10 11:06:32");
INSERT INTO product_sales VALUES("377","123","133","","","","1","1","84.75","0","18","15.25","100","2025-05-05 18:32:12","2025-05-10 11:06:32");
INSERT INTO product_sales VALUES("378","123","97","","","","1","1","84.75","0","18","15.25","100","2025-05-05 18:32:12","2025-05-10 11:06:32");
INSERT INTO product_sales VALUES("379","123","185","","","","1","1","669.64","0","12","80.36","750","2025-05-05 18:32:12","2025-05-10 11:06:32");
INSERT INTO product_sales VALUES("380","123","186","","","","1","1","937.5","0","12","112.5","1050","2025-05-05 18:32:12","2025-05-10 11:06:32");
INSERT INTO product_sales VALUES("381","124","302","","","","1","1","53.57","0","12","6.43","60","2025-05-08 11:59:50","2025-05-10 11:04:55");
INSERT INTO product_sales VALUES("382","125","133","","","","1","1","84.75","0","18","15.25","100","2025-05-08 12:19:12","2025-05-31 19:53:59");
INSERT INTO product_sales VALUES("383","125","97","","","","1","1","93.22","0","18","16.78","110","2025-05-08 12:19:12","2025-05-31 19:53:59");
INSERT INTO product_sales VALUES("384","125","356","","","","1","1","500","0","18","90","590","2025-05-08 12:19:12","2025-05-31 19:53:59");
INSERT INTO product_sales VALUES("386","125","57","","","","1","1","1517.86","0","12","182.14","1700","2025-05-08 12:19:12","2025-05-31 19:53:59");
INSERT INTO product_sales VALUES("387","126","337","","","","1","1","89.29","0","12","10.71","100","2025-05-10 10:32:01","2025-05-10 11:02:37");
INSERT INTO product_sales VALUES("404","131","314","","","","3","1","35.71","0","12","12.86","120","2025-05-10 14:53:54","2025-05-10 14:53:54");
INSERT INTO product_sales VALUES("405","131","312","","","","1","1","26.79","0","12","3.21","30","2025-05-10 14:53:55","2025-05-10 14:53:55");
INSERT INTO product_sales VALUES("406","132","309","","","","1","1","7142.86","0","12","857.14","8000","2025-05-10 14:58:00","2025-05-10 14:58:00");
INSERT INTO product_sales VALUES("407","133","13","","","","1","1","90.18","0","12","10.82","101","2025-05-10 15:04:21","2025-05-10 15:04:21");
INSERT INTO product_sales VALUES("408","133","2","","","","1","1","1857.14","0","12","222.86","2080","2025-05-10 15:04:21","2025-05-10 15:04:21");
INSERT INTO product_sales VALUES("409","134","356","","","","1","1","25.42","0","18","4.58","30","2025-05-10 15:14:27","2025-05-10 15:14:27");
INSERT INTO product_sales VALUES("410","134","358","","","","1","1","50.85","0","18","9.15","60","2025-05-10 15:14:27","2025-05-10 15:14:27");
INSERT INTO product_sales VALUES("411","134","97","","","","1","1","118.64","0","18","21.36","140","2025-05-10 15:14:27","2025-05-10 15:14:27");
INSERT INTO product_sales VALUES("412","134","133","","","","1","1","101.69","0","18","18.31","120","2025-05-10 15:14:27","2025-05-10 15:14:27");
INSERT INTO product_sales VALUES("413","134","137","","","","1","1","635.59","0","18","114.41","750","2025-05-10 15:14:27","2025-05-10 15:14:27");
INSERT INTO product_sales VALUES("414","134","138","","","","1","1","762.71","0","18","137.29","900","2025-05-10 15:14:27","2025-05-10 15:14:27");
INSERT INTO product_sales VALUES("415","135","97","","","","1","1","110.17","0","18","19.83","130","2025-05-10 16:12:29","2025-05-17 16:54:05");
INSERT INTO product_sales VALUES("416","135","133","","","","1","1","101.69","0","18","18.31","120","2025-05-10 16:12:29","2025-05-17 16:54:05");
INSERT INTO product_sales VALUES("419","136","302","","","","1","1","44.64","0","12","5.36","50","2025-05-10 16:14:16","2025-05-10 16:14:16");
INSERT INTO product_sales VALUES("420","136","18","","","","1","1","223.21","0","12","26.79","250","2025-05-10 16:14:16","2025-05-10 16:14:16");
INSERT INTO product_sales VALUES("421","137","249","","","","1","1","1741.07","0","12","208.93","1950","2025-05-10 16:34:26","2025-05-10 16:34:26");
INSERT INTO product_sales VALUES("422","138","16","","","","1","1","312.5","0","12","37.5","350","2025-05-12 11:42:57","2025-05-12 11:42:57");
INSERT INTO product_sales VALUES("424","139","57","","","","1","1","1517.86","0","12","182.14","1700","2025-05-12 11:52:52","2025-05-31 19:55:14");
INSERT INTO product_sales VALUES("425","140","4","","","","1","1","1116.07","0","12","133.93","1250","2025-05-12 11:57:32","2025-05-12 11:57:32");
INSERT INTO product_sales VALUES("426","141","337","","","","1","1","89.29","0","12","10.71","100","2025-05-12 11:58:45","2025-05-12 11:58:45");
INSERT INTO product_sales VALUES("427","142","337","","","","1","1","89.29","0","12","10.71","100","2025-05-14 16:27:25","2025-05-14 16:27:25");
INSERT INTO product_sales VALUES("428","143","334","","","","1","1","89.29","0","12","10.71","100","2025-05-14 16:28:51","2025-05-14 16:28:51");
INSERT INTO product_sales VALUES("436","135","182","","","","1","1","2008.93","0","12","241.07","2250","2025-05-17 16:54:05","2025-05-17 16:54:05");
INSERT INTO product_sales VALUES("437","135","181","","","","1","1","1651.79","0","12","198.21","1850","2025-05-17 16:54:05","2025-05-17 16:54:05");
INSERT INTO product_sales VALUES("447","148","190","","","","2","1","71.43","0","12","17.14","160","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("448","148","66","","","","2","1","84.75","0","18","30.51","200","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("449","148","356","","","","19","1","25.42","0","18","86.95","570","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("450","148","82","","","","1","1","152.54","0","18","27.46","180","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("451","148","134","","","","1","1","127.12","0","18","22.88","150","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("452","148","98","","","","1","1","135.59","0","18","24.41","160","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("453","148","85","","","","1","1","110.17","0","18","19.83","130","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO product_sales VALUES("454","149","97","","","","1","1","84.75","0","18","15.25","100","2025-05-17 20:47:39","2025-05-17 20:47:39");
INSERT INTO product_sales VALUES("455","149","133","","","","1","1","84.75","0","18","15.25","100","2025-05-17 20:47:39","2025-05-17 20:47:39");
INSERT INTO product_sales VALUES("456","149","398","","","","1","1","1313.56","0","18","236.44","1550","2025-05-17 20:47:39","2025-05-17 20:47:39");
INSERT INTO product_sales VALUES("457","149","399","","","","1","1","1652.54","0","18","297.46","1950","2025-05-17 20:47:39","2025-05-17 20:47:39");
INSERT INTO product_sales VALUES("458","150","97","","","","1","1","110.17","0","18","19.83","130","2025-05-17 20:52:44","2025-05-17 20:52:44");
INSERT INTO product_sales VALUES("459","150","133","","","","1","1","101.69","0","18","18.31","120","2025-05-17 20:52:44","2025-05-17 20:52:44");
INSERT INTO product_sales VALUES("460","150","400","","","","1","1","1610.17","0","18","289.83","1900","2025-05-17 20:52:44","2025-05-17 20:52:44");
INSERT INTO product_sales VALUES("461","150","401","","","","1","1","1991.53","0","18","358.47","2350","2025-05-17 20:52:44","2025-05-17 20:52:44");
INSERT INTO product_sales VALUES("462","151","69","","","","1","1","144.07","0","18","25.93","170","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO product_sales VALUES("463","151","98","","","","1","1","152.54","0","18","27.46","180","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO product_sales VALUES("464","151","134","","","","1","1","127.12","0","18","22.88","150","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO product_sales VALUES("465","151","183","","","","1","1","1026.79","0","12","123.21","1150","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO product_sales VALUES("466","151","140","","","","1","1","848.21","0","12","101.79","950","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO product_sales VALUES("467","152","302","","","","2","1","44.64","0","12","10.71","100","2025-05-17 21:00:00","2025-05-17 21:00:00");
INSERT INTO product_sales VALUES("468","152","138","","","","1","1","762.71","0","18","137.29","900","2025-05-17 21:00:00","2025-05-17 21:00:00");
INSERT INTO product_sales VALUES("469","152","137","","","","1","1","508.47","0","18","91.53","600","2025-05-17 21:00:00","2025-05-17 21:00:00");
INSERT INTO product_sales VALUES("470","153","337","","","","1","1","89.29","0","12","10.71","100","2025-05-17 21:04:15","2025-05-17 21:04:15");
INSERT INTO product_sales VALUES("471","153","18","","","","1","1","223.21","0","12","26.79","250","2025-05-17 21:04:15","2025-05-17 21:04:15");
INSERT INTO product_sales VALUES("472","154","302","","","","1","1","53.57","0","12","6.43","60","2025-05-19 11:55:51","2025-05-19 11:55:51");
INSERT INTO product_sales VALUES("473","155","311","","","","13","1","23.21","0","12","36.21","338","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("474","155","312","","","","13","1","23.21","0","12","36.21","338","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("475","155","359","","","","20","1","29.66","0","18","106.78","700","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("476","155","98","","","","1","1","135.59","0","18","24.41","160","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("477","155","134","","","","1","1","110.17","0","18","19.83","130","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("478","155","110","","","","1","1","305.08","0","18","54.92","360","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("479","155","326","","","","1","1","2203.39","0","18","396.61","2600","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("480","155","327","","","","1","1","2584.75","0","18","465.25","3050","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO product_sales VALUES("481","156","358","","","","1","1","42.37","0","18","7.63","50","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("482","156","355","","","","8","1","33.9","0","18","48.81","320","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("483","156","300","","","","20","1","49.11","0","12","117.86","1100","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("484","156","97","","","","1","1","101.69","0","18","18.31","120","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("485","156","133","","","","1","1","93.22","0","18","16.78","110","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("486","156","185","","","","1","1","669.64","0","12","80.36","750","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("487","156","186","","","","1","1","937.5","0","12","112.5","1050","2025-05-19 15:19:14","2025-05-19 15:19:14");
INSERT INTO product_sales VALUES("488","157","338","","","","1","1","196.43","0","12","23.57","220","2025-05-20 12:56:39","2025-05-20 12:56:39");
INSERT INTO product_sales VALUES("489","157","9","","","","1","1","446.43","0","12","53.57","500","2025-05-20 12:56:39","2025-05-20 12:56:39");
INSERT INTO product_sales VALUES("490","158","246","","","","1","1","6071.43","0","12","728.57","6800","2025-05-20 19:42:26","2025-05-20 19:42:26");
INSERT INTO product_sales VALUES("491","159","2","","","","1","1","3125","0","12","375","3500","2025-05-22 12:35:12","2025-05-22 12:35:12");
INSERT INTO product_sales VALUES("492","160","355","","","","25","1","33.9","0","18","152.54","1000","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("493","160","82","","","","1","1","152.54","0","18","27.46","180","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("494","160","205","","","","1","1","669.64","0","12","80.36","750","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("495","160","407","","","","1","1","84.75","0","18","15.25","100","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("496","160","404","","","","1","1","84.75","0","18","15.25","100","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("497","160","405","","","","2","1","169.49","0","18","61.02","400","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("498","160","68","","","","1","1","3125","0","12","375","3500","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("499","160","65","","","","1","1","2651.79","0","12","318.21","2970","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO product_sales VALUES("508","162","10","","","","1","1","446.43","0","12","53.57","500","2025-05-22 18:43:06","2025-05-22 18:43:06");
INSERT INTO product_sales VALUES("509","163","337","","","","1","1","89.29","0","12","10.71","100","2025-05-22 19:36:58","2025-05-22 19:36:58");
INSERT INTO product_sales VALUES("514","165","402","","","","1","1","1525.42","0","18","274.58","1800","2025-05-22 19:59:17","2025-05-24 17:53:18");
INSERT INTO product_sales VALUES("515","165","403","","","","1","1","1864.41","0","18","335.59","2200","2025-05-22 19:59:17","2025-05-24 17:53:18");
INSERT INTO product_sales VALUES("523","167","292","","","","1","1","758.93","0","12","91.07","850","2025-05-24 17:38:08","2025-05-24 17:38:08");
INSERT INTO product_sales VALUES("524","165","97","","","","1","1","84.75","0","18","15.25","100","2025-05-24 17:40:20","2025-05-24 17:53:18");
INSERT INTO product_sales VALUES("525","165","133","","","","1","1","84.75","0","18","15.25","100","2025-05-24 17:40:20","2025-05-24 17:53:18");
INSERT INTO product_sales VALUES("538","169","97","","","","1","1","84.75","0","18","15.25","100","2025-05-24 17:55:15","2025-05-24 17:55:15");
INSERT INTO product_sales VALUES("539","169","133","","","","1","1","84.75","0","18","15.25","100","2025-05-24 17:55:15","2025-05-24 17:55:15");
INSERT INTO product_sales VALUES("540","169","319","","","","1","1","1610.17","0","18","289.83","1900","2025-05-24 17:55:15","2025-05-24 17:55:15");
INSERT INTO product_sales VALUES("541","169","318","","","","1","1","1440.68","0","18","259.32","1700","2025-05-24 17:55:15","2025-05-24 17:55:15");
INSERT INTO product_sales VALUES("542","170","306","","","","5","1","35.71","0","12","21.43","200","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("543","170","305","","","","5","1","35.71","0","12","21.43","200","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("544","170","98","","","","1","1","152.54","0","18","27.46","180","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("545","170","134","","","","1","1","127.12","0","18","22.88","150","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("546","170","138","","","","1","1","720.34","0","18","129.66","850","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("547","170","137","","","","1","1","550.85","0","18","99.15","650","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("548","170","82","","","","1","1","152.54","0","18","27.46","180","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("549","170","96","","","","1","1","161.02","0","18","28.98","190","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO product_sales VALUES("550","171","85","","","","1","1","127.12","0","18","22.88","150","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("551","171","303","","","","60","1","17.86","0","12","128.57","1200","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("552","171","76","","","","1","1","325.42","0","18","58.58","384","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("553","171","73","","","","1","1","225.42","0","18","40.58","266","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("554","171","136","","","","1","1","504.24","0","18","90.76","595","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("555","171","135","","","","1","1","368.64","0","18","66.36","435","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("556","171","345","","","","1","1","312.5","0","12","37.5","350","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("557","171","407","","","","1","1","84.75","0","18","15.25","100","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("558","171","404","","","","1","1","84.75","0","18","15.25","100","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("559","171","405","","","","2","1","211.86","0","18","76.27","500","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("560","171","175","","","","1","1","3964.29","0","12","475.71","4440","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("561","171","174","","","","1","1","3107.14","0","12","372.86","3480","2025-05-26 18:51:42","2025-05-26 18:52:59");
INSERT INTO product_sales VALUES("562","172","337","","","","1","1","89.29","0","12","10.71","100","2025-05-27 14:36:49","2025-05-27 14:36:49");
INSERT INTO product_sales VALUES("563","173","262","","","","1","1","1875","0","12","225","2100","2025-05-27 14:40:59","2025-05-27 14:40:59");
INSERT INTO product_sales VALUES("564","174","304","","","","11","1","17.86","0","12","23.57","220","2025-05-28 18:16:00","2025-05-28 18:16:00");
INSERT INTO product_sales VALUES("565","174","303","","","","11","1","17.86","0","12","23.57","220","2025-05-28 18:16:00","2025-05-28 18:16:00");
INSERT INTO product_sales VALUES("566","174","348","","","","2","1","211.86","0","18","76.27","500","2025-05-28 18:16:00","2025-05-28 18:16:00");
INSERT INTO product_sales VALUES("567","174","371","","","","1","1","2857.14","0","12","342.86","3200","2025-05-28 18:16:00","2025-05-28 18:16:00");
INSERT INTO product_sales VALUES("568","174","370","","","","1","1","2017.86","0","12","242.14","2260","2025-05-28 18:16:00","2025-05-28 18:16:00");
INSERT INTO product_sales VALUES("569","175","98","","","","1","1","127.12","0","18","22.88","150","2025-05-28 19:55:55","2025-05-28 19:55:55");
INSERT INTO product_sales VALUES("570","175","134","","","","1","1","127.12","0","18","22.88","150","2025-05-28 19:55:55","2025-05-28 19:55:55");
INSERT INTO product_sales VALUES("571","175","181","","","","1","1","1785.71","0","12","214.29","2000","2025-05-28 19:55:55","2025-05-28 19:55:55");
INSERT INTO product_sales VALUES("572","175","182","","","","1","1","2008.93","0","12","241.07","2250","2025-05-28 19:55:55","2025-05-28 19:55:55");
INSERT INTO product_sales VALUES("573","176","21","","","","4","1","17.86","0","12","8.57","80","2025-05-29 17:50:41","2025-05-30 10:49:15");
INSERT INTO product_sales VALUES("574","176","20","","","","6","1","93.75","0","12","67.5","630","2025-05-29 17:50:41","2025-05-30 10:49:15");
INSERT INTO product_sales VALUES("575","176","249","","","","1","1","2133.93","0","12","256.07","2390","2025-05-29 17:50:41","2025-05-30 10:49:15");
INSERT INTO product_sales VALUES("578","179","18","","","","1","1","267.86","0","12","32.14","300","2025-05-30 13:35:58","2025-05-30 13:35:58");
INSERT INTO product_sales VALUES("580","181","302","","","","1","1","53.57","0","12","6.43","60","2025-05-31 10:26:02","2025-05-31 10:26:02");
INSERT INTO product_sales VALUES("581","182","300","","","","14","1","44.64","0","12","75","700","2025-05-31 10:37:39","2025-05-31 10:37:39");
INSERT INTO product_sales VALUES("582","183","88","","","","1","1","144.07","0","18","25.93","170","2025-05-31 10:40:09","2025-05-31 10:40:09");
INSERT INTO product_sales VALUES("583","184","13","","","","1","1","107.14","0","12","12.86","120","2025-05-31 10:45:10","2025-05-31 10:45:10");
INSERT INTO product_sales VALUES("584","184","17","","","","1","1","312.5","0","12","37.5","350","2025-05-31 10:45:10","2025-05-31 10:45:10");
INSERT INTO product_sales VALUES("585","185","80","","","","1","1","127.12","0","18","22.88","150","2025-05-31 12:31:45","2025-05-31 12:31:45");
INSERT INTO product_sales VALUES("586","185","97","","","","1","1","118.64","0","18","21.36","140","2025-05-31 12:31:45","2025-05-31 12:31:45");
INSERT INTO product_sales VALUES("587","185","133","","","","1","1","101.69","0","18","18.31","120","2025-05-31 12:31:45","2025-05-31 12:31:45");
INSERT INTO product_sales VALUES("588","186","16","","","","1","1","312.5","0","12","37.5","350","2025-05-31 16:00:58","2025-05-31 16:16:15");
INSERT INTO product_sales VALUES("589","125","53","","","","1","1","1071.43","0","12","128.57","1200","2025-05-31 19:53:59","2025-05-31 19:53:59");
INSERT INTO product_sales VALUES("590","139","53","","","","1","1","1071.43","0","12","128.57","1200","2025-05-31 19:55:14","2025-05-31 19:55:14");
INSERT INTO product_sales VALUES("591","187","304","","","","11","1","17.86","0","12","23.57","220","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("592","187","303","","","","11","1","17.86","0","12","23.57","220","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("593","187","302","","","","4","1","49.11","0","12","23.57","220","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("594","187","300","","","","1","1","49.11","0","12","5.89","55","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("595","187","97","","","","1","1","118.64","0","18","21.36","140","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("596","187","133","","","","1","1","101.69","0","18","18.31","120","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("597","187","136","","","","1","1","593.22","0","18","106.78","700","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("598","187","135","","","","1","1","423.73","0","18","76.27","500","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("599","187","55","","","","1","1","1450.89","0","12","174.11","1625","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("600","187","57","","","","1","1","1607.14","0","12","192.86","1800","2025-05-31 20:00:05","2025-05-31 20:00:05");
INSERT INTO product_sales VALUES("601","188","80","","","","1","1","84.75","0","18","15.25","100","2025-05-31 20:34:46","2025-05-31 20:34:46");
INSERT INTO product_sales VALUES("602","188","180","","","","1","1","1339.29","0","12","160.71","1500","2025-05-31 20:34:46","2025-05-31 20:34:46");
INSERT INTO product_sales VALUES("603","188","179","","","","1","1","982.14","0","12","117.86","1100","2025-05-31 20:34:47","2025-05-31 20:34:47");
INSERT INTO product_sales VALUES("604","188","97","","","","1","1","84.75","0","18","15.25","100","2025-05-31 20:34:47","2025-05-31 20:34:47");
INSERT INTO product_sales VALUES("605","188","133","","","","1","1","84.75","0","18","15.25","100","2025-05-31 20:34:47","2025-05-31 20:34:47");
INSERT INTO product_sales VALUES("606","189","304","","","","11","1","13.39","0","12","17.68","165","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("607","189","303","","","","11","1","13.39","0","12","17.68","165","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("608","189","360","","","","1","1","46.61","0","18","8.39","55","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("609","189","358","","","","1","1","46.61","0","18","8.39","55","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("610","189","82","","","","1","1","122.03","0","18","21.97","144","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("611","189","97","","","","1","1","94.92","0","18","17.08","112","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("612","189","133","","","","1","1","81.36","0","18","14.64","96","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("613","189","359","","","","7","1","29.66","0","18","37.37","245","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("614","189","89","","","","1","1","138.14","0","18","24.86","163","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("615","189","90","","","","1","1","169.49","0","18","30.51","200","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("618","190","121","","","","1","1","4910.71","0","12","589.29","5500","2025-06-03 19:28:09","2025-06-03 19:28:09");
INSERT INTO product_sales VALUES("619","190","120","","","","1","1","3571.43","0","12","428.57","4000","2025-06-03 19:28:09","2025-06-03 19:28:09");
INSERT INTO product_sales VALUES("620","191","338","","","","4","1","151.79","0","12","72.86","680","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("621","191","306","","","","12","1","35.71","0","12","51.43","480","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("622","191","305","","","","12","1","35.71","0","12","51.43","480","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("623","191","209","","","","1","1","446.43","0","12","53.57","500","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("624","191","206","","","","1","1","446.43","0","12","53.57","500","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("625","191","139","","","","1","1","669.64","0","12","80.36","750","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("626","191","384","","","","1","1","276.79","0","12","33.21","310","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("627","191","390","","","","1","1","3571.43","0","12","428.57","4000","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("628","191","391","","","","1","1","4017.86","0","12","482.14","4500","2025-06-04 19:07:55","2025-06-04 19:07:55");
INSERT INTO product_sales VALUES("629","192","19","","","","1","1","151.79","0","12","18.21","170","2025-06-04 19:11:51","2025-06-04 19:11:51");
INSERT INTO product_sales VALUES("630","192","14","","","","1","1","151.79","0","12","18.21","170","2025-06-04 19:11:51","2025-06-04 19:11:51");
INSERT INTO product_sales VALUES("631","192","13","","","","1","1","107.14","0","12","12.86","120","2025-06-04 19:11:51","2025-06-04 19:11:51");
INSERT INTO product_sales VALUES("632","193","301","","","","2","1","49.11","0","12","11.79","110","2025-06-04 19:13:23","2025-06-04 19:13:23");
INSERT INTO product_sales VALUES("633","193","16","","","","1","1","303.57","0","12","36.43","340","2025-06-04 19:13:23","2025-06-04 19:13:23");
INSERT INTO product_sales VALUES("634","194","95","","","","1","1","118.64","0","18","21.36","140","2025-06-04 19:21:11","2025-06-04 19:21:11");
INSERT INTO product_sales VALUES("635","194","134","","","","1","1","101.69","0","18","18.31","120","2025-06-04 19:21:11","2025-06-04 19:21:11");
INSERT INTO product_sales VALUES("636","194","98","","","","1","1","118.64","0","18","21.36","140","2025-06-04 19:21:11","2025-06-04 19:21:11");
INSERT INTO product_sales VALUES("637","194","398","","","","1","1","1271.19","0","18","228.81","1500","2025-06-04 19:21:11","2025-06-04 19:21:11");
INSERT INTO product_sales VALUES("638","194","399","","","","1","1","1694.92","0","18","305.08","2000","2025-06-04 19:21:11","2025-06-04 19:21:11");
INSERT INTO product_sales VALUES("639","195","82","","","","1","1","152.54","0","18","27.46","180","2025-06-04 19:25:13","2025-06-06 13:13:04");
INSERT INTO product_sales VALUES("640","195","98","","","","1","1","144.07","0","18","25.93","170","2025-06-04 19:25:13","2025-06-06 13:13:04");
INSERT INTO product_sales VALUES("641","195","134","","","","1","1","127.12","0","18","22.88","150","2025-06-04 19:25:13","2025-06-06 13:13:04");
INSERT INTO product_sales VALUES("642","195","116","","","","1","1","3571.43","0","12","428.57","4000","2025-06-04 19:25:13","2025-06-06 13:13:04");
INSERT INTO product_sales VALUES("643","195","117","","","","1","1","4017.86","0","12","482.14","4500","2025-06-04 19:25:13","2025-06-06 13:13:04");
INSERT INTO product_sales VALUES("644","196","83","","","","1","1","76.27","0","18","13.73","90","2025-06-04 19:31:10","2025-06-04 19:31:10");
INSERT INTO product_sales VALUES("645","196","133","","","","1","1","101.69","0","18","18.31","120","2025-06-04 19:31:10","2025-06-04 19:31:10");
INSERT INTO product_sales VALUES("646","196","97","","","","1","1","118.64","0","18","21.36","140","2025-06-04 19:31:10","2025-06-04 19:31:10");
INSERT INTO product_sales VALUES("647","196","344","","","","1","1","267.86","0","12","32.14","300","2025-06-04 19:31:10","2025-06-04 19:31:10");
INSERT INTO product_sales VALUES("648","196","345","","","","1","1","312.5","0","12","37.5","350","2025-06-04 19:31:10","2025-06-04 19:31:10");
INSERT INTO product_sales VALUES("649","197","192","","","","1","1","1785.71","0","12","214.29","2000","2025-06-04 19:46:54","2025-06-04 19:46:54");
INSERT INTO product_sales VALUES("650","198","16","","","","1","1","312.5","0","12","37.5","350","2025-06-04 20:12:43","2025-06-04 20:12:43");
INSERT INTO product_sales VALUES("651","198","15","","","","1","1","178.57","0","12","21.43","200","2025-06-04 20:12:43","2025-06-04 20:12:43");
INSERT INTO product_sales VALUES("652","199","312","","","","12","1","26.79","0","12","38.57","360","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("653","199","311","","","","12","1","26.79","0","12","38.57","360","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("654","199","407","","","","1","1","127.12","0","18","22.88","150","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("655","199","404","","","","1","1","127.12","0","18","22.88","150","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("656","199","405","","","","2","1","169.49","0","18","61.02","400","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("657","199","322","","","","1","1","2118.64","0","18","381.36","2500","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("658","199","323","","","","1","1","2457.63","0","18","442.37","2900","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO product_sales VALUES("662","201","289","","","","1","1","2526.79","0","12","303.21","2830","2025-06-05 13:16:08","2025-06-05 13:16:08");
INSERT INTO product_sales VALUES("663","201","414","","","","1","1","133.93","0","12","16.07","150","2025-06-05 13:16:08","2025-06-05 13:16:08");
INSERT INTO product_sales VALUES("664","201","416","","","","1","1","910.71","0","12","109.29","1020","2025-06-05 13:16:08","2025-06-05 13:16:08");
INSERT INTO product_sales VALUES("665","195","23","","","","1","1","133.93","0","12","16.07","150","2025-06-06 13:13:04","2025-06-06 13:13:04");
INSERT INTO product_sales VALUES("666","106","179","","","","1","1","1071.43","0","12","128.57","1200","2025-06-06 14:01:11","2025-06-06 14:01:11");
INSERT INTO product_sales VALUES("667","106","180","","","","1","1","1428.57","0","12","171.43","1600","2025-06-06 14:01:11","2025-06-06 14:01:11");
INSERT INTO product_sales VALUES("668","202","115","","","","1","1","3214.29","0","12","385.71","3600","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("669","202","114","","","","1","1","2678.57","0","12","321.43","3000","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("670","202","356","","","","26","1","25.42","0","18","118.98","780","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("671","202","384","","","","1","1","285.71","0","12","34.29","320","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("672","202","346","","","","1","1","144.07","0","18","25.93","170","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("673","202","82","","","","1","1","129.66","0","18","23.34","153","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("674","202","98","","","","1","1","129.66","0","18","23.34","153","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("675","202","134","","","","1","1","105.08","0","18","18.92","124","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO product_sales VALUES("676","203","300","","","","1","1","44.64","0","12","5.36","50","2025-06-07 14:23:17","2025-06-07 19:24:44");
INSERT INTO product_sales VALUES("677","203","23","","","","5","1","89.29","0","12","53.57","500","2025-06-07 14:23:17","2025-06-07 19:24:44");
INSERT INTO product_sales VALUES("678","204","357","","","","1","1","33.9","0","18","6.1","40","2025-06-07 14:26:23","2025-06-07 14:26:23");
INSERT INTO product_sales VALUES("679","204","356","","","","2","1","25.42","0","18","9.15","60","2025-06-07 14:26:23","2025-06-07 14:26:23");
INSERT INTO product_sales VALUES("680","205","343","","","","1","1","223.21","0","12","26.79","250","2025-06-07 14:28:02","2025-06-07 14:28:02");
INSERT INTO product_sales VALUES("681","205","344","","","","1","1","267.86","0","12","32.14","300","2025-06-07 14:28:02","2025-06-07 14:28:02");
INSERT INTO product_sales VALUES("682","206","98","","","","1","1","127.12","0","18","22.88","150","2025-06-07 14:31:55","2025-06-07 14:31:55");
INSERT INTO product_sales VALUES("683","206","134","","","","1","1","127.12","0","18","22.88","150","2025-06-07 14:31:55","2025-06-07 14:31:55");
INSERT INTO product_sales VALUES("684","206","181","","","","1","1","1741.07","0","12","208.93","1950","2025-06-07 14:31:55","2025-06-07 14:31:55");
INSERT INTO product_sales VALUES("685","206","182","","","","1","1","1964.29","0","12","235.71","2200","2025-06-07 14:31:55","2025-06-07 14:31:55");
INSERT INTO product_sales VALUES("686","207","88","","","","10","1","110.17","0","18","198.31","1300","2025-06-07 14:40:12","2025-06-07 14:40:12");
INSERT INTO product_sales VALUES("687","207","82","","","","1","1","127.12","0","18","22.88","150","2025-06-07 14:40:12","2025-06-07 14:40:12");
INSERT INTO product_sales VALUES("688","207","98","","","","1","1","127.12","0","18","22.88","150","2025-06-07 14:40:12","2025-06-07 14:40:12");
INSERT INTO product_sales VALUES("689","207","134","","","","1","1","127.12","0","18","22.88","150","2025-06-07 14:40:12","2025-06-07 14:40:12");
INSERT INTO product_sales VALUES("690","207","140","","","","1","1","982.14","0","12","117.86","1100","2025-06-07 14:40:12","2025-06-07 14:40:12");
INSERT INTO product_sales VALUES("691","207","183","","","","1","1","1205.36","0","12","144.64","1350","2025-06-07 14:40:12","2025-06-07 14:40:12");
INSERT INTO product_sales VALUES("692","189","419","","","","1","1","1696.43","0","12","203.57","1900","2025-06-07 17:18:22","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("693","189","420","","","","1","1","1785.71","0","12","214.29","2000","2025-06-07 17:18:22","2025-06-12 16:09:45");
INSERT INTO product_sales VALUES("694","208","4","","","","1","1","1160.71","0","12","139.29","1300","2025-06-09 15:18:23","2025-06-09 15:18:23");
INSERT INTO product_sales VALUES("695","209","250","","","","1","1","1562.5","0","12","187.5","1750","2025-06-09 20:17:54","2025-06-11 22:53:45");
INSERT INTO product_sales VALUES("696","210","302","","","","1","1","53.57","0","12","6.43","60","2025-06-10 10:34:33","2025-06-10 10:34:33");
INSERT INTO product_sales VALUES("697","211","25","","","","1","1","232.14","0","12","27.86","260","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("698","211","94","","","","1","1","127.12","0","18","22.88","150","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("699","211","98","","","","1","1","152.54","0","18","27.46","180","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("700","211","134","","","","1","1","127.12","0","18","22.88","150","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("701","211","345","","","","1","1","357.14","0","12","42.86","400","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("702","211","424","","","","1","1","694.92","0","18","125.08","820","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("703","211","425","","","","1","1","932.2","0","18","167.8","1100","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("704","211","426","","","","1","1","1186.44","0","18","213.56","1400","2025-06-12 11:57:30","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("713","213","319","","","","1","1","1737.29","0","18","312.71","2050","2025-06-12 16:06:23","2025-06-12 16:10:06");
INSERT INTO product_sales VALUES("714","213","318","","","","1","1","1355.93","0","18","244.07","1600","2025-06-12 16:06:23","2025-06-12 16:10:06");
INSERT INTO product_sales VALUES("715","213","344","","","","1","1","178.57","0","12","21.43","200","2025-06-12 16:06:23","2025-06-12 16:10:06");
INSERT INTO product_sales VALUES("716","213","98","","","","1","1","110.17","0","18","19.83","130","2025-06-12 16:06:23","2025-06-12 16:10:06");
INSERT INTO product_sales VALUES("717","213","134","","","","1","1","101.69","0","18","18.31","120","2025-06-12 16:06:23","2025-06-12 16:10:06");
INSERT INTO product_sales VALUES("718","214","193","","","","1","1","2678.57","0","12","321.43","3000","2025-06-12 18:26:29","2025-06-12 18:26:29");
INSERT INTO product_sales VALUES("719","214","232","","","","1","1","3125","0","12","375","3500","2025-06-12 18:26:29","2025-06-12 18:26:29");
INSERT INTO product_sales VALUES("720","215","87","","","","1","1","161.02","0","18","28.98","190","2025-06-12 18:32:03","2025-06-12 18:42:48");
INSERT INTO product_sales VALUES("721","215","86","","","","2","1","152.54","0","18","54.92","360","2025-06-12 18:32:03","2025-06-12 18:42:48");
INSERT INTO product_sales VALUES("722","215","85","","","","6","1","105.93","0","18","114.41","750","2025-06-12 18:32:03","2025-06-12 18:42:48");
INSERT INTO product_sales VALUES("723","216","205","","","","1","1","714.29","0","12","85.71","800","2025-06-12 18:36:08","2025-06-12 18:36:08");
INSERT INTO product_sales VALUES("724","216","211","","","","1","1","669.64","0","12","80.36","750","2025-06-12 18:36:08","2025-06-12 18:36:08");
INSERT INTO product_sales VALUES("725","216","208","","","","1","1","669.64","0","12","80.36","750","2025-06-12 18:36:08","2025-06-12 18:36:08");
INSERT INTO product_sales VALUES("726","216","96","","","","1","1","169.49","0","18","30.51","200","2025-06-12 18:36:08","2025-06-12 18:36:08");
INSERT INTO product_sales VALUES("727","217","338","","","","8","1","178.57","0","12","171.43","1600","2025-06-12 18:37:28","2025-06-12 18:37:28");
INSERT INTO product_sales VALUES("728","217","242","","","","1","1","803.57","0","12","96.43","900","2025-06-12 18:37:28","2025-06-12 18:37:28");
INSERT INTO product_sales VALUES("730","218","3","","","","1","1","1741.07","0","12","208.93","1950","2025-06-12 19:13:16","2025-06-12 19:13:16");
INSERT INTO product_sales VALUES("731","219","245","","","","1","1","7589.29","0","12","910.71","8500","2025-06-14 13:28:07","2025-06-14 13:28:07");
INSERT INTO product_sales VALUES("732","220","304","","","","13","1","17.86","0","12","27.86","260","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("733","220","303","","","","13","1","17.86","0","12","27.86","260","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("734","220","302","","","","18","1","49.11","0","12","106.07","990","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("735","220","82","","","","1","1","152.54","0","18","27.46","180","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("736","220","71","","","","5","1","169.49","0","18","152.54","1000","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("737","220","98","","","","1","1","144.07","0","18","25.93","170","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("738","220","134","","","","1","1","118.64","0","18","21.36","140","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("739","220","166","","","","1","1","1785.71","0","12","214.29","2000","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("740","220","168","","","","1","1","2678.57","0","12","321.43","3000","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO product_sales VALUES("741","221","96","","","","1","1","177.97","0","18","32.03","210","2025-06-14 13:44:55","2025-06-14 13:44:55");
INSERT INTO product_sales VALUES("742","221","98","","","","1","1","152.54","0","18","27.46","180","2025-06-14 13:44:55","2025-06-14 13:44:55");
INSERT INTO product_sales VALUES("743","221","134","","","","1","1","127.12","0","18","22.88","150","2025-06-14 13:44:55","2025-06-14 13:44:55");
INSERT INTO product_sales VALUES("744","221","422","","","","1","1","813.56","0","18","146.44","960","2025-06-14 13:44:55","2025-06-14 13:44:55");
INSERT INTO product_sales VALUES("745","221","423","","","","1","1","1271.19","0","18","228.81","1500","2025-06-14 13:44:55","2025-06-14 13:44:55");
INSERT INTO product_sales VALUES("747","222","423","","","","1","1","1059.32","0","18","190.68","1250","2025-06-14 13:48:16","2025-08-08 18:23:00");
INSERT INTO product_sales VALUES("748","223","285","","","","1","1","2589.29","0","12","310.71","2900","2025-06-14 13:50:12","2025-06-14 13:50:12");
INSERT INTO product_sales VALUES("749","222","421","","","","1","1","635.59","0","18","114.41","750","2025-06-14 13:51:09","2025-08-08 18:23:00");
INSERT INTO product_sales VALUES("750","211","344","","","","1","1","303.57","0","12","36.43","340","2025-06-14 19:22:22","2025-06-14 19:23:34");
INSERT INTO product_sales VALUES("751","224","17","","","","1","1","312.5","0","12","37.5","350","2025-06-17 16:22:46","2025-06-17 16:23:45");
INSERT INTO product_sales VALUES("755","227","22","","","","1","1","44.64","0","12","5.36","50","2025-06-21 12:43:15","2025-06-21 12:43:15");
INSERT INTO product_sales VALUES("756","227","95","","","","1","1","135.59","0","18","24.41","160","2025-06-21 12:43:15","2025-06-21 12:43:15");
INSERT INTO product_sales VALUES("757","227","98","","","","1","1","135.59","0","18","24.41","160","2025-06-21 12:43:15","2025-06-21 12:43:15");
INSERT INTO product_sales VALUES("758","227","134","","","","1","1","110.17","0","18","19.83","130","2025-06-21 12:43:15","2025-06-21 12:43:15");
INSERT INTO product_sales VALUES("759","227","204","","","","2","1","848.21","0","12","203.57","1900","2025-06-21 12:43:15","2025-06-21 12:43:15");
INSERT INTO product_sales VALUES("760","228","55","","","","1","1","1250","0","12","150","1400","2025-06-21 16:33:10","2025-06-21 16:33:10");
INSERT INTO product_sales VALUES("761","228","57","","","","1","1","1428.57","0","12","171.43","1600","2025-06-21 16:33:10","2025-06-21 16:33:10");
INSERT INTO product_sales VALUES("762","229","82","","","","1","1","135.59","0","18","24.41","160","2025-06-21 18:15:02","2025-06-21 18:15:02");
INSERT INTO product_sales VALUES("763","229","98","","","","1","1","135.59","0","18","24.41","160","2025-06-21 18:15:02","2025-06-21 18:15:02");
INSERT INTO product_sales VALUES("764","229","134","","","","1","1","110.17","0","18","19.83","130","2025-06-21 18:15:02","2025-06-21 18:15:02");
INSERT INTO product_sales VALUES("765","229","434","","","","1","1","1728.81","0","18","311.19","2040","2025-06-21 18:15:02","2025-06-21 18:15:02");
INSERT INTO product_sales VALUES("766","229","433","","","","1","1","1279.66","0","18","230.34","1510","2025-06-21 18:15:02","2025-06-21 18:15:02");
INSERT INTO product_sales VALUES("767","230","15","","","","1","1","223.21","0","12","26.79","250","2025-06-21 18:17:30","2025-06-21 18:17:30");
INSERT INTO product_sales VALUES("768","231","320","","","","1","1","1279.66","0","18","230.34","1510","2025-06-21 18:24:36","2025-06-23 16:00:59");
INSERT INTO product_sales VALUES("769","231","321","","","","1","1","1694.92","0","18","305.08","2000","2025-06-21 18:24:36","2025-06-23 16:00:59");
INSERT INTO product_sales VALUES("770","231","98","","","","1","1","135.59","0","18","24.41","160","2025-06-21 18:24:36","2025-06-23 16:00:59");
INSERT INTO product_sales VALUES("771","231","134","","","","1","1","110.17","0","18","19.83","130","2025-06-21 18:24:36","2025-06-23 16:00:59");
INSERT INTO product_sales VALUES("773","231","337","","","","1","1","89.29","0","12","10.71","100","2025-06-23 16:00:59","2025-06-23 16:00:59");
INSERT INTO product_sales VALUES("774","232","98","","","","1","1","118.64","0","18","21.36","140","2025-06-28 17:03:28","2025-06-28 17:03:28");
INSERT INTO product_sales VALUES("775","232","134","","","","1","1","93.22","0","18","16.78","110","2025-06-28 17:03:28","2025-06-28 17:03:28");
INSERT INTO product_sales VALUES("776","232","43","","","","1","1","2053.57","0","12","246.43","2300","2025-06-28 17:03:28","2025-06-28 17:03:28");
INSERT INTO product_sales VALUES("777","232","42","","","","1","1","1741.07","0","12","208.93","1950","2025-06-28 17:03:28","2025-06-28 17:03:28");
INSERT INTO product_sales VALUES("778","233","133","","","","1","1","84.75","0","18","15.25","100","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("779","233","97","","","","1","1","93.22","0","18","16.78","110","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("780","233","105","","","","1","1","110.17","0","18","19.83","130","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("781","233","94","","","","1","1","110.17","0","18","19.83","130","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("782","233","96","","","","1","1","144.07","0","18","25.93","170","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("783","233","329","","","","1","1","2392.86","0","12","287.14","2680","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("784","233","328","","","","1","1","1946.43","0","12","233.57","2180","2025-06-28 17:09:26","2025-06-28 17:09:26");
INSERT INTO product_sales VALUES("785","234","442","","","","1","1","1785.71","0","12","214.29","2000","2025-06-30 19:11:31","2025-06-30 19:11:31");
INSERT INTO product_sales VALUES("786","235","185","","","","1","1","669.64","0","12","80.36","750","2025-07-01 12:09:26","2025-07-01 12:09:26");
INSERT INTO product_sales VALUES("787","235","184","","","","1","1","491.07","0","12","58.93","550","2025-07-01 12:09:26","2025-07-01 12:09:26");
INSERT INTO product_sales VALUES("788","236","190","","","","1","1","80.36","0","12","9.64","90","2025-07-01 13:51:55","2025-07-01 13:51:55");
INSERT INTO product_sales VALUES("789","237","220","","","","1","1","758.93","0","12","91.07","850","2025-07-01 14:56:04","2025-07-01 14:56:04");
INSERT INTO product_sales VALUES("790","238","338","","","","24","1","187.5","0","12","540","5040","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("791","238","205","","","","1","1","732.14","0","12","87.86","820","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("792","238","209","","","","1","1","491.07","0","12","58.93","550","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("793","238","206","","","","1","1","491.07","0","12","58.93","550","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("794","238","168","","","","1","1","3571.43","0","12","428.57","4000","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("795","238","167","","","","1","1","2678.57","0","12","321.43","3000","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("796","238","94","","","","9","1","110.17","0","18","178.47","1170","2025-07-04 21:58:05","2025-07-05 18:36:37");
INSERT INTO product_sales VALUES("797","239","359","","","","1","1","33.9","0","18","6.1","40","2025-07-05 18:44:32","2025-07-05 18:48:05");
INSERT INTO product_sales VALUES("798","239","331","","","","1","1","1607.14","0","12","192.86","1800","2025-07-05 18:44:32","2025-07-05 18:48:05");
INSERT INTO product_sales VALUES("799","239","330","","","","1","1","2008.93","0","12","241.07","2250","2025-07-05 18:44:32","2025-07-05 18:48:05");
INSERT INTO product_sales VALUES("800","239","95","","","","1","1","127.12","0","18","22.88","150","2025-07-05 18:44:32","2025-07-05 18:48:05");
INSERT INTO product_sales VALUES("801","239","133","","","","1","1","93.22","0","18","16.78","110","2025-07-05 18:44:32","2025-07-05 18:48:05");
INSERT INTO product_sales VALUES("802","239","404","","","","1","1","127.12","0","18","22.88","150","2025-07-05 18:48:05","2025-07-05 18:48:05");
INSERT INTO product_sales VALUES("803","240","404","","","","1","1","144.07","0","18","25.93","170","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("804","240","96","","","","1","1","127.12","0","18","22.88","150","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("805","240","360","","","","1","1","42.37","0","18","7.63","50","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("806","240","133","","","","1","1","101.69","0","18","18.31","120","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("807","240","352","","","","1","1","135.59","0","18","24.41","160","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("808","240","179","","","","1","1","937.5","0","12","112.5","1050","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("809","240","180","","","","1","1","1383.93","0","12","166.07","1550","2025-07-05 18:51:31","2025-07-05 18:51:31");
INSERT INTO product_sales VALUES("810","241","356","","","","10","1","25.42","0","18","45.76","300","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("811","241","80","","","","1","1","101.69","0","18","18.31","120","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("812","241","96","","","","1","1","177.97","0","18","32.03","210","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("813","241","407","","","","1","1","84.75","0","18","15.25","100","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("814","241","404","","","","1","1","144.07","0","18","25.93","170","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("815","241","405","","","","2","1","169.49","0","18","61.02","400","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("816","241","422","","","","1","1","762.71","0","18","137.29","900","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("817","241","421","","","","1","1","593.22","0","18","106.78","700","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO product_sales VALUES("818","242","302","","","","9","1","49.11","0","12","53.04","495","2025-07-05 19:38:24","2025-07-05 20:01:08");
INSERT INTO product_sales VALUES("819","242","359","","","","2","1","33.9","0","18","12.2","80","2025-07-05 19:38:24","2025-07-05 20:01:08");
INSERT INTO product_sales VALUES("820","242","185","","","","1","1","669.64","0","12","80.36","750","2025-07-05 19:38:24","2025-07-05 20:01:08");
INSERT INTO product_sales VALUES("821","242","184","","","","1","1","598.21","0","12","71.79","670","2025-07-05 19:38:24","2025-07-05 20:01:08");
INSERT INTO product_sales VALUES("822","242","304","","","","8","1","17.86","0","12","17.14","160","2025-07-05 20:01:08","2025-07-05 20:01:08");
INSERT INTO product_sales VALUES("823","242","303","","","","8","1","17.86","0","12","17.14","160","2025-07-05 20:01:08","2025-07-05 20:01:08");
INSERT INTO product_sales VALUES("824","243","4","","","","1","1","1160.71","0","12","139.29","1300","2025-07-09 17:24:45","2025-07-09 17:24:45");
INSERT INTO product_sales VALUES("825","244","15","","","","1","1","223.21","0","12","26.79","250","2025-07-11 15:33:55","2025-07-11 15:33:55");
INSERT INTO product_sales VALUES("826","244","16","","","","1","1","357.14","0","12","42.86","400","2025-07-11 15:33:55","2025-07-11 15:33:55");
INSERT INTO product_sales VALUES("830","248","358","","","","1","1","50.85","0","18","9.15","60","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO product_sales VALUES("831","248","360","","","","1","1","50.85","0","18","9.15","60","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO product_sales VALUES("832","248","133","","","","1","1","84.75","0","18","15.25","100","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO product_sales VALUES("833","248","404","","","","1","1","101.69","0","18","18.31","120","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO product_sales VALUES("834","248","436","","","","1","1","1450.89","0","12","174.11","1625","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO product_sales VALUES("835","248","435","","","","1","1","1191.96","0","12","143.04","1335","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO product_sales VALUES("836","249","136","","","","1","1","491.53","0","18","88.47","580","2025-07-12 19:34:15","2025-07-12 19:34:15");
INSERT INTO product_sales VALUES("837","249","135","","","","1","1","355.93","0","18","64.07","420","2025-07-12 19:34:15","2025-07-12 19:34:15");
INSERT INTO product_sales VALUES("838","250","303","","","","8","1","17.86","0","12","17.14","160","2025-07-12 20:25:16","2025-07-12 20:25:16");
INSERT INTO product_sales VALUES("839","250","304","","","","8","1","17.86","0","12","17.14","160","2025-07-12 20:25:16","2025-07-12 20:25:16");
INSERT INTO product_sales VALUES("840","250","428","","","","1","1","508.47","0","18","91.53","600","2025-07-12 20:25:16","2025-07-12 20:25:16");
INSERT INTO product_sales VALUES("841","250","427","","","","1","1","406.78","0","18","73.22","480","2025-07-12 20:25:16","2025-07-12 20:25:16");
INSERT INTO product_sales VALUES("842","251","430","","","","1","1","932.2","0","18","167.8","1100","2025-07-13 12:36:01","2025-07-13 12:37:03");
INSERT INTO product_sales VALUES("843","251","429","","","","1","1","677.97","0","18","122.03","800","2025-07-13 12:36:01","2025-07-13 12:37:03");
INSERT INTO product_sales VALUES("844","252","302","","","","3","1","53.57","0","12","19.29","180","2025-07-14 13:52:00","2025-07-14 14:02:34");
INSERT INTO product_sales VALUES("845","252","343","","","","1","1","223.21","0","12","26.79","250","2025-07-14 14:02:34","2025-07-14 14:02:34");
INSERT INTO product_sales VALUES("846","253","9","","","","1","1","535.71","0","12","64.29","600","2025-07-15 11:23:56","2025-07-15 11:23:56");
INSERT INTO product_sales VALUES("847","254","356","","","","2","1","25.42","0","18","9.15","60","2025-07-19 16:22:43","2025-07-19 18:23:53");
INSERT INTO product_sales VALUES("848","254","302","","","","6","1","49.11","0","12","35.36","330","2025-07-19 16:22:43","2025-07-19 18:23:53");
INSERT INTO product_sales VALUES("849","254","430","","","","1","1","847.46","0","18","152.54","1000","2025-07-19 16:22:43","2025-07-19 18:23:53");
INSERT INTO product_sales VALUES("850","254","429","","","","1","1","601.69","0","18","108.31","710","2025-07-19 16:22:43","2025-07-19 18:23:53");
INSERT INTO product_sales VALUES("851","255","404","","","","1","1","118.64","0","18","21.36","140","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("852","255","134","","","","1","1","118.64","0","18","21.36","140","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("853","255","60","","","","1","1","118.64","0","18","21.36","140","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("854","255","102","","","","1","1","127.12","0","18","22.88","150","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("855","255","359","","","","1","1","33.9","0","18","6.1","40","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("856","255","82","","","","1","1","135.59","0","18","24.41","160","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("857","255","421","","","","1","1","576.27","0","18","103.73","680","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("858","255","422","","","","1","1","720.34","0","18","129.66","850","2025-07-19 18:09:59","2025-07-19 18:09:59");
INSERT INTO product_sales VALUES("859","256","357","","","","2","1","42.37","0","18","15.25","100","2025-07-19 18:21:45","2025-07-19 19:24:48");
INSERT INTO product_sales VALUES("860","256","358","","","","1","1","50.85","0","18","9.15","60","2025-07-19 18:21:45","2025-07-19 19:24:48");
INSERT INTO product_sales VALUES("861","256","317","","","","1","1","1694.92","0","18","305.08","2000","2025-07-19 18:21:45","2025-07-19 19:24:48");
INSERT INTO product_sales VALUES("862","256","316","","","","1","1","1347.46","0","18","242.54","1590","2025-07-19 18:21:45","2025-07-19 19:24:48");
INSERT INTO product_sales VALUES("863","257","302","","","","1","1","53.57","0","12","6.43","60","2025-07-19 19:26:58","2025-07-19 19:30:09");
INSERT INTO product_sales VALUES("864","257","301","","","","1","1","53.57","0","12","6.43","60","2025-07-19 19:26:58","2025-07-19 19:30:09");
INSERT INTO product_sales VALUES("865","257","15","","","","1","1","294.64","0","12","35.36","330","2025-07-19 19:26:58","2025-07-19 19:30:09");
INSERT INTO product_sales VALUES("866","258","300","","","","38","1","49.11","0","12","223.93","2090","2025-07-19 19:28:22","2025-07-21 14:11:33");
INSERT INTO product_sales VALUES("867","259","302","","","","1","1","53.57","0","12","6.43","60","2025-07-26 15:46:43","2025-07-26 15:46:43");
INSERT INTO product_sales VALUES("868","260","13","","","","1","1","89.29","0","12","10.71","100","2025-07-31 19:08:53","2025-07-31 19:09:17");
INSERT INTO product_sales VALUES("869","261","97","","","","1","1","135.59","0","18","24.41","160","2025-07-31 20:02:49","2025-08-06 13:54:45");
INSERT INTO product_sales VALUES("870","261","133","","","","1","1","135.59","0","18","24.41","160","2025-07-31 20:02:49","2025-08-06 13:54:45");
INSERT INTO product_sales VALUES("871","261","401","","","","1","1","2186.44","0","18","393.56","2580","2025-07-31 20:02:49","2025-08-06 13:54:45");
INSERT INTO product_sales VALUES("872","261","400","","","","1","1","1694.92","0","18","305.08","2000","2025-07-31 20:02:49","2025-08-06 13:54:45");
INSERT INTO product_sales VALUES("873","262","97","","","","1","1","114.41","0","18","20.59","135","2025-08-02 18:58:26","2025-08-02 18:58:26");
INSERT INTO product_sales VALUES("874","262","133","","","","1","1","114.41","0","18","20.59","135","2025-08-02 18:58:26","2025-08-02 18:58:26");
INSERT INTO product_sales VALUES("875","262","209","","","","1","1","428.57","0","12","51.43","480","2025-08-02 18:58:26","2025-08-02 18:58:26");
INSERT INTO product_sales VALUES("876","262","330","","","","1","1","1830.36","0","12","219.64","2050","2025-08-02 18:58:26","2025-08-02 18:58:26");
INSERT INTO product_sales VALUES("877","262","332","","","","1","1","1071.43","0","12","128.57","1200","2025-08-02 18:58:26","2025-08-02 18:58:26");
INSERT INTO product_sales VALUES("878","263","303","","","","40","1","17.86","0","12","85.71","800","2025-08-02 18:59:06","2025-08-02 18:59:06");
INSERT INTO product_sales VALUES("879","264","96","","","","1","1","161.02","0","18","28.98","190","2025-08-02 19:02:10","2025-08-02 19:02:10");
INSERT INTO product_sales VALUES("880","264","98","","","","1","1","161.02","0","18","28.98","190","2025-08-02 19:02:10","2025-08-02 19:02:10");
INSERT INTO product_sales VALUES("881","264","134","","","","1","1","161.02","0","18","28.98","190","2025-08-02 19:02:10","2025-08-02 19:02:10");
INSERT INTO product_sales VALUES("882","264","136","","","","1","1","593.22","0","18","106.78","700","2025-08-02 19:02:10","2025-08-02 19:02:10");
INSERT INTO product_sales VALUES("883","264","135","","","","1","1","423.73","0","18","76.27","500","2025-08-02 19:02:10","2025-08-02 19:02:10");
INSERT INTO product_sales VALUES("884","265","303","","","","4","1","17.86","0","12","8.57","80","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO product_sales VALUES("885","265","69","","","","3","1","173.73","0","18","93.81","615","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO product_sales VALUES("886","265","67","","","","3","1","139.83","0","18","75.51","495","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO product_sales VALUES("887","265","422","","","","1","1","847.46","0","18","152.54","1000","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO product_sales VALUES("888","265","421","","","","1","1","686.44","0","18","123.56","810","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO product_sales VALUES("889","266","355","","","","10","1","30.51","0","18","54.92","360","2025-08-05 17:10:25","2025-08-05 17:10:25");
INSERT INTO product_sales VALUES("890","266","356","","","","10","1","24.58","0","18","44.24","290","2025-08-05 17:10:25","2025-08-05 17:10:25");
INSERT INTO product_sales VALUES("891","267","300","","","","2","1","44.64","0","12","10.71","100","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("892","267","301","","","","2","1","44.64","0","12","10.71","100","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("893","267","302","","","","2","1","44.64","0","12","10.71","100","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("894","267","337","","","","12","1","49.11","0","12","70.71","660","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("895","267","58","","","","1","1","889.83","0","18","160.17","1050","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("896","267","45","","","","1","1","762.71","0","18","137.29","900","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("897","267","212","","","","1","1","910.71","0","12","109.29","1020","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("898","267","229","","","","1","1","625","0","12","75","700","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("899","267","17","","","","2","1","214.29","0","12","51.43","480","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("900","267","2","","","","1","1","2500","0","12","300","2800","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("901","267","291","","","","1","1","3660.71","0","12","439.29","4100","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("902","267","104","","","","1","1","135.59","0","18","24.41","160","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("903","267","103","","","","1","1","110.17","0","18","19.83","130","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("904","267","102","","","","1","1","84.75","0","18","15.25","100","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("905","267","41","","","","1","1","1785.71","0","12","214.29","2000","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("906","267","38","","","","1","1","1339.29","0","12","160.71","1500","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("907","267","242","","","","1","1","625","0","12","75","700","2025-08-05 17:37:18","2025-10-04 18:39:14");
INSERT INTO product_sales VALUES("908","268","21","","","","2","1","17.86","0","12","4.29","40","2025-08-06 16:18:02","2025-08-06 16:34:51");
INSERT INTO product_sales VALUES("909","268","20","","","","3","1","107.14","0","12","38.57","360","2025-08-06 16:18:02","2025-08-06 16:34:51");
INSERT INTO product_sales VALUES("910","268","26","","","","24","1","26.79","0","12","77.14","720","2025-08-06 16:34:51","2025-08-06 16:34:51");
INSERT INTO product_sales VALUES("911","269","18","","","","1","1","160.71","0","12","19.29","180","2025-08-06 16:38:44","2025-08-06 16:38:44");
INSERT INTO product_sales VALUES("912","270","13","","","","3","1","89.29","0","12","32.14","300","2025-08-06 16:44:02","2025-08-06 17:15:05");
INSERT INTO product_sales VALUES("913","270","19","","","","1","1","98.21","0","12","11.79","110","2025-08-06 16:49:05","2025-08-06 17:15:05");
INSERT INTO product_sales VALUES("914","270","8","","","","1","1","321.43","0","12","38.57","360","2025-08-06 17:15:05","2025-08-06 17:15:05");
INSERT INTO product_sales VALUES("915","23","78","","","","1","1","169.49","0","18","30.51","200","2025-08-07 15:48:51","2025-08-07 15:48:51");
INSERT INTO product_sales VALUES("916","23","79","","","","1","1","288.14","0","18","51.86","340","2025-08-07 15:48:51","2025-08-07 15:48:51");
INSERT INTO product_sales VALUES("917","271","338","","","","1","1","133.93","0","12","16.07","150","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("918","271","109","","","","1","1","296.61","0","18","53.39","350","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("919","271","98","","","","1","1","127.12","0","18","22.88","150","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("920","271","134","","","","1","1","127.12","0","18","22.88","150","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("921","271","113","","","","1","1","4508.93","0","12","541.07","5050","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("922","271","76","","","","1","1","279.66","0","18","50.34","330","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("923","271","111","","","","1","1","3678.57","0","12","441.43","4120","2025-08-07 16:03:54","2025-08-07 16:03:54");
INSERT INTO product_sales VALUES("924","272","355","","","","3","1","33.9","0","18","18.31","120","2025-08-08 16:34:24","2025-08-08 16:34:24");
INSERT INTO product_sales VALUES("925","272","303","","","","4","1","17.86","0","12","8.57","80","2025-08-08 16:34:24","2025-08-08 16:34:24");
INSERT INTO product_sales VALUES("926","273","303","","","","12","1","17.86","0","12","25.71","240","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("927","273","304","","","","12","1","17.86","0","12","25.71","240","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("928","273","355","","","","4","1","33.9","0","18","24.41","160","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("929","273","97","","","","1","1","135.59","0","18","24.41","160","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("930","273","133","","","","1","1","135.59","0","18","24.41","160","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("931","273","461","","","","1","1","559.32","0","18","100.68","660","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("932","273","462","","","","1","1","491.53","0","18","88.47","580","2025-08-15 15:26:43","2025-08-15 15:26:43");
INSERT INTO product_sales VALUES("933","274","97","","","","1","1","84.75","0","18","15.25","100","2025-08-15 15:31:27","2025-08-15 15:31:27");
INSERT INTO product_sales VALUES("934","274","133","","","","1","1","84.75","0","18","15.25","100","2025-08-15 15:31:27","2025-08-15 15:31:27");
INSERT INTO product_sales VALUES("935","274","468","","","","1","1","1796.61","0","18","323.39","2120","2025-08-15 15:31:27","2025-08-15 15:31:27");
INSERT INTO product_sales VALUES("936","274","469","","","","1","1","1593.22","0","18","286.78","1880","2025-08-15 15:31:27","2025-08-15 15:31:27");
INSERT INTO product_sales VALUES("937","275","83","","","","6","1","76.27","0","18","82.37","540","2025-08-18 12:25:58","2025-08-18 12:25:58");
INSERT INTO product_sales VALUES("938","275","92","","","","6","1","139.83","0","18","151.02","990","2025-08-18 12:25:58","2025-08-18 12:25:58");
INSERT INTO product_sales VALUES("939","276","16","","","","1","1","312.5","0","12","37.5","350","2025-09-02 12:49:57","2025-09-02 12:49:57");
INSERT INTO product_sales VALUES("940","277","91","","","","2","1","101.69","0","18","36.61","240","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO product_sales VALUES("941","277","92","","","","2","1","131.36","0","18","47.29","310","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO product_sales VALUES("942","277","84","","","","2","1","63.56","0","18","22.88","150","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO product_sales VALUES("943","277","99","","","","5","1","105.08","0","18","94.58","620","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO product_sales VALUES("944","277","100","","","","4","1","144.07","0","18","103.73","680","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO product_sales VALUES("945","278","304","","","","8","1","17.86","0","12","17.14","160","2025-09-05 16:55:15","2025-09-05 16:55:15");
INSERT INTO product_sales VALUES("946","278","303","","","","8","1","17.86","0","12","17.14","160","2025-09-05 16:55:15","2025-09-05 16:55:15");
INSERT INTO product_sales VALUES("947","278","400","","","","1","1","1694.92","0","18","305.08","2000","2025-09-05 16:55:15","2025-09-05 16:55:15");
INSERT INTO product_sales VALUES("948","278","401","","","","1","1","2118.64","0","18","381.36","2500","2025-09-05 16:55:15","2025-09-05 16:55:15");
INSERT INTO product_sales VALUES("949","279","355","","","","1","1","33.9","0","18","6.1","40","2025-09-08 16:37:45","2025-09-13 18:34:01");
INSERT INTO product_sales VALUES("950","279","359","","","","19","1","33.9","0","18","115.93","760","2025-09-08 16:37:45","2025-09-13 18:34:01");
INSERT INTO product_sales VALUES("951","280","97","","","","1","1","127.12","0","18","22.88","150","2025-09-13 18:38:03","2025-09-13 18:38:03");
INSERT INTO product_sales VALUES("952","280","133","","","","1","1","127.12","0","18","22.88","150","2025-09-13 18:38:03","2025-09-13 18:38:03");
INSERT INTO product_sales VALUES("953","280","452","","","","1","1","1144.07","0","18","205.93","1350","2025-09-13 18:38:03","2025-09-13 18:38:03");
INSERT INTO product_sales VALUES("954","280","453","","","","1","1","1059.32","0","18","190.68","1250","2025-09-13 18:38:03","2025-09-13 18:38:03");
INSERT INTO product_sales VALUES("955","281","302","","","","20","1","49.11","0","12","117.86","1100","2025-09-15 14:38:29","2025-09-15 14:38:29");
INSERT INTO product_sales VALUES("956","282","7","","","","1","1","357.14","0","12","42.86","400","2025-09-16 17:03:42","2025-09-16 17:03:42");
INSERT INTO product_sales VALUES("957","283","347","","","","6","1","161.02","0","18","173.9","1140","2025-09-23 18:07:46","2025-10-03 18:07:46");
INSERT INTO product_sales VALUES("958","283","135","","","","2","1","364.41","0","18","131.19","860","2025-09-23 18:07:46","2025-10-03 18:07:46");
INSERT INTO product_sales VALUES("959","284","97","","","","1","1","135.59","0","18","24.41","160","2025-09-24 18:21:47","2025-10-03 18:21:47");
INSERT INTO product_sales VALUES("960","284","133","","","","1","1","135.59","0","18","24.41","160","2025-09-24 18:21:47","2025-10-03 18:21:47");
INSERT INTO product_sales VALUES("961","284","405","","","","2","1","169.49","0","18","61.02","400","2025-09-24 18:21:47","2025-10-03 18:21:47");
INSERT INTO product_sales VALUES("962","284","449","","","","1","1","1152.54","0","18","207.46","1360","2025-09-24 18:21:47","2025-10-03 18:21:47");
INSERT INTO product_sales VALUES("963","284","448","","","","1","1","1372.88","0","18","247.12","1620","2025-09-24 18:21:47","2025-10-03 18:21:47");
INSERT INTO product_sales VALUES("964","285","133","","","","1","1","127.12","0","18","22.88","150","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("965","285","97","","","","1","1","127.12","0","18","22.88","150","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("966","285","84","","","","6","1","76.27","0","18","82.37","540","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("967","285","80","","","","1","1","76.27","0","18","13.73","90","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("968","285","95","","","","1","1","152.54","0","18","27.46","180","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("969","285","136","","","","1","1","635.59","0","18","114.41","750","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("970","285","422","","","","1","1","711.86","0","18","128.14","840","2025-09-25 18:28:21","2025-10-03 18:28:21");
INSERT INTO product_sales VALUES("974","287","80","","","","1","1","110.17","0","18","19.83","130","2025-09-26 18:36:03","2025-10-03 18:36:03");
INSERT INTO product_sales VALUES("975","287","97","","","","1","1","135.59","0","18","24.41","160","2025-09-26 18:36:03","2025-10-03 18:36:03");
INSERT INTO product_sales VALUES("976","287","133","","","","1","1","135.59","0","18","24.41","160","2025-09-26 18:36:03","2025-10-03 18:36:03");
INSERT INTO product_sales VALUES("977","287","462","","","","1","1","508.47","0","18","91.53","600","2025-09-26 18:36:03","2025-10-03 18:36:03");
INSERT INTO product_sales VALUES("978","287","461","","","","1","1","508.47","0","18","91.53","600","2025-09-26 18:36:03","2025-10-03 18:36:03");
INSERT INTO product_sales VALUES("983","289","386","","","","1","1","428.57","0","5","21.43","450","2025-09-27 18:59:23","2025-10-03 19:05:04");
INSERT INTO product_sales VALUES("984","289","207","","","","1","1","571.43","0","5","28.57","600","2025-09-27 18:59:23","2025-10-03 19:05:04");
INSERT INTO product_sales VALUES("985","289","210","","","","1","1","571.43","0","5","28.57","600","2025-09-27 18:59:23","2025-10-03 19:05:04");
INSERT INTO product_sales VALUES("986","290","475","","","","9","1","152.54","0","18","247.12","1620","2025-09-29 18:59:49","2025-10-03 18:59:49");
INSERT INTO product_sales VALUES("987","290","474","","","","9","1","127.12","0","18","205.93","1350","2025-09-29 18:59:49","2025-10-03 18:59:49");
INSERT INTO product_sales VALUES("988","290","473","","","","39","1","101.69","0","18","713.9","4680","2025-09-29 18:59:49","2025-10-03 18:59:49");
INSERT INTO product_sales VALUES("989","290","472","","","","37","1","76.27","0","18","507.97","3330","2025-09-29 18:59:49","2025-10-03 18:59:49");
INSERT INTO product_sales VALUES("990","291","79","","","","1","1","322.03","0","18","57.97","380","2025-10-06 14:35:43","2025-10-06 14:35:43");
INSERT INTO product_sales VALUES("991","292","449","","","","1","1","1101.69","0","18","198.31","1300","2025-10-07 14:20:44","2025-10-07 14:20:44");
INSERT INTO product_sales VALUES("992","292","448","","","","1","1","1186.44","0","18","213.56","1400","2025-10-07 14:20:44","2025-10-07 14:20:44");
INSERT INTO product_sales VALUES("993","293","90","","","","8","1","180.08","0","18","259.32","1700","2025-10-07 14:24:20","2025-10-07 14:24:20");
INSERT INTO product_sales VALUES("994","294","427","","","","1","1","338.98","0","18","61.02","400","2025-10-09 14:52:36","2025-10-09 14:52:36");
INSERT INTO product_sales VALUES("995","294","428","","","","1","1","508.47","0","18","91.53","600","2025-10-09 14:52:36","2025-10-09 14:52:36");
INSERT INTO product_sales VALUES("996","295","462","","","","1","1","466.1","0","18","83.9","550","2025-10-09 14:55:24","2025-10-09 14:55:24");
INSERT INTO product_sales VALUES("997","295","461","","","","1","1","508.47","0","18","91.53","600","2025-10-09 14:55:24","2025-10-09 14:55:24");
INSERT INTO product_sales VALUES("998","296","453","","","","1","1","1008.47","0","18","181.53","1190","2025-10-09 17:15:34","2025-10-09 17:15:34");
INSERT INTO product_sales VALUES("999","296","452","","","","1","1","1152.54","0","18","207.46","1360","2025-10-09 17:15:34","2025-10-09 17:15:34");
INSERT INTO product_sales VALUES("1000","297","2","","","","1","1","3333.33","0","5","166.67","3500","2025-10-14 15:28:25","2025-10-14 15:28:25");
INSERT INTO product_sales VALUES("1001","298","2","","","","1","1","2761.9","0","5","138.1","2900","2025-10-14 15:28:56","2025-10-14 15:28:56");
INSERT INTO product_sales VALUES("1002","299","337","","","","1","1","95.24","0","5","4.76","100","2025-10-14 18:23:03","2025-11-03 12:20:33");
INSERT INTO product_sales VALUES("1003","300","2","","","","1","1","3428.57","0","5","171.43","3600","2025-10-16 16:46:50","2025-10-16 16:46:50");
INSERT INTO product_sales VALUES("1004","301","18","","","","1","1","238.1","0","5","11.9","250","2025-10-17 15:15:31","2025-11-03 12:19:52");
INSERT INTO product_sales VALUES("1008","304","20","","","","7","1","142.86","0","5","50","1050","2025-10-18 14:17:54","2025-10-18 14:17:54");
INSERT INTO product_sales VALUES("1009","305","300","","","","11","1","52.38","0","5","28.81","605","2025-10-18 14:18:10","2025-10-20 12:41:31");
INSERT INTO product_sales VALUES("1010","305","20","","","","4","1","142.86","0","5","28.57","600","2025-10-18 14:18:10","2025-10-20 12:41:31");
INSERT INTO product_sales VALUES("1011","306","475","","","","2","1","152.54","0","18","54.92","360","2025-10-18 17:15:20","2025-10-18 17:15:20");
INSERT INTO product_sales VALUES("1012","306","474","","","","10","1","127.12","0","18","228.81","1500","2025-10-18 17:15:20","2025-10-18 17:15:20");
INSERT INTO product_sales VALUES("1013","307","337","","","","1","1","95.24","0","5","4.76","100","2025-10-20 12:34:30","2025-11-03 12:18:18");
INSERT INTO product_sales VALUES("1014","308","2","","","","1","1","3333.33","0","5","166.67","3500","2025-10-20 12:49:15","2025-11-03 12:17:40");
INSERT INTO product_sales VALUES("1015","309","252","","","","1","1","2142.86","0","5","107.14","2250","2025-10-20 12:52:42","2025-11-03 12:16:42");
INSERT INTO product_sales VALUES("1016","310","97","","","","1","1","127.12","0","18","22.88","150","2025-10-20 13:20:33","2025-11-03 12:15:59");
INSERT INTO product_sales VALUES("1017","310","134","","","","1","1","169.49","0","18","30.51","200","2025-10-20 13:20:33","2025-11-03 12:15:59");
INSERT INTO product_sales VALUES("1018","310","343","","","","1","1","238.1","0","5","11.9","250","2025-10-20 13:20:33","2025-11-03 12:15:59");
INSERT INTO product_sales VALUES("1019","310","425","","","","1","1","847.46","0","18","152.54","1000","2025-10-20 13:20:33","2025-11-03 12:15:59");
INSERT INTO product_sales VALUES("1021","312","13","","","","1","1","133.33","0","5","6.67","140","2025-10-22 11:43:59","2025-11-03 12:15:19");
INSERT INTO product_sales VALUES("1022","312","302","","","","1","1","57.14","0","5","2.86","60","2025-10-22 11:43:59","2025-11-03 12:15:19");
INSERT INTO product_sales VALUES("1023","313","220","","","","1","1","952.38","0","5","47.62","1000","2025-10-27 11:20:45","2025-12-20 19:43:35");
INSERT INTO product_sales VALUES("1024","314","171","","","","1","1","1714.29","0","5","85.71","1800","2025-10-27 11:29:32","2025-10-31 19:22:31");
INSERT INTO product_sales VALUES("1025","314","172","","","","1","1","2285.71","0","5","114.29","2400","2025-10-27 11:29:32","2025-10-31 19:22:31");
INSERT INTO product_sales VALUES("1026","314","490","","","","2","1","214.29","0","5","21.43","450","2025-10-27 11:29:32","2025-10-31 19:22:31");
INSERT INTO product_sales VALUES("1027","314","491","","","","1","1","214.29","0","5","10.71","225","2025-10-27 11:29:32","2025-10-31 19:22:31");
INSERT INTO product_sales VALUES("1028","314","492","","","","1","1","214.29","0","5","10.71","225","2025-10-27 11:29:32","2025-10-31 19:22:31");
INSERT INTO product_sales VALUES("1029","315","358","","","","14","1","53.39","0","18","134.54","882","2025-10-27 16:11:12","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1030","315","92","","","","1","1","142.37","0","18","25.63","168","2025-10-27 16:11:12","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1031","315","303","","","","8","1","19.05","0","5","7.62","160","2025-10-28 17:51:50","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1032","315","304","","","","8","1","19.05","0","5","7.62","160","2025-10-28 17:51:50","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1033","315","89","","","","1","1","144.07","0","18","25.93","170","2025-10-28 17:51:50","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1034","315","134","","","","1","1","152.54","0","18","27.46","180","2025-10-28 17:51:50","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1035","315","98","","","","1","1","152.54","0","18","27.46","180","2025-10-28 17:51:50","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1036","315","546","","","","1","1","508.47","0","18","91.53","600","2025-10-29 19:33:08","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1037","315","545","","","","1","1","423.73","0","18","76.27","500","2025-10-29 19:33:08","2025-11-03 12:13:41");
INSERT INTO product_sales VALUES("1038","316","84","","","","2","1","84.75","0","18","30.51","200","2025-10-31 18:22:19","2025-10-31 18:22:19");
INSERT INTO product_sales VALUES("1039","316","89","","","","4","1","169.49","0","18","122.03","800","2025-10-31 18:22:19","2025-10-31 18:22:19");
INSERT INTO product_sales VALUES("1040","317","444","","","","1","1","1428.57","0","5","71.43","1500","2025-10-31 19:06:15","2025-10-31 19:06:15");
INSERT INTO product_sales VALUES("1041","318","83","","","","1","1","84.75","0","18","15.25","100","2025-11-01 12:21:01","2025-11-01 12:21:01");
INSERT INTO product_sales VALUES("1042","319","300","","","","2","1","57.14","0","5","5.71","120","2025-11-01 13:35:01","2025-11-01 13:35:58");
INSERT INTO product_sales VALUES("1043","320","134","","","","1","1","169.49","0","18","30.51","200","2025-11-01 14:59:31","2025-11-01 14:59:31");
INSERT INTO product_sales VALUES("1044","320","98","","","","1","1","169.49","0","18","30.51","200","2025-11-01 14:59:31","2025-11-01 14:59:31");
INSERT INTO product_sales VALUES("1045","320","425","","","","1","1","889.83","0","18","160.17","1050","2025-11-01 14:59:31","2025-11-01 14:59:31");
INSERT INTO product_sales VALUES("1046","320","426","","","","1","1","1144.07","0","18","205.93","1350","2025-11-01 14:59:31","2025-11-01 14:59:31");
INSERT INTO product_sales VALUES("1047","321","301","","","","1","1","57.14","0","5","2.86","60","2025-11-01 17:43:13","2025-11-03 12:12:20");
INSERT INTO product_sales VALUES("1048","322","303","","","","8","1","19.05","0","5","7.62","160","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO product_sales VALUES("1049","322","304","","","","8","1","19.05","0","5","7.62","160","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO product_sales VALUES("1050","322","133","","","","1","1","135.59","0","18","24.41","160","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO product_sales VALUES("1051","322","97","","","","1","1","135.59","0","18","24.41","160","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO product_sales VALUES("1052","322","547","","","","1","1","347.46","0","18","62.54","410","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO product_sales VALUES("1053","322","548","","","","1","1","423.73","0","18","76.27","500","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO product_sales VALUES("1054","323","301","","","","3","1","57.14","0","5","8.57","180","2025-11-01 19:51:08","2025-11-03 12:10:33");
INSERT INTO product_sales VALUES("1055","324","356","","","","2","1","25.42","0","18","9.15","60","2025-11-03 12:01:41","2025-11-03 12:01:41");
INSERT INTO product_sales VALUES("1056","324","357","","","","1","1","46.61","0","18","8.39","55","2025-11-03 12:01:41","2025-11-03 12:01:41");
INSERT INTO product_sales VALUES("1057","324","548","","","","1","1","423.73","0","18","76.27","500","2025-11-03 12:01:41","2025-11-03 12:01:41");
INSERT INTO product_sales VALUES("1058","324","547","","","","1","1","411.02","0","18","73.98","485","2025-11-03 12:01:41","2025-11-03 12:01:41");
INSERT INTO product_sales VALUES("1059","325","301","","","","1","1","57.14","0","5","2.86","60","2025-11-06 17:12:22","2025-11-06 17:12:22");
INSERT INTO product_sales VALUES("1060","326","305","","","","12","1","38.1","0","5","22.86","480","2025-11-06 17:58:04","2025-11-06 17:58:04");
INSERT INTO product_sales VALUES("1061","326","493","","","","2","1","495.24","0","5","49.52","1040","2025-11-06 17:58:04","2025-11-06 17:58:04");
INSERT INTO product_sales VALUES("1062","326","460","","","","1","1","644.07","0","18","115.93","760","2025-11-06 17:58:04","2025-11-06 17:58:04");
INSERT INTO product_sales VALUES("1063","326","459","","","","1","1","1016.95","0","18","183.05","1200","2025-11-06 17:58:04","2025-11-06 17:58:04");
INSERT INTO product_sales VALUES("1066","328","302","","","","1","1","57.14","0","5","2.86","60","2025-11-10 12:28:08","2025-11-10 12:28:08");
INSERT INTO product_sales VALUES("1067","328","295","","","","1","1","1619.05","0","5","80.95","1700","2025-11-10 12:28:08","2025-11-10 12:28:08");
INSERT INTO product_sales VALUES("1068","329","545","","","","1","1","533.9","0","18","96.1","630","2025-11-10 13:26:50","2025-11-10 13:26:50");
INSERT INTO product_sales VALUES("1069","329","546","","","","1","1","652.54","0","18","117.46","770","2025-11-10 13:26:50","2025-11-10 13:26:50");
INSERT INTO product_sales VALUES("1070","330","337","","","","1","1","95.24","0","5","4.76","100","2025-11-12 18:30:39","2025-11-12 18:30:39");
INSERT INTO product_sales VALUES("1075","332","545","","","","1","1","533.9","0","18","96.1","630","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1076","332","300","","","","2","1","52.38","0","5","5.24","110","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1077","332","337","","","","1","1","95.24","0","5","4.76","100","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1078","332","303","","","","10","1","19.05","0","5","9.52","200","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1079","332","305","","","","1","1","38.1","0","5","1.9","40","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1080","332","97","","","","1","1","135.59","0","18","24.41","160","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1081","332","133","","","","1","1","135.59","0","18","24.41","160","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1082","332","546","","","","1","1","677.97","0","18","122.03","800","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO product_sales VALUES("1083","333","254","","","","1","1","1714.29","0","5","85.71","1800","2025-11-18 14:26:40","2025-11-18 14:26:40");
INSERT INTO product_sales VALUES("1084","334","300","","","","4","1","52.38","0","5","10.48","220","2025-11-18 14:37:31","2025-11-18 14:37:31");
INSERT INTO product_sales VALUES("1085","335","96","","","","1","1","169.49","0","18","30.51","200","2025-11-20 14:17:41","2025-11-20 14:17:41");
INSERT INTO product_sales VALUES("1086","336","339","","","","9","1","25.42","0","18","41.19","270","2025-11-21 19:19:26","2025-11-21 19:19:26");
INSERT INTO product_sales VALUES("1087","336","356","","","","14","1","25.42","0","18","64.07","420","2025-11-21 19:19:26","2025-11-21 19:19:26");
INSERT INTO product_sales VALUES("1088","336","552","","","","1","1","364.41","0","18","65.59","430","2025-11-21 19:19:26","2025-11-21 19:19:26");
INSERT INTO product_sales VALUES("1089","336","551","","","","1","1","449.15","0","18","80.85","530","2025-11-21 19:19:26","2025-11-21 19:19:26");
INSERT INTO product_sales VALUES("1091","338","473","","","","1","1","169.49","0","18","30.51","200","2025-11-22 13:59:40","2025-11-22 13:59:40");
INSERT INTO product_sales VALUES("1092","339","302","","","","4","1","52.38","0","5","10.48","220","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO product_sales VALUES("1093","339","95","","","","1","1","127.12","0","18","22.88","150","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO product_sales VALUES("1094","339","97","","","","1","1","118.64","0","18","21.36","140","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO product_sales VALUES("1095","339","133","","","","1","1","118.64","0","18","21.36","140","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO product_sales VALUES("1096","339","556","","","","1","1","593.22","0","18","106.78","700","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO product_sales VALUES("1097","339","555","","","","1","1","720.34","0","18","129.66","850","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO product_sales VALUES("1098","340","358","","","","1","1","42.37","0","18","7.63","50","2025-11-22 17:57:07","2025-11-22 17:57:07");
INSERT INTO product_sales VALUES("1099","340","552","","","","1","1","296.61","0","18","53.39","350","2025-11-22 17:57:07","2025-11-22 17:57:07");
INSERT INTO product_sales VALUES("1100","340","551","","","","1","1","508.47","0","18","91.53","600","2025-11-22 17:57:07","2025-11-22 17:57:07");
INSERT INTO product_sales VALUES("1101","341","355","","","","1","1","33.9","0","18","6.1","40","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO product_sales VALUES("1102","341","133","","","","1","1","122.88","0","18","22.12","145","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO product_sales VALUES("1103","341","97","","","","1","1","122.88","0","18","22.12","145","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO product_sales VALUES("1104","341","568","","","","1","1","1016.95","0","18","183.05","1200","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO product_sales VALUES("1105","341","569","","","","1","1","1245.76","0","18","224.24","1470","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO product_sales VALUES("1106","342","97","","","","1","1","127.12","0","18","22.88","150","2025-11-22 18:04:57","2025-11-22 18:04:57");
INSERT INTO product_sales VALUES("1107","342","133","","","","1","1","127.12","0","18","22.88","150","2025-11-22 18:04:57","2025-11-22 18:04:57");
INSERT INTO product_sales VALUES("1108","342","545","","","","1","1","508.47","0","18","91.53","600","2025-11-22 18:04:57","2025-11-22 18:04:57");
INSERT INTO product_sales VALUES("1109","342","546","","","","1","1","593.22","0","18","106.78","700","2025-11-22 18:04:57","2025-11-22 18:04:57");
INSERT INTO product_sales VALUES("1110","343","96","","","","1","1","177.97","0","18","32.03","210","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO product_sales VALUES("1111","343","83","","","","1","1","76.27","0","18","13.73","90","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO product_sales VALUES("1112","343","133","","","","1","1","127.12","0","18","22.88","150","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO product_sales VALUES("1113","343","97","","","","1","1","127.12","0","18","22.88","150","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO product_sales VALUES("1114","343","578","","","","1","1","1523.81","0","5","76.19","1600","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO product_sales VALUES("1115","343","579","","","","1","1","1714.29","0","5","85.71","1800","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO product_sales VALUES("1116","344","495","","","","1","1","523.81","0","5","26.19","550","2025-11-22 19:19:46","2025-11-22 19:19:46");
INSERT INTO product_sales VALUES("1117","344","493","","","","2","1","523.81","0","5","52.38","1100","2025-11-22 19:19:46","2025-11-22 19:19:46");
INSERT INTO product_sales VALUES("1118","344","496","","","","1","1","571.43","0","5","28.57","600","2025-11-22 19:19:46","2025-11-22 19:19:46");
INSERT INTO product_sales VALUES("1119","344","94","","","","20","1","101.69","0","18","366.1","2400","2025-11-22 19:19:46","2025-11-22 19:19:46");
INSERT INTO product_sales VALUES("1120","345","547","","","","1","1","381.36","0","18","68.64","450","2025-11-22 20:02:20","2025-11-22 20:02:20");
INSERT INTO product_sales VALUES("1121","345","548","","","","1","1","466.1","0","18","83.9","550","2025-11-22 20:02:20","2025-11-22 20:02:20");
INSERT INTO product_sales VALUES("1122","345","545","","","","1","1","533.9","0","18","96.1","630","2025-11-22 20:02:20","2025-11-22 20:02:20");
INSERT INTO product_sales VALUES("1123","345","546","","","","1","1","652.54","0","18","117.46","770","2025-11-22 20:02:20","2025-11-22 20:02:20");
INSERT INTO product_sales VALUES("1124","346","79","","","","1","1","347.46","0","18","62.54","410","2025-11-23 12:20:09","2025-12-01 17:13:09");
INSERT INTO product_sales VALUES("1125","346","73","","","","1","1","237.29","0","18","42.71","280","2025-11-23 12:20:09","2025-12-01 17:13:09");
INSERT INTO product_sales VALUES("1126","346","302","","","","3","1","52.38","0","5","7.86","165","2025-11-23 12:20:09","2025-12-01 17:13:09");
INSERT INTO product_sales VALUES("1127","347","260","","","","1","1","1904.76","0","5","95.24","2000","2025-11-24 14:09:14","2025-11-24 14:09:14");
INSERT INTO product_sales VALUES("1128","348","303","","","","13","1","18.1","0","5","11.76","247","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1129","348","304","","","","13","1","17.14","0","5","11.14","234","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1130","348","355","","","","9","1","29.66","0","18","48.05","315","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1131","348","496","","","","1","1","523.81","0","5","26.19","550","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1132","348","493","","","","2","1","500","0","5","50","1050","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1133","348","419","","","","1","1","2019.05","0","5","100.95","2120","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1134","348","420","","","","1","1","2175.24","0","5","108.76","2284","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO product_sales VALUES("1135","349","303","","","","11","1","19.05","0","5","10.48","220","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1136","349","304","","","","11","1","19.05","0","5","10.48","220","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1137","349","573","","","","1","1","483.05","0","18","86.95","570","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1138","349","572","","","","1","1","322.03","0","18","57.97","380","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1139","349","554","","","","1","1","364.41","0","18","65.59","430","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1140","349","553","","","","1","1","440.68","0","18","79.32","520","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1141","349","559","","","","1","1","1779.66","0","18","320.34","2100","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1142","349","560","","","","1","1","1533.9","0","18","276.1","1810","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO product_sales VALUES("1152","351","422","","","","1","1","635.59","0","18","114.41","750","2025-11-28 13:58:15","2025-11-28 13:58:15");
INSERT INTO product_sales VALUES("1153","351","64","","","","1","1","211.86","0","18","38.14","250","2025-11-28 13:58:15","2025-11-28 13:58:15");
INSERT INTO product_sales VALUES("1154","352","358","","","","1","1","42.37","0","18","7.63","50","2025-11-28 18:09:21","2025-11-28 18:09:21");
INSERT INTO product_sales VALUES("1155","352","355","","","","1","1","29.66","0","18","5.34","35","2025-11-28 18:09:21","2025-11-28 18:09:21");
INSERT INTO product_sales VALUES("1156","352","133","","","","1","1","114.41","0","18","20.59","135","2025-11-28 18:09:21","2025-11-28 18:09:21");
INSERT INTO product_sales VALUES("1157","352","556","","","","1","1","601.69","0","18","108.31","710","2025-11-28 18:09:21","2025-11-28 18:09:21");
INSERT INTO product_sales VALUES("1158","352","555","","","","1","1","737.29","0","18","132.71","870","2025-11-28 18:09:21","2025-11-28 18:09:21");
INSERT INTO product_sales VALUES("1159","353","303","","","","12","1","19.05","0","5","11.43","240","2025-11-28 18:14:48","2025-11-28 18:14:48");
INSERT INTO product_sales VALUES("1160","354","300","","","","2","1","57.14","0","5","5.71","120","2025-11-28 18:17:38","2025-11-28 18:17:38");
INSERT INTO product_sales VALUES("1161","355","357","","","","35","1","40.68","0","18","256.27","1680","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1162","355","95","","","","3","1","156.78","0","18","84.66","555","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1163","355","98","","","","3","1","152.54","0","18","82.37","540","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1164","355","134","","","","3","1","156.78","0","18","84.66","555","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1165","355","42","","","","1","1","1904.76","0","5","95.24","2000","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1166","355","43","","","","1","1","2847.62","0","5","142.38","2990","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1167","355","304","","","","70","1","17.14","0","5","60","1260","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1168","355","303","","","","70","1","17.14","0","5","60","1260","2025-11-28 21:09:56","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1169","355","307","","","","70","1","17.14","0","5","60","1260","2025-11-28 21:28:17","2025-12-03 17:35:06");
INSERT INTO product_sales VALUES("1170","356","303","","","","6","1","19.05","0","5","5.71","120","2025-11-29 19:41:54","2025-11-29 19:41:54");
INSERT INTO product_sales VALUES("1171","357","13","","","","1","1","95.24","0","5","4.76","100","2025-11-29 20:05:06","2025-11-29 20:05:06");
INSERT INTO product_sales VALUES("1172","358","302","","","","10","1","52.38","0","5","26.19","550","2025-11-29 20:06:26","2025-11-29 20:06:26");
INSERT INTO product_sales VALUES("1173","359","94","","","","1","1","84.75","0","18","15.25","100","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1174","359","97","","","","1","1","84.75","0","18","15.25","100","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1175","359","133","","","","1","1","84.75","0","18","15.25","100","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1176","359","527","","","","1","1","1271.19","0","18","228.81","1500","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1177","359","526","","","","1","1","508.47","0","18","91.53","600","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1178","359","375","","","","1","1","1476.19","0","5","73.81","1550","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1179","359","374","","","","1","1","1285.71","0","5","64.29","1350","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO product_sales VALUES("1180","360","292","","","","1","1","876.19","0","5","43.81","920","2025-11-29 20:26:39","2025-11-29 20:26:39");
INSERT INTO product_sales VALUES("1181","361","543","","","","1","1","38.14","0","18","6.86","45","2025-11-29 20:29:48","2025-11-29 20:29:48");
INSERT INTO product_sales VALUES("1182","361","547","","","","1","1","385.59","0","18","69.41","455","2025-11-29 20:29:48","2025-11-29 20:29:48");
INSERT INTO product_sales VALUES("1183","361","548","","","","1","1","423.73","0","18","76.27","500","2025-11-29 20:29:48","2025-11-29 20:29:48");
INSERT INTO product_sales VALUES("1184","362","572","","","","1","1","338.98","0","18","61.02","400","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO product_sales VALUES("1185","362","96","","","","1","1","220.34","0","18","39.66","260","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO product_sales VALUES("1186","362","98","","","","1","1","144.07","0","18","25.93","170","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO product_sales VALUES("1187","362","134","","","","1","1","144.07","0","18","25.93","170","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO product_sales VALUES("1188","362","549","","","","1","1","2033.9","0","18","366.1","2400","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO product_sales VALUES("1189","362","550","","","","1","1","2203.39","0","18","396.61","2600","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO product_sales VALUES("1190","363","300","","","","12","1","52.38","0","5","31.43","660","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO product_sales VALUES("1191","363","355","","","","1","1","33.9","0","18","6.1","40","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO product_sales VALUES("1192","363","97","","","","1","1","135.59","0","18","24.41","160","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO product_sales VALUES("1193","363","133","","","","1","1","135.59","0","18","24.41","160","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO product_sales VALUES("1194","363","422","","","","1","1","677.97","0","18","122.03","800","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO product_sales VALUES("1195","363","423","","","","1","1","1135.59","0","18","204.41","1340","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO product_sales VALUES("1196","364","303","","","","9","1","19.05","0","5","8.57","180","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO product_sales VALUES("1197","364","304","","","","9","1","19.05","0","5","8.57","180","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO product_sales VALUES("1198","364","97","","","","1","1","127.12","0","18","22.88","150","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO product_sales VALUES("1199","364","133","","","","1","1","127.12","0","18","22.88","150","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO product_sales VALUES("1200","364","139","","","","1","1","704.76","0","5","35.24","740","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO product_sales VALUES("1201","365","303","","","","1","1","19.05","0","5","0.95","20","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO product_sales VALUES("1202","365","304","","","","1","1","19.05","0","5","0.95","20","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO product_sales VALUES("1203","365","356","","","","1","1","25.42","0","18","4.58","30","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO product_sales VALUES("1204","365","78","","","","1","1","254.24","0","18","45.76","300","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO product_sales VALUES("1205","365","79","","","","1","1","322.03","0","18","57.97","380","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO product_sales VALUES("1206","366","303","","","","8","1","19.05","0","5","7.62","160","2025-12-01 17:38:10","2025-12-01 17:38:10");
INSERT INTO product_sales VALUES("1207","366","463","","","","1","1","466.1","0","18","83.9","550","2025-12-01 17:38:10","2025-12-01 17:38:10");
INSERT INTO product_sales VALUES("1208","366","464","","","","1","1","381.36","0","18","68.64","450","2025-12-01 17:38:10","2025-12-01 17:38:10");
INSERT INTO product_sales VALUES("1209","367","581","","","","1","1","1904.76","0","5","95.24","2000","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO product_sales VALUES("1210","367","580","","","","1","1","1180.95","0","5","59.05","1240","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO product_sales VALUES("1211","367","357","","","","1","1","42.37","0","18","7.63","50","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO product_sales VALUES("1212","367","95","","","","1","1","127.12","0","18","22.88","150","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO product_sales VALUES("1213","367","97","","","","1","1","110.17","0","18","19.83","130","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO product_sales VALUES("1214","367","133","","","","1","1","110.17","0","18","19.83","130","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO product_sales VALUES("1215","368","398","","","","1","1","1355.93","0","18","244.07","1600","2025-12-01 19:02:58","2025-12-01 19:02:58");
INSERT INTO product_sales VALUES("1216","368","399","","","","1","1","1610.17","0","18","289.83","1900","2025-12-01 19:02:58","2025-12-01 19:02:58");
INSERT INTO product_sales VALUES("1217","369","385","","","","1","1","285.71","0","5","14.29","300","2025-12-02 14:24:02","2025-12-02 14:24:02");
INSERT INTO product_sales VALUES("1218","369","97","","","","1","1","127.12","0","18","22.88","150","2025-12-02 14:24:02","2025-12-02 14:24:02");
INSERT INTO product_sales VALUES("1219","369","133","","","","1","1","127.12","0","18","22.88","150","2025-12-02 14:24:02","2025-12-02 14:24:02");
INSERT INTO product_sales VALUES("1220","369","423","","","","1","1","1186.44","0","18","213.56","1400","2025-12-02 14:24:02","2025-12-02 14:24:02");
INSERT INTO product_sales VALUES("1221","370","413","","","","1","1","123.81","0","5","6.19","130","2025-12-02 18:54:02","2025-12-02 18:54:02");
INSERT INTO product_sales VALUES("1222","370","414","","","","1","1","123.81","0","5","6.19","130","2025-12-02 18:54:02","2025-12-02 18:54:02");
INSERT INTO product_sales VALUES("1223","370","4","","","","1","1","1019.05","0","5","50.95","1070","2025-12-02 18:54:02","2025-12-02 18:54:02");
INSERT INTO product_sales VALUES("1224","371","84","","","","18","1","76.27","0","18","247.12","1620","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1226","371","495","","","","1","1","523.81","0","5","26.19","550","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1227","371","493","","","","2","1","523.81","0","5","52.38","1100","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1228","371","483","","","","1","1","1809.52","0","5","90.48","1900","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1229","371","482","","","","1","1","1600","0","5","80","1680","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1230","371","515","","","","1","1","1949.15","0","18","350.85","2300","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1231","371","514","","","","1","1","1567.8","0","18","282.2","1850","2025-12-03 12:18:54","2025-12-03 12:22:30");
INSERT INTO product_sales VALUES("1232","372","303","","","","11","1","19.05","0","5","10.48","220","2025-12-03 16:46:44","2025-12-03 16:46:44");
INSERT INTO product_sales VALUES("1233","372","98","","","","1","1","161.02","0","18","28.98","190","2025-12-03 16:46:44","2025-12-03 16:46:44");
INSERT INTO product_sales VALUES("1234","372","134","","","","1","1","161.02","0","18","28.98","190","2025-12-03 16:46:44","2025-12-03 16:46:44");
INSERT INTO product_sales VALUES("1235","372","382","","","","1","1","3428.57","0","5","171.43","3600","2025-12-03 16:46:44","2025-12-03 16:46:44");
INSERT INTO product_sales VALUES("1236","372","381","","","","1","1","2857.14","0","5","142.86","3000","2025-12-03 16:46:44","2025-12-03 16:46:44");
INSERT INTO product_sales VALUES("1237","373","302","","","","12","1","52.38","0","5","31.43","660","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1238","373","357","","","","1","1","42.37","0","18","7.63","50","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1239","373","95","","","","1","1","144.07","0","18","25.93","170","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1240","373","98","","","","1","1","144.07","0","18","25.93","170","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1241","373","134","","","","1","1","144.07","0","18","25.93","170","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1242","373","400","","","","1","1","1822.03","0","18","327.97","2150","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1243","373","401","","","","1","1","1889.83","0","18","340.17","2230","2025-12-03 16:56:43","2025-12-03 16:56:43");
INSERT INTO product_sales VALUES("1244","374","80","","","","1","1","101.69","0","18","18.31","120","2025-12-03 17:08:23","2025-12-03 17:08:23");
INSERT INTO product_sales VALUES("1245","374","133","","","","1","1","135.59","0","18","24.41","160","2025-12-03 17:08:23","2025-12-03 17:08:23");
INSERT INTO product_sales VALUES("1246","374","97","","","","1","1","135.59","0","18","24.41","160","2025-12-03 17:08:23","2025-12-03 17:08:23");
INSERT INTO product_sales VALUES("1247","374","540","","","","1","1","1872.88","0","18","337.12","2210","2025-12-03 17:08:23","2025-12-03 17:08:23");
INSERT INTO product_sales VALUES("1248","374","541","","","","1","1","2033.9","0","18","366.1","2400","2025-12-03 17:08:23","2025-12-03 17:08:23");
INSERT INTO product_sales VALUES("1258","376","473","","","","4","1","144.07","0","18","103.73","680","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1259","376","86","","","","6","1","194.92","0","18","210.51","1380","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1260","376","87","","","","2","1","245.76","0","18","88.47","580","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1261","376","110","","","","1","1","338.98","0","18","61.02","400","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1263","376","495","","","","1","1","619.05","0","5","30.95","650","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1264","376","493","","","","2","1","528.57","0","5","52.86","1110","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1265","376","487","","","","1","1","2428.57","0","5","121.43","2550","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1266","376","486","","","","1","1","1904.76","0","5","95.24","2000","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1267","377","287","","","","1","1","11428.57","0","5","571.43","12000","2025-12-04 19:08:11","2025-12-04 19:08:11");
INSERT INTO product_sales VALUES("1268","378","285","","","","1","1","1904.76","0","5","95.24","2000","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1270","378","475","","","","8","1","169.49","0","18","244.07","1600","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1271","378","98","","","","2","1","135.59","0","18","48.81","320","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1272","378","134","","","","2","1","135.59","0","18","48.81","320","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1273","378","87","","","","5","1","305.08","0","18","274.58","1800","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1274","378","139","","","","1","1","714.29","0","5","35.71","750","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1275","378","55","","","","1","1","1619.05","0","5","80.95","1700","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1276","378","57","","","","1","1","1914.29","0","5","95.71","2010","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1277","379","304","","","","9","1","19.05","0","5","8.57","180","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO product_sales VALUES("1278","379","303","","","","9","1","19.05","0","5","8.57","180","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO product_sales VALUES("1279","379","97","","","","1","1","135.59","0","18","24.41","160","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO product_sales VALUES("1280","379","133","","","","1","1","135.59","0","18","24.41","160","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO product_sales VALUES("1281","379","547","","","","1","1","355.93","0","18","64.07","420","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO product_sales VALUES("1282","379","548","","","","1","1","423.73","0","18","76.27","500","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO product_sales VALUES("1283","380","96","","","","1","1","211.86","0","18","38.14","250","2025-12-05 20:03:21","2025-12-05 20:03:21");
INSERT INTO product_sales VALUES("1284","381","356","","","","1","1","25.42","0","18","4.58","30","2025-12-05 20:08:57","2025-12-05 20:08:57");
INSERT INTO product_sales VALUES("1285","381","569","","","","1","1","1271.19","0","18","228.81","1500","2025-12-05 20:08:57","2025-12-05 20:08:57");
INSERT INTO product_sales VALUES("1286","381","568","","","","1","1","991.53","0","18","178.47","1170","2025-12-05 20:08:57","2025-12-05 20:08:57");
INSERT INTO product_sales VALUES("1287","382","260","","","","1","1","1714.29","0","5","85.71","1800","2025-12-06 17:27:15","2025-12-06 17:27:15");
INSERT INTO product_sales VALUES("1288","383","356","","","","1","1","25.42","0","18","4.58","30","2025-12-06 17:31:41","2025-12-06 17:31:41");
INSERT INTO product_sales VALUES("1289","383","355","","","","1","1","33.9","0","18","6.1","40","2025-12-06 17:31:41","2025-12-06 17:31:41");
INSERT INTO product_sales VALUES("1290","384","304","","","","11","1","19.05","0","5","10.48","220","2025-12-06 17:38:36","2025-12-06 17:38:36");
INSERT INTO product_sales VALUES("1291","384","303","","","","11","1","19.05","0","5","10.48","220","2025-12-06 17:38:36","2025-12-06 17:38:36");
INSERT INTO product_sales VALUES("1292","384","551","","","","1","1","279.66","0","18","50.34","330","2025-12-06 17:38:36","2025-12-06 17:38:36");
INSERT INTO product_sales VALUES("1293","384","552","","","","1","1","194.92","0","18","35.08","230","2025-12-06 17:38:36","2025-12-06 17:38:36");
INSERT INTO product_sales VALUES("1296","385","16","","","","2","1","285.71","0","5","28.57","600","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1297","385","356","","","","7","1","16.95","0","18","21.36","140","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1298","385","544","","","","7","1","29.66","0","18","37.37","245","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1299","385","96","","","","1","1","169.49","0","18","30.51","200","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1300","385","98","","","","1","1","127.12","0","18","22.88","150","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1301","385","134","","","","1","1","127.12","0","18","22.88","150","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1308","388","304","","","","12","1","19.05","0","5","11.43","240","2025-12-06 18:29:43","2026-01-12 18:13:23");
INSERT INTO product_sales VALUES("1309","388","303","","","","12","1","19.05","0","5","11.43","240","2025-12-06 18:29:43","2026-01-12 18:13:23");
INSERT INTO product_sales VALUES("1310","388","493","","","","2","1","285.71","0","5","28.57","600","2025-12-06 18:29:43","2026-01-12 18:13:23");
INSERT INTO product_sales VALUES("1311","388","496","","","","1","1","285.71","0","5","14.29","300","2025-12-06 18:29:43","2026-01-12 18:13:23");
INSERT INTO product_sales VALUES("1312","388","389","","","","1","1","2057.14","0","5","102.86","2160","2025-12-06 18:29:43","2026-01-12 18:13:23");
INSERT INTO product_sales VALUES("1313","388","388","","","","1","1","1866.67","0","5","93.33","1960","2025-12-06 18:29:43","2026-01-12 18:13:23");
INSERT INTO product_sales VALUES("1314","389","301","","","","7","1","52.38","0","5","18.33","385","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO product_sales VALUES("1315","389","358","","","","1","1","55.08","0","18","9.92","65","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO product_sales VALUES("1316","389","97","","","","1","1","127.12","0","18","22.88","150","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO product_sales VALUES("1317","389","133","","","","1","1","127.12","0","18","22.88","150","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO product_sales VALUES("1318","389","466","","","","1","1","847.46","0","18","152.54","1000","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO product_sales VALUES("1319","389","467","","","","1","1","720.34","0","18","129.66","850","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO product_sales VALUES("1320","390","356","","","","3","1","16.95","0","18","9.15","60","2025-12-06 21:39:29","2025-12-06 21:39:29");
INSERT INTO product_sales VALUES("1321","390","71","","","","1","1","161.02","0","18","28.98","190","2025-12-06 21:39:29","2025-12-06 21:39:29");
INSERT INTO product_sales VALUES("1322","390","73","","","","1","1","211.86","0","18","38.14","250","2025-12-06 21:39:29","2025-12-06 21:39:29");
INSERT INTO product_sales VALUES("1323","391","356","","","","10","1","25.42","0","18","45.76","300","2025-12-07 15:13:19","2025-12-07 15:14:33");
INSERT INTO product_sales VALUES("1325","391","302","","","","1","1","47.62","0","5","2.38","50","2025-12-07 15:14:33","2025-12-07 15:14:33");
INSERT INTO product_sales VALUES("1326","393","303","","","","8","1","19.05","0","5","7.62","160","2025-12-07 15:37:35","2025-12-07 15:37:35");
INSERT INTO product_sales VALUES("1327","376","494","","","","1","1","619.05","0","5","30.95","650","2025-12-08 11:56:36","2025-12-08 11:56:36");
INSERT INTO product_sales VALUES("1328","385","477","","","","1","1","2476.19","0","5","123.81","2600","2025-12-08 12:07:18","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1329","385","476","","","","1","1","2014.29","0","5","100.71","2115","2025-12-08 12:07:18","2025-12-08 12:07:18");
INSERT INTO product_sales VALUES("1330","394","97","","","","1","1","127.12","0","18","22.88","150","2025-12-08 15:37:06","2025-12-08 15:37:06");
INSERT INTO product_sales VALUES("1331","394","133","","","","1","1","127.12","0","18","22.88","150","2025-12-08 15:37:06","2025-12-08 15:37:06");
INSERT INTO product_sales VALUES("1332","394","556","","","","1","1","635.59","0","18","114.41","750","2025-12-08 15:37:06","2025-12-08 15:37:06");
INSERT INTO product_sales VALUES("1333","394","555","","","","1","1","805.08","0","18","144.92","950","2025-12-08 15:37:06","2025-12-08 15:37:06");
INSERT INTO product_sales VALUES("1334","395","301","","","","12","1","52.38","0","5","31.43","660","2025-12-10 11:54:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1337","395","472","","","","10","1","94.07","0","18","169.32","1110","2025-12-10 11:54:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1338","396","342","","","","1","1","50.85","0","18","9.15","60","2025-12-10 11:56:17","2025-12-10 11:56:17");
INSERT INTO product_sales VALUES("1339","396","341","","","","1","1","42.37","0","18","7.63","50","2025-12-10 11:56:17","2025-12-10 11:56:17");
INSERT INTO product_sales VALUES("1340","397","304","","","","11","1","19.05","0","5","10.48","220","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1341","397","303","","","","9","1","19.05","0","5","8.57","180","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1342","397","95","","","","1","1","173.73","0","18","31.27","205","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1343","397","356","","","","2","1","25.42","0","18","9.15","60","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1344","397","133","","","","1","1","131.36","0","18","23.64","155","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1345","397","97","","","","1","1","131.36","0","18","23.64","155","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1346","397","170","","","","1","1","1928.57","0","5","96.43","2025","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1347","397","169","","","","1","1","1571.43","0","5","78.57","1650","2025-12-12 15:11:29","2025-12-12 15:11:29");
INSERT INTO product_sales VALUES("1348","398","89","","","","1","1","144.07","0","18","25.93","170","2025-12-15 20:08:23","2025-12-18 13:54:04");
INSERT INTO product_sales VALUES("1349","398","357","","","","10","1","45.76","0","18","82.37","540","2025-12-15 20:08:23","2025-12-18 13:54:04");
INSERT INTO product_sales VALUES("1350","398","355","","","","10","1","33.05","0","18","59.49","390","2025-12-15 20:08:23","2025-12-18 13:54:04");
INSERT INTO product_sales VALUES("1351","399","303","","","","24","1","17.86","0","5","21.43","450","2025-12-15 20:13:35","2025-12-15 20:13:35");
INSERT INTO product_sales VALUES("1352","400","53","","","","1","1","1190.48","0","5","59.52","1250","2025-12-15 20:21:31","2025-12-15 20:21:31");
INSERT INTO product_sales VALUES("1353","400","55","","","","1","1","1666.67","0","5","83.33","1750","2025-12-15 20:21:31","2025-12-15 20:21:31");
INSERT INTO product_sales VALUES("1354","401","355","","","","1","1","33.9","0","18","6.1","40","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1355","401","304","","","","1","1","19.05","0","5","0.95","20","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1356","401","307","","","","1","1","19.05","0","5","0.95","20","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1357","401","303","","","","1","1","19.05","0","5","0.95","20","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1358","401","97","","","","1","1","127.12","0","18","22.88","150","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1359","401","133","","","","1","1","127.12","0","18","22.88","150","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1360","401","552","","","","1","1","381.36","0","18","68.64","450","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1361","401","551","","","","1","1","466.1","0","18","83.9","550","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO product_sales VALUES("1362","402","2","","","","1","1","2857.14","0","5","142.86","3000","2025-12-18 11:22:32","2025-12-18 11:22:32");
INSERT INTO product_sales VALUES("1363","403","613","","","","1","1","322.03","0","18","57.97","380","2025-12-18 11:39:23","2025-12-18 11:39:23");
INSERT INTO product_sales VALUES("1364","403","614","","","","1","1","355.93","0","18","64.07","420","2025-12-18 11:39:23","2025-12-18 11:39:23");
INSERT INTO product_sales VALUES("1365","404","613","","","","1","1","338.98","0","18","61.02","400","2025-12-18 11:42:34","2025-12-18 13:04:03");
INSERT INTO product_sales VALUES("1366","404","614","","","","1","1","381.36","0","18","68.64","450","2025-12-18 11:42:34","2025-12-18 13:04:03");
INSERT INTO product_sales VALUES("1367","405","94","","","","1","1","127.12","0","18","22.88","150","2025-12-18 11:49:34","2025-12-31 13:32:23");
INSERT INTO product_sales VALUES("1368","405","97","","","","1","1","127.12","0","18","22.88","150","2025-12-18 11:49:34","2025-12-31 13:32:23");
INSERT INTO product_sales VALUES("1369","405","133","","","","1","1","127.12","0","18","22.88","150","2025-12-18 11:49:34","2025-12-31 13:32:23");
INSERT INTO product_sales VALUES("1370","405","598","","","","1","1","644.07","0","18","115.93","760","2025-12-18 11:49:34","2025-12-31 13:32:23");
INSERT INTO product_sales VALUES("1371","405","599","","","","1","1","754.24","0","18","135.76","890","2025-12-18 11:49:34","2025-12-31 13:32:23");
INSERT INTO product_sales VALUES("1372","406","285","","","","1","1","2380.95","0","5","119.05","2500","2025-12-18 11:56:34","2025-12-18 11:56:34");
INSERT INTO product_sales VALUES("1373","407","304","","","","12","1","19.05","0","5","11.43","240","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1374","407","303","","","","12","1","19.05","0","5","11.43","240","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1375","407","184","","","","1","1","590.48","0","5","29.52","620","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1376","407","96","","","","1","1","211.86","0","18","38.14","250","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1377","407","134","","","","1","1","169.49","0","18","30.51","200","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1378","407","98","","","","1","1","169.49","0","18","30.51","200","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1379","407","80","","","","5","1","84.75","0","18","76.27","500","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1380","407","119","","","","1","1","3333.33","0","5","166.67","3500","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1381","407","118","","","","1","1","2380.95","0","5","119.05","2500","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO product_sales VALUES("1382","408","356","","","","2","1","25.42","0","18","9.15","60","2025-12-18 12:27:48","2025-12-18 12:27:48");
INSERT INTO product_sales VALUES("1383","408","352","","","","1","1","127.12","0","18","22.88","150","2025-12-18 12:27:48","2025-12-18 12:27:48");
INSERT INTO product_sales VALUES("1384","408","590","","","","1","1","104.76","0","5","5.24","110","2025-12-18 12:27:48","2025-12-18 12:27:48");
INSERT INTO product_sales VALUES("1385","409","6","","","","1","1","666.67","0","5","33.33","700","2025-12-18 12:33:53","2025-12-18 12:33:53");
INSERT INTO product_sales VALUES("1386","409","334","","","","1","1","95.24","0","5","4.76","100","2025-12-18 12:33:53","2025-12-18 12:33:53");
INSERT INTO product_sales VALUES("1387","409","441","","","","1","1","95.24","0","5","4.76","100","2025-12-18 12:33:53","2025-12-18 12:33:53");
INSERT INTO product_sales VALUES("1391","411","302","","","","1","1","57.14","0","5","2.86","60","2025-12-18 12:39:46","2025-12-18 12:39:46");
INSERT INTO product_sales VALUES("1392","411","337","","","","1","1","95.24","0","5","4.76","100","2025-12-18 12:39:46","2025-12-18 12:39:46");
INSERT INTO product_sales VALUES("1393","412","591","","","","10","1","95.24","0","5","47.62","1000","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO product_sales VALUES("1394","412","496","","","","1","1","571.43","0","5","28.57","600","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO product_sales VALUES("1395","412","493","","","","2","1","571.43","0","5","57.14","1200","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO product_sales VALUES("1396","412","193","","","","1","1","2238.1","0","5","111.9","2350","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO product_sales VALUES("1397","412","232","","","","1","1","2428.57","0","5","121.43","2550","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO product_sales VALUES("1398","413","545","","","","1","1","423.73","0","18","76.27","500","2025-12-18 12:51:14","2025-12-18 12:51:14");
INSERT INTO product_sales VALUES("1399","413","546","","","","1","1","550.85","0","18","99.15","650","2025-12-18 12:51:14","2025-12-18 12:51:14");
INSERT INTO product_sales VALUES("1400","414","441","","","","1","1","95.24","0","5","4.76","100","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1401","414","300","","","","16","1","52.38","0","5","41.9","880","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1402","414","369","","","","1","1","3333.33","0","5","166.67","3500","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1403","414","368","","","","1","1","2857.14","0","5","142.86","3000","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1404","414","303","","","","11","1","19.05","0","5","10.48","220","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1405","414","134","","","","1","1","169.49","0","18","30.51","200","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1406","414","98","","","","1","1","169.49","0","18","30.51","200","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO product_sales VALUES("1407","404","131","","","","1","1","169.49","0","18","30.51","200","2025-12-18 13:04:03","2025-12-18 13:04:03");
INSERT INTO product_sales VALUES("1408","415","543","","","","1","1","38.14","0","18","6.86","45","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO product_sales VALUES("1409","415","340","","","","1","1","38.1","0","5","1.9","40","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO product_sales VALUES("1410","415","621","","","","1","1","46.61","0","18","8.39","55","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO product_sales VALUES("1411","415","357","","","","1","1","46.61","0","18","8.39","55","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO product_sales VALUES("1412","415","545","","","","1","1","508.47","0","18","91.53","600","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO product_sales VALUES("1413","415","546","","","","1","1","677.97","0","18","122.03","800","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO product_sales VALUES("1425","418","301","","","","6","1","52.38","0","5","15.71","330","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO product_sales VALUES("1426","418","543","","","","1","1","38.14","0","18","6.86","45","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO product_sales VALUES("1427","418","357","","","","2","1","46.61","0","18","16.78","110","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO product_sales VALUES("1428","418","545","","","","1","1","576.27","0","18","103.73","680","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO product_sales VALUES("1429","418","546","","","","1","1","665.25","0","18","119.75","785","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO product_sales VALUES("1430","395","552","","","","1","1","296.61","0","18","53.39","350","2025-12-18 14:04:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1431","395","551","","","","1","1","423.73","0","18","76.27","500","2025-12-18 14:04:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1432","395","357","","","","14","1","46.61","0","18","117.46","770","2025-12-18 14:04:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1433","395","355","","","","10","1","33.9","0","18","61.02","400","2025-12-18 14:04:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1434","395","590","","","","8","1","114.29","0","5","45.71","960","2025-12-18 14:04:25","2025-12-18 14:04:25");
INSERT INTO product_sales VALUES("1435","419","357","","","","1","1","46.61","0","18","8.39","55","2025-12-18 14:10:48","2025-12-18 14:10:48");
INSERT INTO product_sales VALUES("1436","419","358","","","","1","1","55.08","0","18","9.92","65","2025-12-18 14:10:48","2025-12-18 14:10:48");
INSERT INTO product_sales VALUES("1437","420","95","","","","1","1","169.49","0","18","30.51","200","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO product_sales VALUES("1438","420","97","","","","1","1","127.12","0","18","22.88","150","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO product_sales VALUES("1439","420","133","","","","1","1","127.12","0","18","22.88","150","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO product_sales VALUES("1440","420","513","","","","1","1","1714.29","0","5","85.71","1800","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO product_sales VALUES("1441","420","512","","","","1","1","1476.19","0","5","73.81","1550","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO product_sales VALUES("1442","378","621","","","","110","1","42.37","0","18","838.98","5500","2025-12-18 19:23:47","2025-12-18 19:23:47");
INSERT INTO product_sales VALUES("1443","421","301","","","","6","1","52.38","0","5","15.71","330","2025-12-19 20:32:07","2025-12-19 20:32:07");
INSERT INTO product_sales VALUES("1444","421","359","","","","2","1","33.9","0","18","12.2","80","2025-12-19 20:32:07","2025-12-19 20:32:07");
INSERT INTO product_sales VALUES("1445","421","543","","","","2","1","38.14","0","18","13.73","90","2025-12-19 20:32:07","2025-12-19 20:32:07");
INSERT INTO product_sales VALUES("1446","421","627","","","","1","1","576.27","0","18","103.73","680","2025-12-19 20:32:07","2025-12-19 20:32:07");
INSERT INTO product_sales VALUES("1447","421","628","","","","1","1","652.54","0","18","117.46","770","2025-12-19 20:32:07","2025-12-19 20:32:07");
INSERT INTO product_sales VALUES("1451","423","629","","","","1","1","169.49","0","18","30.51","200","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1452","423","630","","","","1","1","169.49","0","18","30.51","200","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1453","423","622","","","","1","1","127.12","0","18","22.88","150","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1454","423","95","","","","1","1","177.97","0","18","32.03","210","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1455","423","347","","","","1","1","169.49","0","18","30.51","200","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1456","423","505","","","","1","1","1476.19","0","5","73.81","1550","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1457","423","504","","","","1","1","1323.81","0","5","66.19","1390","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO product_sales VALUES("1458","424","300","","","","18","1","52.38","0","5","47.14","990","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1459","424","98","","","","1","1","144.07","0","18","25.93","170","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1460","424","134","","","","1","1","169.49","0","18","30.51","200","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1461","424","85","","","","11","1","144.07","0","18","285.25","1870","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1462","424","96","","","","1","1","220.34","0","18","39.66","260","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1463","424","483","","","","2","1","1809.52","0","5","180.95","3800","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1464","424","634","","","","2","1","2100","0","0","0","4200","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO product_sales VALUES("1465","425","355","","","","1","1","33.9","0","18","6.1","40","2025-12-20 19:41:14","2025-12-20 19:41:14");
INSERT INTO product_sales VALUES("1466","425","602","","","","1","1","313.56","0","18","56.44","370","2025-12-20 19:41:14","2025-12-20 19:41:14");
INSERT INTO product_sales VALUES("1467","425","603","","","","1","1","372.88","0","18","67.12","440","2025-12-20 19:41:14","2025-12-20 19:41:14");
INSERT INTO product_sales VALUES("1468","313","357","","","","1","1","46.61","0","18","8.39","55","2025-12-20 19:43:35","2025-12-20 19:43:35");
INSERT INTO product_sales VALUES("1469","313","358","","","","1","1","55.08","0","18","9.92","65","2025-12-20 19:43:35","2025-12-20 19:43:35");
INSERT INTO product_sales VALUES("1470","313","77","","","","2","1","203.39","0","18","73.22","480","2025-12-20 19:43:35","2025-12-20 19:43:35");
INSERT INTO product_sales VALUES("1471","313","78","","","","2","1","254.24","0","18","91.53","600","2025-12-20 19:43:35","2025-12-20 19:43:35");
INSERT INTO product_sales VALUES("1472","426","465","","","","1","1","194.92","0","18","35.08","230","2025-12-20 20:00:00","2025-12-23 18:54:30");
INSERT INTO product_sales VALUES("1473","426","95","","","","1","1","177.97","0","18","32.03","210","2025-12-20 20:00:00","2025-12-23 18:54:30");
INSERT INTO product_sales VALUES("1474","426","133","","","","1","1","135.59","0","18","24.41","160","2025-12-20 20:00:00","2025-12-23 18:54:30");
INSERT INTO product_sales VALUES("1475","426","97","","","","1","1","135.59","0","18","24.41","160","2025-12-20 20:00:00","2025-12-23 18:54:30");
INSERT INTO product_sales VALUES("1476","426","53","","","","1","1","1142.86","0","5","57.14","1200","2025-12-20 20:00:00","2025-12-23 18:54:30");
INSERT INTO product_sales VALUES("1477","426","57","","","","1","1","1752.38","0","5","87.62","1840","2025-12-20 20:00:00","2025-12-23 18:54:30");
INSERT INTO product_sales VALUES("1478","427","6","","","","1","1","619.05","0","5","30.95","650","2025-12-20 20:00:56","2025-12-20 20:00:56");
INSERT INTO product_sales VALUES("1479","428","465","","","","1","1","169.49","0","18","30.51","200","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1480","428","590","","","","1","1","95.24","0","5","4.76","100","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1481","428","95","","","","1","1","152.54","0","18","27.46","180","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1482","428","98","","","","1","1","135.59","0","18","24.41","160","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1483","428","630","","","","1","1","135.59","0","18","24.41","160","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1484","428","629","","","","1","1","135.59","0","18","24.41","160","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1485","428","479","","","","1","1","2257.14","0","5","112.86","2370","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1486","428","478","","","","1","1","1876.19","0","5","93.81","1970","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO product_sales VALUES("1487","429","75","","","","12","1","322.03","0","18","695.59","4560","2025-12-22 18:31:23","2025-12-30 19:31:17");
INSERT INTO product_sales VALUES("1488","429","74","","","","12","1","279.66","0","18","604.07","3960","2025-12-22 18:31:23","2025-12-30 19:31:17");
INSERT INTO product_sales VALUES("1489","429","635","","","","24","1","87.57","0","18","378.29","2479.92","2025-12-22 18:36:50","2025-12-30 19:31:17");
INSERT INTO product_sales VALUES("1490","430","302","","","","2","1","47.62","0","5","4.76","100","2025-12-22 20:19:40","2026-01-11 16:40:20");
INSERT INTO product_sales VALUES("1491","430","14","","","","1","1","142.86","0","5","7.14","150","2025-12-22 20:19:40","2026-01-11 16:40:20");
INSERT INTO product_sales VALUES("1492","430","15","","","","1","1","238.1","0","5","11.9","250","2025-12-22 20:19:40","2026-01-11 16:40:20");
INSERT INTO product_sales VALUES("1493","431","303","","","","200","1","19.05","0","5","190.48","4000","2025-12-22 20:22:14","2025-12-23 13:36:30");
INSERT INTO product_sales VALUES("1494","431","495","","","","1","1","571.43","0","5","28.57","600","2025-12-22 20:22:14","2025-12-23 13:36:30");
INSERT INTO product_sales VALUES("1495","431","493","","","","2","1","571.43","0","5","57.14","1200","2025-12-22 20:22:14","2025-12-23 13:36:30");
INSERT INTO product_sales VALUES("1496","431","23","","","","1","1","142.86","0","5","7.14","150","2025-12-23 13:36:30","2025-12-23 13:36:30");
INSERT INTO product_sales VALUES("1497","432","543","","","","7","1","38.14","0","18","48.05","315","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1498","432","544","","","","7","1","38.14","0","18","48.05","315","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1499","432","339","","","","7","1","25.42","0","18","32.03","210","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1500","432","303","","","","8","1","18.1","0","5","7.24","152","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1501","432","304","","","","8","1","18.1","0","5","7.24","152","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1502","432","307","","","","8","1","18.1","0","5","7.24","152","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1503","432","621","","","","2","1","44.07","0","18","15.86","104","2025-12-23 14:32:56","2025-12-25 18:29:38");
INSERT INTO product_sales VALUES("1504","433","546","","","","2","1","648.31","0","18","233.39","1530","2025-12-23 15:30:35","2025-12-23 15:30:35");
INSERT INTO product_sales VALUES("1505","433","545","","","","2","1","533.9","0","18","192.2","1260","2025-12-23 15:30:35","2025-12-23 15:30:35");
INSERT INTO product_sales VALUES("1506","433","85","","","","14","1","139.83","0","18","352.37","2310","2025-12-23 15:30:35","2025-12-23 15:30:35");
INSERT INTO product_sales VALUES("1507","434","94","","","","1","1","135.59","0","18","24.41","160","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1508","434","600","","","","1","1","381.36","0","18","68.64","450","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1509","434","601","","","","1","1","466.1","0","18","83.9","550","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1510","434","630","","","","1","1","169.49","0","18","30.51","200","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1511","434","629","","","","1","1","169.49","0","18","30.51","200","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1512","434","89","","","","1","1","177.97","0","18","32.03","210","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1513","434","359","","","","9","1","33.9","0","18","54.92","360","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1514","434","95","","","","1","1","177.97","0","18","32.03","210","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1515","434","483","","","","1","1","2047.62","0","5","102.38","2150","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1516","434","482","","","","1","1","1761.9","0","5","88.1","1850","2025-12-23 18:22:26","2025-12-23 18:22:26");
INSERT INTO product_sales VALUES("1517","435","496","","","","1","1","571.43","0","5","28.57","600","2025-12-23 20:28:31","2025-12-23 20:28:31");
INSERT INTO product_sales VALUES("1518","435","495","","","","1","1","523.81","0","5","26.19","550","2025-12-23 20:28:31","2025-12-23 20:28:31");
INSERT INTO product_sales VALUES("1519","435","493","","","","2","1","523.81","0","5","52.38","1100","2025-12-23 20:28:31","2025-12-23 20:28:31");
INSERT INTO product_sales VALUES("1520","435","636","","","","1","1","2380.95","0","5","119.05","2500","2025-12-23 20:28:31","2025-12-23 20:28:31");
INSERT INTO product_sales VALUES("1521","435","478","","","","1","1","1904.76","0","5","95.24","2000","2025-12-23 20:28:31","2025-12-23 20:28:31");
INSERT INTO product_sales VALUES("1522","436","302","","","","1","1","57.14","0","5","2.86","60","2025-12-25 11:59:45","2025-12-25 11:59:45");
INSERT INTO product_sales VALUES("1523","436","64","","","","1","1","228.81","0","18","41.19","270","2025-12-25 11:59:45","2025-12-25 11:59:45");
INSERT INTO product_sales VALUES("1524","436","62","","","","1","1","152.54","0","18","27.46","180","2025-12-25 11:59:45","2025-12-25 11:59:45");
INSERT INTO product_sales VALUES("1525","437","304","","","","11","1","19.05","0","5","10.48","220","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1526","437","303","","","","11","1","19.05","0","5","10.48","220","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1527","437","622","","","","1","1","127.12","0","18","22.88","150","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1528","437","97","","","","1","1","135.59","0","18","24.41","160","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1529","437","133","","","","1","1","135.59","0","18","24.41","160","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1530","437","616","","","","1","1","423.73","0","18","76.27","500","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1531","437","615","","","","1","1","415.25","0","18","74.75","490","2025-12-25 12:04:18","2025-12-25 12:05:23");
INSERT INTO product_sales VALUES("1532","438","622","","","","4","1","127.12","0","18","91.53","600","2025-12-25 18:53:44","2025-12-25 18:53:44");
INSERT INTO product_sales VALUES("1533","438","97","","","","1","1","101.69","0","18","18.31","120","2025-12-25 18:53:44","2025-12-25 18:53:44");
INSERT INTO product_sales VALUES("1534","438","133","","","","1","1","101.69","0","18","18.31","120","2025-12-25 18:53:44","2025-12-25 18:53:44");
INSERT INTO product_sales VALUES("1535","438","140","","","","1","1","1142.86","0","5","57.14","1200","2025-12-25 18:53:44","2025-12-25 18:53:44");
INSERT INTO product_sales VALUES("1536","439","96","","","","1","1","211.86","0","18","38.14","250","2025-12-25 19:20:25","2025-12-31 13:18:05");
INSERT INTO product_sales VALUES("1537","439","97","","","","1","1","127.12","0","18","22.88","150","2025-12-25 19:20:25","2025-12-31 13:18:05");
INSERT INTO product_sales VALUES("1538","439","133","","","","1","1","127.12","0","18","22.88","150","2025-12-25 19:20:25","2025-12-31 13:18:05");
INSERT INTO product_sales VALUES("1539","439","608","","","","1","1","974.58","0","18","175.42","1150","2025-12-25 19:20:25","2025-12-31 13:18:05");
INSERT INTO product_sales VALUES("1540","439","609","","","","1","1","1144.07","0","18","205.93","1350","2025-12-25 19:20:25","2025-12-31 13:18:05");
INSERT INTO product_sales VALUES("1541","440","337","","","","1","1","95.24","0","5","4.76","100","2025-12-25 19:47:02","2025-12-25 19:47:02");
INSERT INTO product_sales VALUES("1542","441","334","","","","1","1","47.62","0","5","2.38","50","2025-12-25 19:49:40","2025-12-25 19:49:40");
INSERT INTO product_sales VALUES("1543","442","97","","","","1","1","118.64","0","18","21.36","140","2025-12-27 17:17:04","2025-12-27 17:17:04");
INSERT INTO product_sales VALUES("1544","442","133","","","","1","1","118.64","0","18","21.36","140","2025-12-27 17:17:04","2025-12-27 17:17:04");
INSERT INTO product_sales VALUES("1545","442","622","","","","1","1","110.17","0","18","19.83","130","2025-12-27 17:17:04","2025-12-27 17:17:04");
INSERT INTO product_sales VALUES("1546","442","349","","","","1","1","144.07","0","18","25.93","170","2025-12-27 17:17:04","2025-12-27 17:17:04");
INSERT INTO product_sales VALUES("1547","442","37","","","","1","1","1380.95","0","5","69.05","1450","2025-12-27 17:17:04","2025-12-27 17:17:04");
INSERT INTO product_sales VALUES("1548","442","36","","","","1","1","1019.05","0","5","50.95","1070","2025-12-27 17:17:04","2025-12-27 17:17:04");
INSERT INTO product_sales VALUES("1549","443","633","","","","21","1","123.81","0","5","130","2730","2025-12-27 17:20:54","2025-12-27 17:20:54");
INSERT INTO product_sales VALUES("1550","443","338","","","","21","1","142.86","0","5","150","3150","2025-12-27 17:20:54","2025-12-27 17:20:54");
INSERT INTO product_sales VALUES("1551","444","302","","","","1","1","57.14","0","5","2.86","60","2025-12-29 18:27:01","2025-12-29 18:27:01");
INSERT INTO product_sales VALUES("1552","445","338","","","","8","1","190.48","0","5","76.19","1600","2025-12-31 12:52:09","2025-12-31 12:52:09");
INSERT INTO product_sales VALUES("1553","445","305","","","","8","1","38.1","0","5","15.24","320","2025-12-31 12:52:09","2025-12-31 12:52:09");
INSERT INTO product_sales VALUES("1554","405","301","","","","6","1","52.38","0","5","15.71","330","2025-12-31 13:32:23","2025-12-31 13:32:23");
INSERT INTO product_sales VALUES("1555","446","617","","","","1","1","338.98","0","18","61.02","400","2025-12-31 15:27:44","2025-12-31 15:27:44");
INSERT INTO product_sales VALUES("1556","446","618","","","","1","1","466.1","0","18","83.9","550","2025-12-31 15:27:44","2025-12-31 15:27:44");
INSERT INTO product_sales VALUES("1557","447","348","","","","1","1","93.22","0","18","16.78","110","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1558","447","347","","","","1","1","84.75","0","18","15.25","100","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1559","447","352","","","","8","1","76.27","0","18","109.83","720","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1560","447","490","","","","2","1","247.62","0","5","24.76","520","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1561","447","491","","","","1","1","247.62","0","5","12.38","260","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1562","447","386","","","","1","1","247.62","0","5","12.38","260","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1563","447","274","","","","1","1","2380.95","0","5","119.05","2500","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1564","447","273","","","","1","1","1904.76","0","5","95.24","2000","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1565","448","622","","","","1","1","127.12","0","18","22.88","150","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO product_sales VALUES("1566","448","97","","","","1","1","118.64","0","18","21.36","140","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO product_sales VALUES("1567","448","300","","","","2","1","52.38","0","5","5.24","110","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO product_sales VALUES("1568","448","625","","","","1","1","720.34","0","18","129.66","850","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO product_sales VALUES("1569","448","626","","","","1","1","1060","0","0","0","1060","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO product_sales VALUES("1570","448","133","","","","1","1","118.64","0","18","21.36","140","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO product_sales VALUES("1571","449","312","","","","13","1","28.57","0","5","18.57","390","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1572","449","311","","","","13","1","28.57","0","5","18.57","390","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1573","449","95","","","","1","1","177.97","0","18","32.03","210","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1574","449","98","","","","1","1","169.49","0","18","30.51","200","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1575","449","134","","","","1","1","169.49","0","18","30.51","200","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1576","449","127","","","","1","1","3438.1","0","5","171.9","3610","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1577","449","126","","","","1","1","2952.38","0","5","147.62","3100","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO product_sales VALUES("1578","450","339","","","","2","1","25.42","0","18","9.15","60","2026-01-02 19:09:55","2026-01-02 19:09:55");
INSERT INTO product_sales VALUES("1579","450","617","","","","1","1","372.88","0","18","67.12","440","2026-01-02 19:09:55","2026-01-02 19:09:55");
INSERT INTO product_sales VALUES("1580","450","618","","","","1","1","466.1","0","18","83.9","550","2026-01-02 19:09:55","2026-01-02 19:09:55");
INSERT INTO product_sales VALUES("1584","452","557","","","","1","1","1059.32","0","18","190.68","1250","2026-01-03 19:06:59","2026-01-03 19:06:59");
INSERT INTO product_sales VALUES("1585","452","558","","","","1","1","1466.1","0","18","263.9","1730","2026-01-03 19:06:59","2026-01-03 19:06:59");
INSERT INTO product_sales VALUES("1586","453","358","","","","1","1","55.08","0","18","9.92","65","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO product_sales VALUES("1587","453","357","","","","1","1","46.61","0","18","8.39","55","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO product_sales VALUES("1588","453","341","","","","1","1","42.37","0","18","7.63","50","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO product_sales VALUES("1589","453","608","","","","1","1","1144.07","0","18","205.93","1350","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO product_sales VALUES("1590","453","609","","","","1","1","1152.54","0","18","207.46","1360","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO product_sales VALUES("1591","454","339","","","","1","1","25.42","0","18","4.58","30","2026-01-05 13:57:52","2026-01-05 13:57:52");
INSERT INTO product_sales VALUES("1592","454","340","","","","1","1","38.1","0","5","1.9","40","2026-01-05 13:57:52","2026-01-05 13:57:52");
INSERT INTO product_sales VALUES("1593","455","633","","","","6","1","190.48","0","5","57.14","1200","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1594","455","598","","","","1","1","677.97","0","18","122.03","800","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1595","455","599","","","","1","1","762.71","0","18","137.29","900","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1596","455","303","","","","20","1","19.05","0","5","19.05","400","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1597","455","304","","","","20","1","19.05","0","5","19.05","400","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1598","455","95","","","","6","1","169.49","0","18","183.05","1200","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1599","455","205","","","","1","1","761.9","0","5","38.1","800","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1600","455","210","","","","1","1","571.43","0","5","28.57","600","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1601","455","207","","","","1","1","571.43","0","5","28.57","600","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1602","455","477","","","","1","1","2380.95","0","5","119.05","2500","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1603","455","476","","","","1","1","2000","0","5","100","2100","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1604","456","496","","","","1","1","523.81","0","5","26.19","550","2026-01-06 16:07:29","2026-01-06 16:07:29");
INSERT INTO product_sales VALUES("1605","456","192","","","","1","1","1857.14","0","5","92.86","1950","2026-01-06 16:07:29","2026-01-06 16:07:29");
INSERT INTO product_sales VALUES("1606","457","306","","","","5","1","38.1","0","5","9.52","200","2026-01-07 14:22:06","2026-01-07 14:22:06");
INSERT INTO product_sales VALUES("1607","457","346","","","","5","1","144.07","0","18","129.66","850","2026-01-07 14:22:06","2026-01-07 14:22:06");
INSERT INTO product_sales VALUES("1608","457","664","","","","1","1","1773.33","0","5","88.67","1862","2026-01-07 14:22:06","2026-01-07 14:22:06");
INSERT INTO product_sales VALUES("1609","457","663","","","","1","1","1512.38","0","5","75.62","1588","2026-01-07 14:22:06","2026-01-07 14:22:06");
INSERT INTO product_sales VALUES("1610","458","96","","","","1","1","203.39","0","18","36.61","240","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1611","458","66","","","","1","1","84.75","0","18","15.25","100","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1612","458","590","","","","9","1","95.24","0","5","42.86","900","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1613","458","630","","","","1","1","152.54","0","18","27.46","180","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1614","458","629","","","","1","1","152.54","0","18","27.46","180","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1615","458","68","","","","1","1","3466.67","0","5","173.33","3640","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1616","458","65","","","","1","1","2628.57","0","5","131.43","2760","2026-01-09 12:50:48","2026-01-09 13:11:10");
INSERT INTO product_sales VALUES("1617","455","213","","","","3","1","380.95","0","5","57.14","1200","2026-01-09 16:01:58","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1618","455","50","","","","3","1","593.22","0","18","320.34","2100","2026-01-09 16:01:58","2026-01-09 16:01:58");
INSERT INTO product_sales VALUES("1619","459","304","","","","11","1","19.05","0","5","10.48","220","2026-01-10 13:14:02","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1620","459","303","","","","11","1","19.05","0","5","10.48","220","2026-01-10 13:14:02","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1621","459","630","","","","1","1","169.49","0","18","30.51","200","2026-01-10 13:14:02","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1622","459","629","","","","1","1","169.49","0","18","30.51","200","2026-01-10 13:14:02","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1623","459","607","","","","1","1","1779.66","0","18","320.34","2100","2026-01-10 13:14:02","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1624","459","606","","","","1","1","1694.92","0","18","305.08","2000","2026-01-10 13:14:02","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1625","460","304","","","","6","1","19.05","0","5","5.71","120","2026-01-11 13:44:22","2026-01-11 13:44:22");
INSERT INTO product_sales VALUES("1626","460","303","","","","6","1","19.05","0","5","5.71","120","2026-01-11 13:44:22","2026-01-11 13:44:22");
INSERT INTO product_sales VALUES("1627","460","627","","","","1","1","508.47","0","18","91.53","600","2026-01-11 13:44:22","2026-01-11 13:44:22");
INSERT INTO product_sales VALUES("1628","460","628","","","","1","1","601.69","0","18","108.31","710","2026-01-11 13:44:22","2026-01-11 13:44:22");
INSERT INTO product_sales VALUES("1631","462","340","","","","1","1","38.1","0","5","1.9","40","2026-01-11 13:46:28","2026-01-11 13:46:28");
INSERT INTO product_sales VALUES("1632","462","339","","","","1","1","25.42","0","18","4.58","30","2026-01-11 13:46:28","2026-01-11 13:46:28");
INSERT INTO product_sales VALUES("1633","463","302","","","","8","1","52.38","0","5","20.95","440","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO product_sales VALUES("1634","463","670","","","","3","1","39.06","0","28","32.81","150","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO product_sales VALUES("1635","463","304","","","","1","1","19.05","0","5","0.95","20","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO product_sales VALUES("1636","463","303","","","","1","1","19.05","0","5","0.95","20","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO product_sales VALUES("1637","463","653","","","","1","1","1428.57","0","5","71.43","1500","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO product_sales VALUES("1638","463","659","","","","1","1","1247.62","0","5","62.38","1310","2026-01-11 14:11:25","2026-01-11 14:11:25");
INSERT INTO product_sales VALUES("1639","464","300","","","","3","1","52.38","0","5","7.86","165","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1640","464","622","","","","1","1","127.12","0","18","22.88","150","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1641","464","633","","","","4","1","142.86","0","5","28.57","600","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1642","464","669","","","","15","1","33.9","0","18","91.53","600","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1643","464","670","","","","15","1","19.53","0","28","82.03","375","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1644","464","495","","","","1","1","523.81","0","5","26.19","550","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1645","464","493","","","","2","1","476.19","0","5","47.62","1000","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1646","464","110","","","","1","1","254.24","0","18","45.76","300","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1647","464","660","","","","1","1","1580.95","0","5","79.05","1660","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1648","464","649","","","","1","1","4095.24","0","5","204.76","4300","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1649","464","650","","","","1","1","3238.1","0","5","161.9","3400","2026-01-11 14:23:30","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1651","466","3","","","","1","1","1904.76","0","5","95.24","2000","2026-01-11 14:37:21","2026-01-11 14:37:21");
INSERT INTO product_sales VALUES("1652","467","285","","","","1","1","1904.76","0","5","95.24","2000","2026-01-11 14:39:44","2026-01-11 14:39:44");
INSERT INTO product_sales VALUES("1653","468","285","","","","1","1","1904.76","0","5","95.24","2000","2026-01-11 14:40:10","2026-01-11 14:40:10");
INSERT INTO product_sales VALUES("1654","469","285","","","","1","1","1904.76","0","5","95.24","2000","2026-01-11 14:40:13","2026-01-11 14:40:13");
INSERT INTO product_sales VALUES("1655","470","21","","","","4","1","23.81","0","5","4.76","100","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1656","470","302","","","","15","1","52.38","0","5","39.29","825","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1657","470","20","","","","6","1","147.62","0","5","44.29","930","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1658","470","304","","","","11","1","19.05","0","5","10.48","220","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1659","470","303","","","","11","1","19.05","0","5","10.48","220","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1660","470","98","","","","1","1","165.25","0","18","29.75","195","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1661","470","134","","","","1","1","165.25","0","18","29.75","195","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1662","470","35","","","","1","1","3809.52","0","5","190.48","4000","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1663","470","34","","","","1","1","3333.33","0","5","166.67","3500","2026-01-11 14:47:46","2026-01-11 14:47:46");
INSERT INTO product_sales VALUES("1664","471","627","","","","1","1","508.47","0","18","91.53","600","2026-01-11 14:52:23","2026-01-11 14:52:23");
INSERT INTO product_sales VALUES("1665","471","628","","","","1","1","593.22","0","18","106.78","700","2026-01-11 14:52:23","2026-01-11 14:52:23");
INSERT INTO product_sales VALUES("1666","472","622","","","","1","1","110.17","0","18","19.83","130","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO product_sales VALUES("1667","472","97","","","","1","1","114.41","0","18","20.59","135","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO product_sales VALUES("1668","472","133","","","","1","1","114.41","0","18","20.59","135","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO product_sales VALUES("1669","472","656","","","","1","1","1523.81","0","5","76.19","1600","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO product_sales VALUES("1670","472","658","","","","1","1","1428.57","0","5","71.43","1500","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO product_sales VALUES("1671","473","52","","","","1","1","1186.44","0","18","213.56","1400","2026-01-11 14:56:57","2026-01-11 14:56:57");
INSERT INTO product_sales VALUES("1672","474","501","","","","1","1","523.81","0","5","26.19","550","2026-01-11 15:07:26","2026-01-11 15:07:26");
INSERT INTO product_sales VALUES("1673","474","500","","","","1","1","523.81","0","5","26.19","550","2026-01-11 15:07:26","2026-01-11 15:07:26");
INSERT INTO product_sales VALUES("1674","474","503","","","","1","1","523.81","0","5","26.19","550","2026-01-11 15:07:26","2026-01-11 15:07:26");
INSERT INTO product_sales VALUES("1675","474","169","","","","1","1","1333.33","0","5","66.67","1400","2026-01-11 15:07:26","2026-01-11 15:07:26");
INSERT INTO product_sales VALUES("1676","474","172","","","","1","1","2809.52","0","5","140.48","2950","2026-01-11 15:07:26","2026-01-11 15:07:26");
INSERT INTO product_sales VALUES("1677","475","79","","","","1","1","372.88","0","18","67.12","440","2026-01-11 15:12:54","2026-01-11 15:12:54");
INSERT INTO product_sales VALUES("1678","475","78","","","","1","1","254.24","0","18","45.76","300","2026-01-11 15:12:54","2026-01-11 15:12:54");
INSERT INTO product_sales VALUES("1679","475","361","","","","3","1","127.12","0","18","68.64","450","2026-01-11 15:12:54","2026-01-11 15:12:54");
INSERT INTO product_sales VALUES("1680","475","658","","","","1","1","1819.05","0","5","90.95","1910","2026-01-11 15:12:54","2026-01-11 15:12:54");
INSERT INTO product_sales VALUES("1681","475","656","","","","1","1","1904.76","0","5","95.24","2000","2026-01-11 15:12:54","2026-01-11 15:12:54");
INSERT INTO product_sales VALUES("1682","476","616","","","","1","1","466.1","0","18","83.9","550","2026-01-11 15:15:06","2026-01-11 15:15:06");
INSERT INTO product_sales VALUES("1683","476","615","","","","1","1","338.98","0","18","61.02","400","2026-01-11 15:15:06","2026-01-11 15:15:06");
INSERT INTO product_sales VALUES("1684","477","654","","","","1","1","666.67","0","5","33.33","700","2026-01-11 15:21:05","2026-01-11 16:00:47");
INSERT INTO product_sales VALUES("1685","477","495","","","","1","1","619.05","0","5","30.95","650","2026-01-11 15:21:05","2026-01-11 16:00:47");
INSERT INTO product_sales VALUES("1687","477","494","","","","1","1","619.05","0","5","30.95","650","2026-01-11 15:21:05","2026-01-11 16:00:47");
INSERT INTO product_sales VALUES("1688","477","382","","","","1","1","3523.81","0","5","176.19","3700","2026-01-11 15:21:05","2026-01-11 16:00:47");
INSERT INTO product_sales VALUES("1689","477","383","","","","1","1","4095.24","0","5","204.76","4300","2026-01-11 15:21:05","2026-01-11 16:00:47");
INSERT INTO product_sales VALUES("1690","477","633","","","","37","1","142.86","0","5","264.29","5550","2026-01-11 15:36:45","2026-01-11 16:00:47");
INSERT INTO product_sales VALUES("1691","478","18","","","","1","1","285.71","0","5","14.29","300","2026-01-11 15:38:59","2026-01-11 15:38:59");
INSERT INTO product_sales VALUES("1692","479","503","","","","1","1","476.19","0","5","23.81","500","2026-01-11 15:43:16","2026-01-11 15:43:16");
INSERT INTO product_sales VALUES("1693","479","492","","","","3","1","476.19","0","5","71.43","1500","2026-01-11 15:43:16","2026-01-11 15:43:16");
INSERT INTO product_sales VALUES("1694","479","477","","","","1","1","2333.33","0","5","116.67","2450","2026-01-11 15:43:16","2026-01-11 15:43:16");
INSERT INTO product_sales VALUES("1695","479","476","","","","1","1","1952.38","0","5","97.62","2050","2026-01-11 15:43:16","2026-01-11 15:43:16");
INSERT INTO product_sales VALUES("1696","480","90","","","","1","1","254.24","0","18","45.76","300","2026-01-11 15:46:26","2026-01-11 15:46:26");
INSERT INTO product_sales VALUES("1697","480","655","","","","1","1","476.19","0","5","23.81","500","2026-01-11 15:46:26","2026-01-11 15:46:26");
INSERT INTO product_sales VALUES("1698","480","98","","","","1","1","169.49","0","18","30.51","200","2026-01-11 15:46:26","2026-01-11 15:46:26");
INSERT INTO product_sales VALUES("1699","480","134","","","","1","1","169.49","0","18","30.51","200","2026-01-11 15:46:26","2026-01-11 15:46:26");
INSERT INTO product_sales VALUES("1700","480","489","","","","1","1","3047.62","0","5","152.38","3200","2026-01-11 15:46:26","2026-01-11 15:46:26");
INSERT INTO product_sales VALUES("1701","480","488","","","","1","1","2285.71","0","5","114.29","2400","2026-01-11 15:46:26","2026-01-11 15:46:26");
INSERT INTO product_sales VALUES("1702","481","84","","","","1","1","76.27","0","18","13.73","90","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1703","481","83","","","","1","1","76.27","0","18","13.73","90","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1704","481","21","","","","4","1","23.81","0","5","4.76","100","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1705","481","20","","","","6","1","190.48","0","5","57.14","1200","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1706","481","97","","","","1","1","135.59","0","18","24.41","160","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1707","481","133","","","","1","1","135.59","0","18","24.41","160","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1708","481","487","","","","1","1","2523.81","0","5","126.19","2650","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1709","481","486","","","","1","1","2142.86","0","5","107.14","2250","2026-01-11 15:50:11","2026-01-11 15:50:11");
INSERT INTO product_sales VALUES("1710","482","304","","","","15","1","19.05","0","5","14.29","300","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1711","482","303","","","","15","1","19.05","0","5","14.29","300","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1712","482","86","","","","3","1","186.44","0","18","100.68","660","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1713","482","494","","","","1","1","619.05","0","5","30.95","650","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1714","482","495","","","","1","1","619.05","0","5","30.95","650","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1715","482","661","","","","1","1","2076.19","0","5","103.81","2180","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1716","482","393","","","","1","1","5238.1","0","5","261.9","5500","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1717","482","392","","","","1","1","4285.71","0","5","214.29","4500","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1718","482","493","","","","2","1","571.43","0","5","57.14","1200","2026-01-11 16:07:28","2026-01-11 16:08:20");
INSERT INTO product_sales VALUES("1719","459","20","","","","3","1","142.86","0","5","21.43","450","2026-01-11 16:12:17","2026-01-11 16:12:17");
INSERT INTO product_sales VALUES("1720","483","301","","","","25","1","52.38","0","5","65.48","1375","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1721","483","98","","","","1","1","169.49","0","18","30.51","200","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1722","483","134","","","","1","1","169.49","0","18","30.51","200","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1723","483","21","","","","4","1","23.81","0","5","4.76","100","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1724","483","20","","","","6","1","180.95","0","5","54.29","1140","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1725","483","505","","","","1","1","1509.52","0","5","75.48","1585","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1726","483","504","","","","1","1","1047.62","0","5","52.38","1100","2026-01-11 16:21:03","2026-01-11 16:21:03");
INSERT INTO product_sales VALUES("1727","484","621","","","","1","1","46.61","0","18","8.39","55","2026-01-11 16:24:12","2026-01-11 16:24:12");
INSERT INTO product_sales VALUES("1728","484","64","","","","1","1","211.86","0","18","38.14","250","2026-01-11 16:24:12","2026-01-11 16:24:12");
INSERT INTO product_sales VALUES("1729","484","62","","","","1","1","156.78","0","18","28.22","185","2026-01-11 16:24:12","2026-01-11 16:24:12");
INSERT INTO product_sales VALUES("1733","486","2","","","","1","1","3333.33","0","5","166.67","3500","2026-01-11 16:27:37","2026-01-11 16:27:37");
INSERT INTO product_sales VALUES("1734","487","630","","","","1","1","169.49","0","18","30.51","200","2026-01-11 16:30:52","2026-01-11 16:30:52");
INSERT INTO product_sales VALUES("1735","487","629","","","","1","1","169.49","0","18","30.51","200","2026-01-11 16:30:52","2026-01-11 16:30:52");
INSERT INTO product_sales VALUES("1736","487","419","","","","1","1","2000","0","5","100","2100","2026-01-11 16:30:52","2026-01-11 16:30:52");
INSERT INTO product_sales VALUES("1737","487","420","","","","1","1","1904.76","0","5","95.24","2000","2026-01-11 16:30:52","2026-01-11 16:30:52");
INSERT INTO product_sales VALUES("1738","488","18","","","","1","1","285.71","0","5","14.29","300","2026-01-11 16:36:08","2026-01-11 16:36:08");
INSERT INTO product_sales VALUES("1739","488","310","","","","12","1","28.57","0","5","17.14","360","2026-01-11 16:36:08","2026-01-11 16:36:08");
INSERT INTO product_sales VALUES("1740","488","311","","","","6","1","28.57","0","5","8.57","180","2026-01-11 16:36:08","2026-01-11 16:36:08");
INSERT INTO product_sales VALUES("1741","488","312","","","","6","1","28.57","0","5","8.57","180","2026-01-11 16:36:08","2026-01-11 16:36:08");
INSERT INTO product_sales VALUES("1742","488","627","","","","1","1","584.75","0","18","105.25","690","2026-01-11 16:36:08","2026-01-11 16:36:08");
INSERT INTO product_sales VALUES("1743","488","628","","","","1","1","669.49","0","18","120.51","790","2026-01-11 16:36:08","2026-01-11 16:36:08");
INSERT INTO product_sales VALUES("1744","430","676","","","","1","1","2095.24","0","5","104.76","2200","2026-01-11 16:40:20","2026-01-11 16:40:20");
INSERT INTO product_sales VALUES("1745","489","303","","","","1","1","19.05","0","5","0.95","20","2026-01-12 15:20:18","2026-01-12 15:20:18");
INSERT INTO product_sales VALUES("1746","489","186","","","","1","1","1123.81","0","5","56.19","1180","2026-01-12 15:20:18","2026-01-12 15:20:18");
INSERT INTO product_sales VALUES("1747","490","2","","","","1","1","3142.86","0","5","157.14","3300","2026-01-12 15:21:43","2026-01-12 15:21:43");
INSERT INTO product_sales VALUES("1748","464","591","","","","5","1","114.29","0","5","28.57","600","2026-01-12 17:46:48","2026-01-12 17:46:48");
INSERT INTO product_sales VALUES("1749","447","304","","","","12","1","19.05","0","5","11.43","240","2026-01-12 18:42:49","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1750","447","303","","","","12","1","19.05","0","5","11.43","240","2026-01-12 18:42:49","2026-01-12 18:42:49");
INSERT INTO product_sales VALUES("1751","491","357","","","","11","1","42.37","0","18","83.9","550","2026-01-13 16:09:38","2026-01-13 16:09:38");
INSERT INTO product_sales VALUES("1752","491","89","","","","1","1","169.49","0","18","30.51","200","2026-01-13 16:09:38","2026-01-13 16:09:38");
INSERT INTO product_sales VALUES("1753","491","88","","","","1","1","127.12","0","18","22.88","150","2026-01-13 16:09:38","2026-01-13 16:09:38");
INSERT INTO product_sales VALUES("1754","492","337","","","","2","1","95.24","0","5","9.52","200","2026-01-13 16:13:17","2026-01-13 16:13:17");
INSERT INTO product_sales VALUES("1755","493","7","","","","1","1","476.19","0","5","23.81","500","2026-01-13 16:14:17","2026-01-13 16:14:17");
INSERT INTO product_sales VALUES("1756","494","543","","","","2","1","38.14","0","18","13.73","90","2026-01-13 16:18:37","2026-01-13 16:18:37");
INSERT INTO product_sales VALUES("1757","494","97","","","","1","1","118.64","0","18","21.36","140","2026-01-13 16:18:37","2026-01-13 16:18:37");
INSERT INTO product_sales VALUES("1758","494","133","","","","1","1","118.64","0","18","21.36","140","2026-01-13 16:18:37","2026-01-13 16:18:37");
INSERT INTO product_sales VALUES("1759","494","662","","","","12","1","28.57","0","5","17.14","360","2026-01-13 16:18:37","2026-01-13 16:18:37");
INSERT INTO product_sales VALUES("1760","494","627","","","","1","1","584.75","0","18","105.25","690","2026-01-13 16:18:37","2026-01-13 16:18:37");
INSERT INTO product_sales VALUES("1761","494","628","","","","1","1","661.02","0","18","118.98","780","2026-01-13 16:18:37","2026-01-13 16:18:37");
INSERT INTO product_sales VALUES("1762","495","304","","","","15","1","19.05","0","5","14.29","300","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1763","495","303","","","","15","1","19.05","0","5","14.29","300","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1764","495","657","","","","1","1","619.05","0","5","30.95","650","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1765","495","655","","","","1","1","476.19","0","5","23.81","500","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1766","495","495","","","","1","1","428.57","0","5","21.43","450","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1767","495","498","","","","1","1","428.57","0","5","21.43","450","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1768","495","499","","","","1","1","428.57","0","5","21.43","450","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1769","495","177","","","","1","1","2857.14","0","5","142.86","3000","2026-01-13 16:21:35","2026-01-13 16:21:35");
INSERT INTO product_sales VALUES("1770","495","176","","","","1","1","2380.95","0","5","119.05","2500","2026-01-13 16:21:35","2026-01-13 16:21:35");



CREATE TABLE `product_transfer` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `transfer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `imei_number` text DEFAULT NULL,
  `qty` double NOT NULL,
  `purchase_unit_id` int(11) NOT NULL,
  `net_unit_cost` double NOT NULL,
  `tax_rate` double NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `product_variants` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `variant_id` int(11) NOT NULL,
  `position` int(11) NOT NULL,
  `item_code` varchar(191) NOT NULL,
  `additional_price` double DEFAULT NULL,
  `qty` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO product_variants VALUES("1","72","1","1","S-9999","0","0","2025-03-26 15:26:18","2025-03-26 15:26:18");
INSERT INTO product_variants VALUES("2","72","2","2","M-9999","0","0","2025-03-26 15:26:18","2025-03-26 15:26:18");
INSERT INTO product_variants VALUES("3","72","3","3","L-9999","10","0","2025-03-26 15:26:18","2025-03-26 15:26:18");



CREATE TABLE `product_warehouse` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` varchar(191) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `imei_number` text DEFAULT NULL,
  `warehouse_id` int(11) NOT NULL,
  `qty` double NOT NULL,
  `price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=646 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO product_warehouse VALUES("1","26","","","","1","0","","2025-03-25 19:27:02","2025-08-06 16:34:51");
INSERT INTO product_warehouse VALUES("2","25","","","","1","9","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("3","24","","","","1","5","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("4","23","","","","1","24","","2025-03-25 19:27:02","2025-12-23 13:36:30");
INSERT INTO product_warehouse VALUES("5","22","","","","1","49","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("6","21","","","","1","2","","2025-03-25 19:27:02","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("7","20","","","","1","51","","2025-03-25 19:27:02","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("8","19","","","","1","3","","2025-03-25 19:27:02","2025-08-06 17:15:05");
INSERT INTO product_warehouse VALUES("9","18","","","","1","7","","2025-03-25 19:27:02","2026-01-11 16:36:08");
INSERT INTO product_warehouse VALUES("10","17","","","","1","3","","2025-03-25 19:27:02","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("11","16","","","","1","16","","2025-03-25 19:27:02","2025-12-08 12:07:18");
INSERT INTO product_warehouse VALUES("12","15","","","","1","8","","2025-03-25 19:27:02","2026-01-11 16:40:20");
INSERT INTO product_warehouse VALUES("13","14","","","","1","13","","2025-03-25 19:27:02","2026-01-11 16:40:20");
INSERT INTO product_warehouse VALUES("14","13","","","","1","2","","2025-03-25 19:27:02","2025-11-29 20:05:06");
INSERT INTO product_warehouse VALUES("15","12","","","","1","6","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("16","11","","","","1","4","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("17","10","","","","1","4","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("18","9","","","","1","2","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("19","8","","","","1","2","","2025-03-25 19:27:02","2025-08-06 17:15:05");
INSERT INTO product_warehouse VALUES("20","7","","","","1","1","","2025-03-25 19:27:02","2026-01-13 16:14:17");
INSERT INTO product_warehouse VALUES("21","6","","","","1","17","","2025-03-25 19:27:02","2025-12-20 20:00:56");
INSERT INTO product_warehouse VALUES("22","5","","","","1","18","","2025-03-25 19:27:02","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("23","4","","","","1","4","","2025-03-25 19:27:02","2025-12-02 18:54:02");
INSERT INTO product_warehouse VALUES("24","3","","","","1","7","","2025-03-25 19:27:02","2026-01-12 18:20:00");
INSERT INTO product_warehouse VALUES("25","2","","","","1","28","","2025-03-25 19:27:02","2026-01-12 15:21:43");
INSERT INTO product_warehouse VALUES("26","75","","","","1","0","","2025-03-31 14:47:50","2025-12-30 19:31:17");
INSERT INTO product_warehouse VALUES("27","74","","","","1","0","","2025-03-31 14:47:50","2025-12-30 19:31:17");
INSERT INTO product_warehouse VALUES("28","110","","","","1","8","","2025-03-31 14:47:50","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("29","109","","","","1","11","","2025-03-31 14:47:50","2025-08-07 16:03:54");
INSERT INTO product_warehouse VALUES("30","108","","","","1","0","","2025-03-31 14:47:50","2025-05-02 15:52:05");
INSERT INTO product_warehouse VALUES("31","107","","","","1","6","","2025-03-31 14:47:50","2025-04-18 13:28:14");
INSERT INTO product_warehouse VALUES("32","106","","","","1","4","","2025-03-31 14:47:50","2025-05-02 15:56:15");
INSERT INTO product_warehouse VALUES("33","105","","","","1","4","","2025-03-31 14:47:50","2025-06-28 17:09:26");
INSERT INTO product_warehouse VALUES("34","104","","","","1","11","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("35","103","","","","1","9","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("36","102","","","","1","4","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("37","101","","","","1","12","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("38","100","","","","1","8","","2025-03-31 14:47:50","2025-09-05 16:49:33");
INSERT INTO product_warehouse VALUES("39","99","","","","1","7","","2025-03-31 14:47:50","2025-09-05 16:49:33");
INSERT INTO product_warehouse VALUES("40","98","","","","1","30","","2025-03-31 14:47:50","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("41","97","","","","1","13","","2025-03-31 14:47:50","2026-01-13 16:18:37");
INSERT INTO product_warehouse VALUES("42","96","","","","1","18","","2025-03-31 14:47:50","2026-01-09 13:11:10");
INSERT INTO product_warehouse VALUES("43","95","","","","1","11","","2025-03-31 14:47:50","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("44","94","","","","1","51","","2025-03-31 14:47:50","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("45","93","","","","1","12","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("46","92","","","","1","3","","2025-03-31 14:47:50","2025-11-03 12:13:41");
INSERT INTO product_warehouse VALUES("47","91","","","","1","3","","2025-03-31 14:47:50","2025-09-05 16:49:33");
INSERT INTO product_warehouse VALUES("48","90","","","","1","2","","2025-03-31 14:47:50","2026-01-11 15:46:26");
INSERT INTO product_warehouse VALUES("49","89","","","","1","1","","2025-03-31 14:47:50","2026-01-13 16:09:38");
INSERT INTO product_warehouse VALUES("50","88","","","","1","30","","2025-03-31 14:47:50","2026-01-13 16:09:38");
INSERT INTO product_warehouse VALUES("51","87","","","","1","24","","2025-03-31 14:47:50","2025-12-31 15:22:22");
INSERT INTO product_warehouse VALUES("52","86","","","","1","21","","2025-03-31 14:47:50","2026-01-11 16:08:20");
INSERT INTO product_warehouse VALUES("53","85","","","","1","29","","2025-03-31 14:47:50","2026-01-01 19:50:28");
INSERT INTO product_warehouse VALUES("54","84","","","","1","14","","2025-03-31 14:47:50","2026-01-11 15:50:11");
INSERT INTO product_warehouse VALUES("55","83","","","","1","8","","2025-03-31 14:47:50","2026-01-11 15:50:11");
INSERT INTO product_warehouse VALUES("56","82","","","","1","0","","2025-03-31 14:47:50","2025-07-19 18:09:59");
INSERT INTO product_warehouse VALUES("57","81","","","","1","0","","2025-03-31 14:47:50","2025-05-02 15:57:54");
INSERT INTO product_warehouse VALUES("58","80","","","","1","1","","2025-03-31 14:47:50","2025-12-18 12:24:04");
INSERT INTO product_warehouse VALUES("59","79","","","","1","0","","2025-03-31 14:47:50","2026-01-11 15:12:54");
INSERT INTO product_warehouse VALUES("60","78","","","","1","0","","2025-03-31 14:47:50","2026-01-11 15:12:54");
INSERT INTO product_warehouse VALUES("61","77","","","","1","3","","2025-03-31 14:47:50","2025-12-20 19:43:35");
INSERT INTO product_warehouse VALUES("62","76","","","","1","0","","2025-03-31 14:47:50","2025-08-07 16:03:54");
INSERT INTO product_warehouse VALUES("63","73","","","","1","1","","2025-03-31 14:47:50","2025-12-06 21:39:29");
INSERT INTO product_warehouse VALUES("64","71","","","","1","0","","2025-03-31 14:47:50","2025-12-06 21:39:29");
INSERT INTO product_warehouse VALUES("65","70","","","","1","12","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("66","69","","","","1","8","","2025-03-31 14:47:50","2025-08-02 19:10:21");
INSERT INTO product_warehouse VALUES("67","67","","","","1","9","","2025-03-31 14:47:50","2025-08-02 19:10:21");
INSERT INTO product_warehouse VALUES("68","66","","","","1","9","","2025-03-31 14:47:50","2026-01-09 13:11:10");
INSERT INTO product_warehouse VALUES("69","64","","","","1","9","","2025-03-31 14:47:50","2026-01-11 16:25:42");
INSERT INTO product_warehouse VALUES("70","62","","","","1","10","","2025-03-31 14:47:50","2026-01-11 16:25:42");
INSERT INTO product_warehouse VALUES("71","60","","","","1","11","","2025-03-31 14:47:50","2025-07-19 18:09:59");
INSERT INTO product_warehouse VALUES("72","58","","","","1","3","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("73","56","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("74","54","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("75","52","","","","1","3","","2025-03-31 14:47:50","2026-01-11 14:56:57");
INSERT INTO product_warehouse VALUES("76","51","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("77","50","","","","1","1","","2025-03-31 14:47:50","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("78","49","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("79","48","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("80","47","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("81","46","","","","1","4","","2025-03-31 14:47:50","2025-04-05 14:30:03");
INSERT INTO product_warehouse VALUES("82","45","","","","1","3","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("83","44","","","","1","1","","2025-03-31 14:47:50","2025-05-02 15:37:09");
INSERT INTO product_warehouse VALUES("84","43","","","","1","2","","2025-03-31 14:47:50","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("85","42","","","","1","2","","2025-03-31 14:47:50","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("86","40","","","","1","2","","2025-03-31 14:47:50","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("87","39","","","","1","2","","2025-03-31 14:47:50","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("88","41","","","","1","0","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("89","38","","","","1","0","","2025-03-31 14:47:50","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("90","37","","","","1","0","","2025-03-31 14:47:50","2025-12-27 17:17:04");
INSERT INTO product_warehouse VALUES("91","36","","","","1","0","","2025-03-31 14:47:50","2025-12-27 17:17:04");
INSERT INTO product_warehouse VALUES("92","35","","","","1","0","","2025-03-31 14:47:50","2026-01-11 14:47:46");
INSERT INTO product_warehouse VALUES("93","34","","","","1","0","","2025-03-31 14:47:50","2026-01-11 14:47:46");
INSERT INTO product_warehouse VALUES("94","33","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("95","32","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("96","31","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("97","30","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("98","29","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("99","28","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("100","27","","","","1","1","","2025-03-31 14:47:50","2025-04-05 14:30:04");
INSERT INTO product_warehouse VALUES("101","57","","","","1","0","","2025-03-31 18:51:18","2025-12-23 18:54:30");
INSERT INTO product_warehouse VALUES("102","55","","","","1","0","","2025-03-31 18:51:18","2025-12-18 19:23:47");
INSERT INTO product_warehouse VALUES("103","53","","","","1","0","","2025-03-31 18:51:18","2025-12-23 18:54:30");
INSERT INTO product_warehouse VALUES("104","63","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("105","61","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("106","59","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("107","113","","","","1","1","","2025-03-31 18:51:18","2025-08-07 16:03:54");
INSERT INTO product_warehouse VALUES("108","111","","","","1","1","","2025-03-31 18:51:18","2025-08-07 16:03:54");
INSERT INTO product_warehouse VALUES("109","68","","","","1","0","","2025-03-31 18:51:18","2026-01-09 13:11:10");
INSERT INTO product_warehouse VALUES("110","65","","","","1","0","","2025-03-31 18:51:18","2026-01-09 13:11:10");
INSERT INTO product_warehouse VALUES("111","117","","","","1","1","","2025-03-31 18:51:18","2025-06-06 13:13:04");
INSERT INTO product_warehouse VALUES("112","116","","","","1","1","","2025-03-31 18:51:18","2025-06-06 13:13:04");
INSERT INTO product_warehouse VALUES("113","115","","","","1","0","","2025-03-31 18:51:18","2025-06-07 13:50:23");
INSERT INTO product_warehouse VALUES("114","114","","","","1","0","","2025-03-31 18:51:18","2025-06-07 13:50:23");
INSERT INTO product_warehouse VALUES("115","121","","","","1","0","","2025-03-31 18:51:18","2025-06-03 19:28:09");
INSERT INTO product_warehouse VALUES("116","120","","","","1","0","","2025-03-31 18:51:18","2025-06-03 19:28:09");
INSERT INTO product_warehouse VALUES("117","119","","","","1","0","","2025-03-31 18:51:18","2025-12-18 12:24:04");
INSERT INTO product_warehouse VALUES("118","118","","","","1","0","","2025-03-31 18:51:18","2025-12-18 12:24:04");
INSERT INTO product_warehouse VALUES("119","124","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("120","123","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("121","122","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("122","127","","","","1","0","","2025-03-31 18:51:18","2026-01-02 19:06:37");
INSERT INTO product_warehouse VALUES("123","126","","","","1","0","","2025-03-31 18:51:18","2026-01-02 19:06:37");
INSERT INTO product_warehouse VALUES("124","125","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("125","130","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("126","129","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("127","128","","","","1","1","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("128","132","","","","1","9","","2025-03-31 18:51:18","2025-05-02 15:56:15");
INSERT INTO product_warehouse VALUES("129","131","","","","1","9","","2025-03-31 18:51:18","2025-12-18 13:04:03");
INSERT INTO product_warehouse VALUES("130","134","","","","1","35","","2025-03-31 18:51:18","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("131","133","","","","1","16","","2025-03-31 18:51:18","2026-01-13 16:18:37");
INSERT INTO product_warehouse VALUES("132","138","","","","1","0","","2025-03-31 18:51:18","2025-05-24 17:55:55");
INSERT INTO product_warehouse VALUES("133","137","","","","1","0","","2025-03-31 18:51:18","2025-05-24 17:55:55");
INSERT INTO product_warehouse VALUES("134","136","","","","1","0","","2025-03-31 18:51:18","2025-10-03 18:28:21");
INSERT INTO product_warehouse VALUES("135","135","","","","1","0","","2025-03-31 18:51:18","2025-10-03 18:07:46");
INSERT INTO product_warehouse VALUES("136","140","","","","1","2","","2025-03-31 18:51:18","2025-12-25 18:53:44");
INSERT INTO product_warehouse VALUES("137","139","","","","1","3","","2025-03-31 18:51:18","2025-12-18 19:23:47");
INSERT INTO product_warehouse VALUES("138","142","","","","1","10","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("139","141","","","","1","10","","2025-03-31 18:51:18","2025-04-04 19:48:52");
INSERT INTO product_warehouse VALUES("140","186","","","","1","3","","2025-03-31 19:01:29","2026-01-12 15:20:18");
INSERT INTO product_warehouse VALUES("141","185","","","","1","6","","2025-03-31 19:01:29","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("142","184","","","","1","3","","2025-03-31 19:01:29","2025-12-18 12:24:04");
INSERT INTO product_warehouse VALUES("143","183","","","","1","3","","2025-03-31 19:01:29","2025-06-07 14:40:12");
INSERT INTO product_warehouse VALUES("144","182","","","","1","0","","2025-03-31 19:01:29","2025-06-07 14:31:55");
INSERT INTO product_warehouse VALUES("145","181","","","","1","0","","2025-03-31 19:01:29","2025-06-07 14:31:55");
INSERT INTO product_warehouse VALUES("146","180","","","","1","0","","2025-03-31 19:01:29","2025-07-05 18:51:31");
INSERT INTO product_warehouse VALUES("147","179","","","","1","0","","2025-03-31 19:01:29","2025-07-05 18:51:31");
INSERT INTO product_warehouse VALUES("148","178","","","","1","2","","2025-03-31 19:01:29","2025-04-04 19:37:33");
INSERT INTO product_warehouse VALUES("149","177","","","","1","1","","2025-03-31 19:01:29","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("150","176","","","","1","1","","2025-03-31 19:01:29","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("151","175","","","","1","1","","2025-03-31 19:01:29","2025-05-26 18:52:59");
INSERT INTO product_warehouse VALUES("152","174","","","","1","1","","2025-03-31 19:01:29","2025-05-26 18:52:59");
INSERT INTO product_warehouse VALUES("153","173","","","","1","2","","2025-03-31 19:01:29","2025-04-04 19:37:33");
INSERT INTO product_warehouse VALUES("154","172","","","","1","0","","2025-03-31 19:01:29","2026-01-11 15:07:26");
INSERT INTO product_warehouse VALUES("155","171","","","","1","0","","2025-03-31 19:01:29","2025-10-31 19:22:31");
INSERT INTO product_warehouse VALUES("156","170","","","","1","0","","2025-03-31 19:01:29","2025-12-12 15:11:29");
INSERT INTO product_warehouse VALUES("157","169","","","","1","0","","2025-03-31 19:01:29","2026-01-11 15:07:26");
INSERT INTO product_warehouse VALUES("158","168","","","","1","0","","2025-03-31 19:01:29","2025-07-05 18:36:37");
INSERT INTO product_warehouse VALUES("159","167","","","","1","1","","2025-03-31 19:01:29","2025-07-05 18:36:37");
INSERT INTO product_warehouse VALUES("160","166","","","","1","1","","2025-03-31 19:01:29","2025-06-14 13:40:09");
INSERT INTO product_warehouse VALUES("161","165","","","","1","2","","2025-03-31 19:01:29","2025-04-04 19:37:33");
INSERT INTO product_warehouse VALUES("162","282","","","","1","764","","2025-04-01 17:12:57","2025-07-31 17:43:12");
INSERT INTO product_warehouse VALUES("163","285","","","","1","7","","2025-04-01 18:22:14","2026-01-11 14:40:13");
INSERT INTO product_warehouse VALUES("164","262","","","","1","6","","2025-04-01 18:51:39","2025-05-27 14:40:59");
INSERT INTO product_warehouse VALUES("165","260","","","","1","6","","2025-04-01 18:51:39","2025-12-06 17:27:15");
INSERT INTO product_warehouse VALUES("166","261","","","","1","5","","2025-04-01 18:51:39","2025-05-02 15:51:24");
INSERT INTO product_warehouse VALUES("167","259","","","","1","5","","2025-04-01 18:51:39","2025-04-01 18:51:39");
INSERT INTO product_warehouse VALUES("168","258","","","","1","9","","2025-04-01 18:51:39","2025-05-02 15:42:01");
INSERT INTO product_warehouse VALUES("169","283","","","","1","2505","","2025-04-03 18:20:39","2025-10-04 18:10:44");
INSERT INTO product_warehouse VALUES("170","278","","","","1","2","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("171","279","","","","1","2","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("172","280","","","","1","2","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("173","277","","","","1","1","","2025-04-04 18:48:58","2025-05-02 15:57:54");
INSERT INTO product_warehouse VALUES("174","276","","","","1","1","","2025-04-04 18:48:58","2025-05-02 15:57:54");
INSERT INTO product_warehouse VALUES("175","275","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("176","274","","","","1","0","","2025-04-04 18:48:58","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("177","273","","","","1","0","","2025-04-04 18:48:58","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("178","272","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("179","271","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("180","270","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("181","269","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("182","268","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("183","267","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("184","266","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("185","265","","","","1","1","","2025-04-04 18:48:58","2025-04-04 18:48:58");
INSERT INTO product_warehouse VALUES("186","257","","","","1","0","","2025-04-04 19:14:26","2025-04-30 12:51:04");
INSERT INTO product_warehouse VALUES("187","256","","","","1","0","","2025-04-04 19:14:26","2025-04-30 12:51:04");
INSERT INTO product_warehouse VALUES("188","255","","","","1","0","","2025-04-04 19:14:26","2025-04-30 12:51:04");
INSERT INTO product_warehouse VALUES("189","254","","","","1","0","","2025-04-04 19:14:26","2025-11-18 14:26:40");
INSERT INTO product_warehouse VALUES("190","253","","","","1","1","","2025-04-04 19:14:26","2025-04-30 12:29:38");
INSERT INTO product_warehouse VALUES("191","252","","","","1","1","","2025-04-04 19:14:26","2025-11-03 12:16:42");
INSERT INTO product_warehouse VALUES("192","251","","","","1","4","","2025-04-04 19:14:26","2025-04-30 12:29:38");
INSERT INTO product_warehouse VALUES("193","250","","","","1","1","","2025-04-04 19:14:26","2025-06-11 22:53:45");
INSERT INTO product_warehouse VALUES("194","249","","","","1","0","","2025-04-04 19:14:26","2025-05-30 10:49:15");
INSERT INTO product_warehouse VALUES("195","246","","","","1","0","","2025-04-04 19:14:26","2025-05-20 19:42:26");
INSERT INTO product_warehouse VALUES("196","248","","","","1","0","","2025-04-04 19:14:26","2025-05-02 15:39:20");
INSERT INTO product_warehouse VALUES("197","247","","","","1","1","","2025-04-04 19:14:26","2025-04-30 12:29:38");
INSERT INTO product_warehouse VALUES("198","245","","","","1","0","","2025-04-04 19:14:26","2025-06-14 13:28:07");
INSERT INTO product_warehouse VALUES("199","244","","","","1","1","","2025-04-04 19:14:26","2025-04-30 12:29:38");
INSERT INTO product_warehouse VALUES("200","299","","","","1","0","","2025-04-05 14:56:44","2025-05-02 15:39:20");
INSERT INTO product_warehouse VALUES("201","298","","","","1","0","","2025-04-05 14:56:44","2025-05-02 15:39:20");
INSERT INTO product_warehouse VALUES("202","297","","","","1","0","","2025-04-05 14:56:44","2025-05-02 15:39:20");
INSERT INTO product_warehouse VALUES("203","296","","","","1","0","","2025-04-05 14:56:44","2025-05-02 15:41:15");
INSERT INTO product_warehouse VALUES("204","295","","","","1","1","","2025-04-05 14:56:44","2025-11-10 12:28:08");
INSERT INTO product_warehouse VALUES("205","294","","","","1","3","","2025-04-05 14:56:44","2025-04-08 18:00:16");
INSERT INTO product_warehouse VALUES("206","293","","","","1","12","","2025-04-05 14:56:44","2025-04-08 18:00:16");
INSERT INTO product_warehouse VALUES("207","292","","","","1","9","","2025-04-05 14:56:44","2025-11-29 20:26:39");
INSERT INTO product_warehouse VALUES("208","291","","","","1","0","","2025-04-05 14:56:44","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("209","290","","","","1","1","","2025-04-05 14:56:44","2025-04-08 18:00:16");
INSERT INTO product_warehouse VALUES("210","289","","","","1","1","","2025-04-05 14:56:44","2025-06-05 13:16:29");
INSERT INTO product_warehouse VALUES("211","288","","","","1","1","","2025-04-05 14:56:44","2025-04-08 18:00:16");
INSERT INTO product_warehouse VALUES("212","287","","","","1","0","","2025-04-05 14:56:44","2025-12-04 19:08:11");
INSERT INTO product_warehouse VALUES("213","286","","","","1","1","","2025-04-05 14:56:44","2025-04-08 18:00:16");
INSERT INTO product_warehouse VALUES("214","302","","","","1","543","","2025-04-05 15:38:59","2026-01-11 16:40:20");
INSERT INTO product_warehouse VALUES("215","301","","","","1","168","","2025-04-05 15:38:59","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("216","300","","","","1","330","","2025-04-05 15:38:59","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("217","232","","","","1","0","","2025-04-05 18:35:52","2025-12-18 12:47:35");
INSERT INTO product_warehouse VALUES("218","231","","","","1","1","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("219","230","","","","1","1","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("220","192","","","","1","0","","2025-04-05 18:35:52","2026-01-06 16:07:29");
INSERT INTO product_warehouse VALUES("221","229","","","","1","1","","2025-04-05 18:35:52","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("222","228","","","","1","3","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("223","227","","","","1","3","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("224","226","","","","1","1","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("225","225","","","","1","1","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("226","224","","","","1","1","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("227","223","","","","1","1","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("228","222","","","","1","5","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("229","221","","","","1","2","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("230","220","","","","1","0","","2025-04-05 18:35:52","2025-12-20 19:43:35");
INSERT INTO product_warehouse VALUES("231","219","","","","1","2","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("232","218","","","","1","2","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("233","217","","","","1","5","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("234","216","","","","1","3","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("235","215","","","","1","3","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("236","214","","","","1","3","","2025-04-05 18:35:52","2025-04-28 17:55:10");
INSERT INTO product_warehouse VALUES("237","213","","","","1","1","","2025-04-05 18:35:52","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("238","212","","","","1","1","","2025-04-05 18:35:52","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("239","211","","","","1","2","","2025-04-05 18:35:52","2025-06-12 18:36:08");
INSERT INTO product_warehouse VALUES("240","210","","","","1","1","","2025-04-05 18:35:52","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("241","209","","","","1","0","","2025-04-05 18:35:52","2025-08-02 18:58:26");
INSERT INTO product_warehouse VALUES("242","208","","","","1","2","","2025-04-05 18:35:52","2025-06-12 18:36:08");
INSERT INTO product_warehouse VALUES("243","207","","","","1","1","","2025-04-05 18:35:52","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("244","206","","","","1","1","","2025-04-05 18:35:52","2025-07-05 18:36:37");
INSERT INTO product_warehouse VALUES("245","205","","","","1","1","","2025-04-05 18:35:52","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("246","204","","","","1","3","","2025-04-05 18:35:52","2025-06-21 12:43:15");
INSERT INTO product_warehouse VALUES("247","242","","","","1","3","","2025-04-05 18:48:00","2025-10-04 18:39:14");
INSERT INTO product_warehouse VALUES("248","203","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("249","202","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("250","201","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("251","200","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("252","199","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("253","198","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("254","264","","","","1","2","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("255","263","","","","1","2","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("256","195","","","","1","2","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("257","194","","","","1","6","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("258","193","","","","1","0","","2025-04-05 18:48:00","2025-12-18 12:47:35");
INSERT INTO product_warehouse VALUES("259","191","","","","1","3","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("260","190","","","","1","46","","2025-04-05 18:48:00","2025-07-01 13:51:55");
INSERT INTO product_warehouse VALUES("261","189","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("262","188","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("263","187","","","","1","1","","2025-04-05 18:48:00","2025-04-05 18:48:00");
INSERT INTO product_warehouse VALUES("264","241","","","","1","39","","2025-04-05 18:50:40","2025-05-02 15:40:52");
INSERT INTO product_warehouse VALUES("265","240","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("266","239","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("267","238","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("268","237","","","","1","10","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("269","236","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("270","235","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("271","234","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("272","233","","","","1","1","","2025-04-05 18:50:40","2025-04-05 18:50:40");
INSERT INTO product_warehouse VALUES("273","308","","","","1","50","","2025-04-05 19:17:23","2025-04-11 17:55:53");
INSERT INTO product_warehouse VALUES("274","307","","","","1","101","","2025-04-05 19:17:23","2025-12-31 15:16:41");
INSERT INTO product_warehouse VALUES("275","306","","","","1","251","","2025-04-05 19:17:23","2026-01-07 14:22:06");
INSERT INTO product_warehouse VALUES("276","304","","","","1","420","","2025-04-05 19:17:23","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("277","305","","","","1","212","","2025-04-05 19:17:23","2025-12-31 12:52:09");
INSERT INTO product_warehouse VALUES("278","303","","","","1","409","","2025-04-05 19:17:23","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("279","309","","","","1","0","","2025-04-08 18:00:16","2025-05-10 14:58:00");
INSERT INTO product_warehouse VALUES("280","315","","","","1","100","","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_warehouse VALUES("281","314","","","","1","197","","2025-04-11 18:37:21","2025-05-10 14:53:54");
INSERT INTO product_warehouse VALUES("282","313","","","","1","200","","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO product_warehouse VALUES("283","310","","","","1","88","","2025-04-11 18:37:21","2026-01-11 16:36:08");
INSERT INTO product_warehouse VALUES("284","311","","","","1","45","","2025-04-11 18:37:21","2026-01-11 16:36:08");
INSERT INTO product_warehouse VALUES("285","312","","","","1","94","","2025-04-11 18:37:21","2026-01-11 16:36:08");
INSERT INTO product_warehouse VALUES("286","337","","","","1","76","","2025-04-14 19:47:59","2026-01-13 16:13:17");
INSERT INTO product_warehouse VALUES("287","336","","","","1","72","","2025-04-14 19:47:59","2025-04-14 19:47:59");
INSERT INTO product_warehouse VALUES("288","335","","","","1","72","","2025-04-14 19:47:59","2025-04-14 19:47:59");
INSERT INTO product_warehouse VALUES("289","334","","","","1","462","","2025-04-14 19:47:59","2025-12-25 19:49:40");
INSERT INTO product_warehouse VALUES("290","342","","","","1","29","","2025-04-17 19:25:50","2025-12-10 11:56:17");
INSERT INTO product_warehouse VALUES("291","341","","","","1","28","","2025-04-17 19:25:50","2026-01-03 19:10:30");
INSERT INTO product_warehouse VALUES("292","340","","","","1","27","","2025-04-17 19:25:50","2026-01-11 13:47:37");
INSERT INTO product_warehouse VALUES("293","339","","","","1","10","","2025-04-17 19:25:50","2026-01-11 13:47:37");
INSERT INTO product_warehouse VALUES("294","348","","","","1","7","","2025-04-17 19:25:50","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("295","347","","","","1","2","","2025-04-17 19:25:50","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("296","346","","","","1","4","","2025-04-17 19:25:50","2026-01-07 14:22:06");
INSERT INTO product_warehouse VALUES("297","350","","","","1","10","","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_warehouse VALUES("298","351","","","","1","10","","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_warehouse VALUES("299","349","","","","1","9","","2025-04-17 19:25:50","2025-12-27 17:17:04");
INSERT INTO product_warehouse VALUES("300","345","","","","1","1","","2025-04-17 19:25:50","2025-06-14 19:23:34");
INSERT INTO product_warehouse VALUES("301","344","","","","1","0","","2025-04-17 19:25:50","2025-06-14 19:23:34");
INSERT INTO product_warehouse VALUES("302","343","","","","1","2","","2025-04-17 19:25:50","2025-11-03 12:15:59");
INSERT INTO product_warehouse VALUES("303","354","","","","1","10","","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_warehouse VALUES("304","353","","","","1","10","","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO product_warehouse VALUES("305","352","","","","1","0","","2025-04-17 19:25:50","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("306","338","","","","1","125","","2025-04-17 19:25:50","2026-01-11 15:35:21");
INSERT INTO product_warehouse VALUES("307","330","","","","1","0","","2025-04-17 19:29:52","2025-08-02 18:58:26");
INSERT INTO product_warehouse VALUES("308","331","","","","1","0","","2025-04-17 19:29:52","2025-07-05 18:48:05");
INSERT INTO product_warehouse VALUES("309","332","","","","1","0","","2025-04-17 19:29:52","2025-08-02 18:58:26");
INSERT INTO product_warehouse VALUES("310","329","","","","1","0","","2025-04-17 19:29:52","2025-06-28 17:09:26");
INSERT INTO product_warehouse VALUES("311","328","","","","1","0","","2025-04-17 19:29:52","2025-06-28 17:09:26");
INSERT INTO product_warehouse VALUES("312","327","","","","1","0","","2025-04-17 19:29:52","2025-05-19 12:04:03");
INSERT INTO product_warehouse VALUES("313","326","","","","1","0","","2025-04-17 19:29:52","2025-05-19 12:04:03");
INSERT INTO product_warehouse VALUES("314","325","","","","1","1","","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_warehouse VALUES("315","324","","","","1","1","","2025-04-17 19:29:52","2025-04-17 19:29:52");
INSERT INTO product_warehouse VALUES("316","323","","","","1","0","","2025-04-17 19:29:52","2025-06-04 20:14:16");
INSERT INTO product_warehouse VALUES("317","322","","","","1","0","","2025-04-17 19:29:52","2025-06-04 20:14:16");
INSERT INTO product_warehouse VALUES("318","321","","","","1","0","","2025-04-17 19:29:52","2025-06-23 16:00:59");
INSERT INTO product_warehouse VALUES("319","320","","","","1","0","","2025-04-17 19:29:52","2025-06-23 16:00:59");
INSERT INTO product_warehouse VALUES("320","319","","","","1","0","","2025-04-17 19:29:52","2025-06-12 16:10:06");
INSERT INTO product_warehouse VALUES("321","318","","","","1","0","","2025-04-17 19:29:52","2025-06-12 16:10:06");
INSERT INTO product_warehouse VALUES("322","317","","","","1","0","","2025-04-17 19:29:52","2025-07-19 19:24:48");
INSERT INTO product_warehouse VALUES("323","316","","","","1","0","","2025-04-17 19:29:52","2025-07-19 19:24:48");
INSERT INTO product_warehouse VALUES("324","333","","","","1","3","","2025-04-19 16:12:52","2025-04-19 16:12:52");
INSERT INTO product_warehouse VALUES("325","112","","","","1","0","","2025-04-19 18:15:08","2025-05-02 15:50:07");
INSERT INTO product_warehouse VALUES("326","361","","","","1","4","","2025-04-19 18:29:50","2026-01-11 15:12:54");
INSERT INTO product_warehouse VALUES("327","355","","","","1","114","","2025-04-19 18:29:50","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("328","356","","","","1","136","","2025-04-19 18:29:50","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("329","360","","","","1","97","","2025-04-19 18:29:50","2025-07-12 13:01:58");
INSERT INTO product_warehouse VALUES("330","359","","","","1","139","","2025-04-19 18:29:50","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("331","358","","","","1","82","","2025-04-19 18:29:50","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("332","357","","","","1","118","","2025-04-19 18:29:50","2026-01-13 16:09:38");
INSERT INTO product_warehouse VALUES("333","386","","","","1","0","","2025-04-24 14:58:58","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("334","385","","","","1","1","","2025-04-24 14:58:58","2025-12-02 14:24:02");
INSERT INTO product_warehouse VALUES("335","384","","","","1","0","","2025-04-24 14:58:58","2025-06-07 13:50:23");
INSERT INTO product_warehouse VALUES("336","380","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("337","379","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("338","378","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("339","377","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("340","376","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("341","375","","","","1","0","","2025-04-24 14:58:58","2025-11-29 20:23:39");
INSERT INTO product_warehouse VALUES("342","374","","","","1","0","","2025-04-24 14:58:58","2025-11-29 20:23:39");
INSERT INTO product_warehouse VALUES("343","367","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("344","366","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("345","371","","","","1","0","","2025-04-24 14:58:58","2025-05-28 18:16:00");
INSERT INTO product_warehouse VALUES("346","370","","","","1","0","","2025-04-24 14:58:58","2025-05-28 18:16:00");
INSERT INTO product_warehouse VALUES("347","373","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("348","372","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("349","383","","","","1","1","","2025-04-24 14:58:58","2026-01-11 16:00:47");
INSERT INTO product_warehouse VALUES("350","382","","","","1","0","","2025-04-24 14:58:58","2026-01-11 16:00:47");
INSERT INTO product_warehouse VALUES("351","381","","","","1","1","","2025-04-24 14:58:58","2025-12-03 16:46:44");
INSERT INTO product_warehouse VALUES("352","369","","","","1","0","","2025-04-24 14:58:58","2025-12-18 12:59:37");
INSERT INTO product_warehouse VALUES("353","368","","","","1","0","","2025-04-24 14:58:58","2025-12-18 12:59:37");
INSERT INTO product_warehouse VALUES("354","365","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("355","364","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("356","363","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("357","362","","","","1","1","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO product_warehouse VALUES("358","387","","","","1","1","","2025-04-30 12:29:38","2025-04-30 12:29:38");
INSERT INTO product_warehouse VALUES("359","396","","","","1","1","","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_warehouse VALUES("360","397","","","","1","1","","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_warehouse VALUES("361","395","","","","1","1","","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_warehouse VALUES("362","394","","","","1","1","","2025-05-02 18:33:06","2025-05-02 18:33:06");
INSERT INTO product_warehouse VALUES("363","393","","","","1","0","","2025-05-02 18:33:06","2026-01-11 16:08:20");
INSERT INTO product_warehouse VALUES("364","392","","","","1","0","","2025-05-02 18:33:06","2026-01-11 16:08:20");
INSERT INTO product_warehouse VALUES("365","391","","","","1","0","","2025-05-02 18:33:06","2025-06-04 19:07:55");
INSERT INTO product_warehouse VALUES("366","390","","","","1","0","","2025-05-02 18:33:06","2025-06-04 19:07:55");
INSERT INTO product_warehouse VALUES("367","389","","","","1","0","","2025-05-02 18:33:06","2026-01-12 18:13:23");
INSERT INTO product_warehouse VALUES("368","388","","","","1","0","","2025-05-02 18:33:06","2026-01-12 18:13:23");
INSERT INTO product_warehouse VALUES("369","408","","","","1","10","","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_warehouse VALUES("370","404","","","","1","2","","2025-05-15 15:04:51","2025-07-19 18:09:59");
INSERT INTO product_warehouse VALUES("371","403","","","","1","0","","2025-05-15 15:04:51","2025-05-24 17:53:18");
INSERT INTO product_warehouse VALUES("372","402","","","","1","0","","2025-05-15 15:04:51","2025-05-24 17:53:18");
INSERT INTO product_warehouse VALUES("373","401","","","","1","2","","2025-05-15 15:04:51","2025-12-03 16:56:43");
INSERT INTO product_warehouse VALUES("374","400","","","","1","0","","2025-05-15 15:04:51","2025-12-03 16:56:43");
INSERT INTO product_warehouse VALUES("375","399","","","","1","0","","2025-05-15 15:04:51","2025-12-01 19:02:58");
INSERT INTO product_warehouse VALUES("376","398","","","","1","0","","2025-05-15 15:04:51","2025-12-01 19:02:58");
INSERT INTO product_warehouse VALUES("377","406","","","","1","10","","2025-05-15 15:04:51","2025-05-15 15:04:51");
INSERT INTO product_warehouse VALUES("378","407","","","","1","6","","2025-05-15 15:04:51","2025-07-05 18:54:19");
INSERT INTO product_warehouse VALUES("379","405","","","","1","0","","2025-05-15 15:04:51","2025-10-03 18:21:47");
INSERT INTO product_warehouse VALUES("380","418","","","","1","2","","2025-05-17 19:44:11","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("381","417","","","","1","2","","2025-05-17 19:44:11","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("382","416","","","","1","0","","2025-05-17 19:44:11","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("383","415","","","","1","1","","2025-05-17 19:44:11","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("384","414","","","","1","0","","2025-05-17 19:44:11","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("385","413","","","","1","1","","2025-05-17 19:44:12","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("386","412","","","","1","2","","2025-05-17 19:44:12","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("387","411","","","","1","2","","2025-05-17 19:44:12","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("388","410","","","","1","2","","2025-05-17 19:44:12","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("389","409","","","","1","1","","2025-05-17 19:44:12","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("390","426","","","","1","2","","2025-05-31 20:28:39","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("391","425","","","","1","2","","2025-05-31 20:28:39","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("392","424","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("393","434","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("394","433","","","","1","1","","2025-05-31 20:28:39","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("395","436","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("396","435","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("397","432","","","","1","2","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("398","431","","","","1","2","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("399","428","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("400","427","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("401","430","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("402","429","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("403","423","","","","1","2","","2025-05-31 20:28:39","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("404","422","","","","1","2","","2025-05-31 20:28:39","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("405","421","","","","1","0","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("406","420","","","","1","0","","2025-05-31 20:28:39","2026-01-11 16:30:52");
INSERT INTO product_warehouse VALUES("407","419","","","","1","0","","2025-05-31 20:28:39","2026-01-11 16:30:52");
INSERT INTO product_warehouse VALUES("408","437","","","","1","1","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("409","438","","","","1","1","","2025-05-31 20:28:39","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("410","440","","","","1","50","","2025-06-06 14:07:17","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("411","439","","","","1","50","","2025-06-06 14:07:17","2025-10-10 16:56:10");
INSERT INTO product_warehouse VALUES("412","441","","","","1","10","","2025-06-30 17:53:42","2025-12-18 12:59:37");
INSERT INTO product_warehouse VALUES("413","442","","","","1","0","","2025-06-30 19:08:23","2026-01-11 16:36:23");
INSERT INTO product_warehouse VALUES("414","443","","","","1","0","","2025-06-30 19:08:23","2025-06-30 19:16:27");
INSERT INTO product_warehouse VALUES("415","446","","","","1","1","","2025-07-31 17:40:50","2025-07-31 17:42:29");
INSERT INTO product_warehouse VALUES("416","445","","","","1","1","","2025-07-31 17:40:50","2025-07-31 17:42:29");
INSERT INTO product_warehouse VALUES("417","444","","","","1","0","","2025-07-31 17:40:50","2025-10-31 19:06:15");
INSERT INTO product_warehouse VALUES("418","447","","","","1","1","","2025-07-31 17:41:11","2025-07-31 17:42:29");
INSERT INTO product_warehouse VALUES("419","468","","","","1","0","","2025-08-15 15:22:47","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("420","469","","","","1","0","","2025-08-15 15:22:47","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("421","461","","","","1","0","","2025-08-15 15:23:30","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("422","462","","","","1","0","","2025-08-15 15:23:30","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("423","471","","","","1","1","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("424","470","","","","1","1","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("425","467","","","","1","1","","2025-09-08 16:54:15","2025-12-06 21:36:58");
INSERT INTO product_warehouse VALUES("426","466","","","","1","1","","2025-09-08 16:54:15","2025-12-06 21:36:58");
INSERT INTO product_warehouse VALUES("427","465","","","","1","18","","2025-09-08 16:54:15","2025-12-23 18:54:30");
INSERT INTO product_warehouse VALUES("428","464","","","","1","0","","2025-09-08 16:54:15","2025-12-01 17:38:10");
INSERT INTO product_warehouse VALUES("429","463","","","","1","1","","2025-09-08 16:54:15","2025-12-01 17:38:10");
INSERT INTO product_warehouse VALUES("430","460","","","","1","1","","2025-09-08 16:54:15","2025-11-06 17:58:04");
INSERT INTO product_warehouse VALUES("431","458","","","","1","2","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("432","457","","","","1","2","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("433","456","","","","1","1","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("434","454","","","","1","2","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("435","453","","","","1","0","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("436","452","","","","1","0","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("437","451","","","","1","2","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("438","450","","","","1","2","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("439","449","","","","1","0","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("440","448","","","","1","0","","2025-09-08 16:54:15","2025-11-06 17:53:22");
INSERT INTO product_warehouse VALUES("441","475","","","","1","5","","2025-10-03 17:43:58","2025-12-18 19:23:47");
INSERT INTO product_warehouse VALUES("442","474","","","","1","5","","2025-10-03 17:43:58","2025-10-18 17:15:20");
INSERT INTO product_warehouse VALUES("443","473","","","","1","10","","2025-10-03 17:43:58","2025-12-18 14:04:25");
INSERT INTO product_warehouse VALUES("444","472","","","","1","7","","2025-10-03 17:43:58","2025-12-18 14:04:25");
INSERT INTO product_warehouse VALUES("445","503","","","","1","3","","2025-10-20 16:11:23","2026-01-11 15:43:16");
INSERT INTO product_warehouse VALUES("446","502","","","","1","5","","2025-10-20 16:11:23","2025-10-31 18:42:01");
INSERT INTO product_warehouse VALUES("447","501","","","","1","4","","2025-10-20 16:11:23","2026-01-11 15:07:26");
INSERT INTO product_warehouse VALUES("448","500","","","","1","4","","2025-10-20 16:11:23","2026-01-11 15:07:26");
INSERT INTO product_warehouse VALUES("449","499","","","","1","4","","2025-10-20 16:11:23","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("450","498","","","","1","4","","2025-10-20 16:11:23","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("451","497","","","","1","10","","2025-10-20 16:11:23","2025-10-31 18:42:01");
INSERT INTO product_warehouse VALUES("452","496","","","","1","3","","2025-10-20 16:11:23","2026-01-12 18:13:23");
INSERT INTO product_warehouse VALUES("453","495","","","","1","0","","2025-10-20 16:11:23","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("454","494","","","","1","4","","2025-10-20 16:11:23","2026-01-11 16:08:20");
INSERT INTO product_warehouse VALUES("455","493","","","","1","0","","2025-10-20 16:11:23","2026-01-12 18:13:23");
INSERT INTO product_warehouse VALUES("456","492","","","","1","1","","2025-10-20 16:11:23","2026-01-11 15:43:16");
INSERT INTO product_warehouse VALUES("457","490","","","","1","6","","2025-10-20 16:11:23","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("458","491","","","","1","3","","2025-10-20 16:11:23","2026-01-12 18:42:49");
INSERT INTO product_warehouse VALUES("459","489","","","","1","0","","2025-10-20 16:11:23","2026-01-11 15:46:26");
INSERT INTO product_warehouse VALUES("460","488","","","","1","0","","2025-10-20 16:11:23","2026-01-11 15:46:26");
INSERT INTO product_warehouse VALUES("461","487","","","","1","0","","2025-10-20 16:11:23","2026-01-11 15:50:11");
INSERT INTO product_warehouse VALUES("462","486","","","","1","0","","2025-10-20 16:11:23","2026-01-11 15:50:11");
INSERT INTO product_warehouse VALUES("463","485","","","","1","1","","2025-10-20 16:11:23","2025-10-31 18:42:02");
INSERT INTO product_warehouse VALUES("464","484","","","","1","1","","2025-10-20 16:11:23","2025-10-31 18:42:02");
INSERT INTO product_warehouse VALUES("465","483","","","","1","2","","2025-10-20 16:11:23","2026-01-01 19:50:28");
INSERT INTO product_warehouse VALUES("466","482","","","","1","0","","2025-10-20 16:11:23","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("467","481","","","","1","1","","2025-10-20 16:11:23","2025-10-31 18:42:02");
INSERT INTO product_warehouse VALUES("468","480","","","","1","1","","2025-10-20 16:11:23","2025-10-31 18:42:02");
INSERT INTO product_warehouse VALUES("469","479","","","","1","0","","2025-10-20 16:11:23","2025-12-22 18:21:51");
INSERT INTO product_warehouse VALUES("470","478","","","","1","0","","2025-10-20 16:11:23","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("471","477","","","","1","1","","2025-10-20 16:11:23","2026-01-11 15:43:16");
INSERT INTO product_warehouse VALUES("472","476","","","","1","0","","2025-10-20 16:11:23","2026-01-11 15:43:16");
INSERT INTO product_warehouse VALUES("473","546","","","","1","1","","2025-10-29 19:31:37","2025-12-23 15:30:35");
INSERT INTO product_warehouse VALUES("474","545","","","","1","1","","2025-10-29 19:31:37","2025-12-23 15:30:35");
INSERT INTO product_warehouse VALUES("475","535","","","","1","2","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("476","534","","","","1","2","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("477","533","","","","1","2","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("478","532","","","","1","3","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("479","531","","","","1","6","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("480","530","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("481","529","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("482","528","","","","1","2","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("483","527","","","","1","2","","2025-10-31 18:41:46","2025-11-29 20:23:39");
INSERT INTO product_warehouse VALUES("484","526","","","","1","1","","2025-10-31 18:41:46","2025-11-29 20:23:39");
INSERT INTO product_warehouse VALUES("485","525","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("486","524","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("487","523","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("488","522","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("489","521","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("490","520","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("491","519","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("492","518","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("493","517","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("494","516","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("495","515","","","","1","1","","2025-10-31 18:41:46","2025-12-03 12:22:30");
INSERT INTO product_warehouse VALUES("496","514","","","","1","1","","2025-10-31 18:41:46","2025-12-03 12:22:30");
INSERT INTO product_warehouse VALUES("497","513","","","","1","1","","2025-10-31 18:41:46","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("498","512","","","","1","1","","2025-10-31 18:41:46","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("499","511","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("500","510","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("501","509","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("502","508","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("503","507","","","","1","1","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("504","506","","","","1","2","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO product_warehouse VALUES("505","505","","","","1","1","","2025-10-31 18:41:46","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("506","504","","","","1","0","","2025-10-31 18:41:46","2026-01-11 16:21:03");
INSERT INTO product_warehouse VALUES("507","559","","","","1","0","","2025-10-31 18:45:20","2025-11-27 14:57:43");
INSERT INTO product_warehouse VALUES("508","560","","","","1","0","","2025-10-31 18:45:20","2025-11-27 14:57:43");
INSERT INTO product_warehouse VALUES("509","558","","","","1","0","","2025-10-31 18:45:20","2026-01-03 19:06:59");
INSERT INTO product_warehouse VALUES("510","557","","","","1","0","","2025-10-31 18:45:20","2026-01-03 19:06:59");
INSERT INTO product_warehouse VALUES("511","555","","","","1","0","","2025-10-31 18:45:20","2025-12-08 15:37:06");
INSERT INTO product_warehouse VALUES("512","556","","","","1","0","","2025-10-31 18:45:20","2025-12-08 15:37:06");
INSERT INTO product_warehouse VALUES("513","553","","","","1","4","","2025-10-31 18:45:20","2025-11-27 14:57:43");
INSERT INTO product_warehouse VALUES("514","554","","","","1","4","","2025-10-31 18:45:20","2025-11-27 14:57:43");
INSERT INTO product_warehouse VALUES("515","551","","","","1","0","","2025-10-31 18:45:20","2025-12-18 14:04:25");
INSERT INTO product_warehouse VALUES("516","552","","","","1","0","","2025-10-31 18:45:20","2025-12-18 14:04:25");
INSERT INTO product_warehouse VALUES("517","550","","","","1","0","","2025-10-31 18:45:20","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("518","549","","","","1","0","","2025-10-31 18:45:20","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("519","548","","","","1","0","","2025-10-31 18:45:20","2025-12-04 19:18:59");
INSERT INTO product_warehouse VALUES("520","547","","","","1","0","","2025-10-31 18:45:20","2025-12-04 19:18:59");
INSERT INTO product_warehouse VALUES("521","542","","","","1","1","","2025-10-31 18:59:39","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("522","544","","","","1","36","","2025-10-31 18:59:39","2025-12-25 18:29:38");
INSERT INTO product_warehouse VALUES("523","543","","","","1","36","","2025-10-31 18:59:39","2026-01-13 16:18:37");
INSERT INTO product_warehouse VALUES("524","541","","","","1","0","","2025-10-31 18:59:39","2025-12-03 17:08:23");
INSERT INTO product_warehouse VALUES("525","540","","","","1","0","","2025-10-31 18:59:39","2025-12-03 17:08:23");
INSERT INTO product_warehouse VALUES("526","539","","","","1","1","","2025-10-31 18:59:39","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("527","538","","","","1","1","","2025-10-31 18:59:39","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("528","537","","","","1","1","","2025-10-31 18:59:39","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("529","536","","","","1","1","","2025-10-31 18:59:39","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("530","561","","","","1","1","","2025-10-31 18:59:59","2025-10-31 18:59:59");
INSERT INTO product_warehouse VALUES("531","576","","","","1","20","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("532","575","","","","1","6","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("533","574","","","","1","6","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("534","573","","","","1","5","","2025-11-05 15:32:37","2025-11-27 14:57:43");
INSERT INTO product_warehouse VALUES("535","572","","","","1","4","","2025-11-05 15:32:37","2025-11-29 20:35:48");
INSERT INTO product_warehouse VALUES("536","571","","","","1","6","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("537","570","","","","1","6","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("538","569","","","","1","4","","2025-11-05 15:32:37","2025-12-05 20:08:57");
INSERT INTO product_warehouse VALUES("539","568","","","","1","4","","2025-11-05 15:32:37","2025-12-05 20:08:57");
INSERT INTO product_warehouse VALUES("540","567","","","","1","1","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("541","566","","","","1","1","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("542","565","","","","1","1","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("543","564","","","","1","1","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("544","563","","","","1","1","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("545","562","","","","1","1","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO product_warehouse VALUES("546","459","","","","1","1","","2025-11-06 17:53:22","2025-11-06 17:58:04");
INSERT INTO product_warehouse VALUES("547","593","","","","1","30","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("548","592","","","","1","30","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("549","591","","","","1","15","","2025-11-22 19:09:05","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("550","590","","","","1","11","","2025-11-22 19:09:05","2026-01-09 13:11:10");
INSERT INTO product_warehouse VALUES("551","589","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("552","588","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("553","587","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("554","586","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("555","585","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("556","584","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("557","583","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("558","582","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("559","581","","","","1","0","","2025-11-22 19:09:05","2025-12-01 17:55:05");
INSERT INTO product_warehouse VALUES("560","580","","","","1","0","","2025-11-22 19:09:05","2025-12-01 17:55:05");
INSERT INTO product_warehouse VALUES("561","579","","","","1","2","","2025-11-22 19:09:05","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("562","578","","","","1","2","","2025-11-22 19:09:05","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("563","577","","","","1","1","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO product_warehouse VALUES("564","618","","","","1","0","","2025-12-15 15:18:52","2026-01-02 19:09:55");
INSERT INTO product_warehouse VALUES("565","617","","","","1","0","","2025-12-15 15:18:52","2026-01-02 19:09:55");
INSERT INTO product_warehouse VALUES("566","616","","","","1","0","","2025-12-15 15:18:52","2026-01-11 15:15:06");
INSERT INTO product_warehouse VALUES("567","615","","","","1","0","","2025-12-15 15:18:52","2026-01-11 15:15:06");
INSERT INTO product_warehouse VALUES("568","614","","","","1","0","","2025-12-15 15:18:52","2025-12-18 13:04:03");
INSERT INTO product_warehouse VALUES("569","613","","","","1","0","","2025-12-15 15:18:52","2025-12-18 13:04:03");
INSERT INTO product_warehouse VALUES("570","612","","","","1","1","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("571","611","","","","1","1","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("572","610","","","","1","1","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("573","609","","","","1","0","","2025-12-15 15:18:52","2026-01-03 19:10:30");
INSERT INTO product_warehouse VALUES("574","608","","","","1","0","","2025-12-15 15:18:52","2026-01-03 19:10:30");
INSERT INTO product_warehouse VALUES("575","607","","","","1","0","","2025-12-15 15:18:52","2026-01-11 16:12:17");
INSERT INTO product_warehouse VALUES("576","606","","","","1","0","","2025-12-15 15:18:52","2026-01-11 16:12:17");
INSERT INTO product_warehouse VALUES("577","605","","","","1","1","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("578","604","","","","1","1","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("579","603","","","","1","1","","2025-12-15 15:18:52","2026-01-01 18:50:22");
INSERT INTO product_warehouse VALUES("580","602","","","","1","1","","2025-12-15 15:18:52","2026-01-01 18:50:22");
INSERT INTO product_warehouse VALUES("581","601","","","","1","1","","2025-12-15 15:18:52","2025-12-23 18:22:26");
INSERT INTO product_warehouse VALUES("582","600","","","","1","1","","2025-12-15 15:18:52","2025-12-23 18:22:26");
INSERT INTO product_warehouse VALUES("583","599","","","","1","0","","2025-12-15 15:18:52","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("584","598","","","","1","0","","2025-12-15 15:18:52","2026-01-09 16:01:58");
INSERT INTO product_warehouse VALUES("585","597","","","","1","2","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("586","596","","","","1","2","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("587","595","","","","1","2","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("588","594","","","","1","2","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO product_warehouse VALUES("589","632","","","","1","2","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("590","631","","","","1","2","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("591","630","","","","1","14","","2025-12-17 17:56:48","2026-01-11 16:30:52");
INSERT INTO product_warehouse VALUES("592","629","","","","1","14","","2025-12-17 17:56:48","2026-01-11 16:30:52");
INSERT INTO product_warehouse VALUES("593","628","","","","1","1","","2025-12-17 17:56:48","2026-01-13 16:18:37");
INSERT INTO product_warehouse VALUES("594","627","","","","1","1","","2025-12-17 17:56:48","2026-01-13 16:18:37");
INSERT INTO product_warehouse VALUES("595","626","","","","1","1","","2025-12-17 17:56:48","2025-12-31 16:25:38");
INSERT INTO product_warehouse VALUES("596","625","","","","1","1","","2025-12-17 17:56:48","2025-12-31 16:25:38");
INSERT INTO product_warehouse VALUES("597","624","","","","1","1","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("598","623","","","","1","1","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("599","622","","","","1","20","","2025-12-17 17:56:48","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("600","621","","","","1","116","","2025-12-17 17:56:48","2026-01-11 16:25:42");
INSERT INTO product_warehouse VALUES("601","620","","","","1","2","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("602","619","","","","1","2","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO product_warehouse VALUES("603","633","","","","1","86","","2025-12-18 12:32:33","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("604","634","","","","1","2","","2025-12-20 19:29:37","2026-01-01 19:50:28");
INSERT INTO product_warehouse VALUES("605","635","","","","1","0","","2025-12-22 18:35:50","2025-12-30 19:31:17");
INSERT INTO product_warehouse VALUES("606","636","","","","1","0","","2025-12-23 20:01:07","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("607","637","","","","1","200","","2025-12-25 17:15:29","2025-12-25 17:15:29");
INSERT INTO product_warehouse VALUES("608","644","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("609","643","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("610","642","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("611","641","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("612","640","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("613","639","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("614","638","","","","1","1","","2025-12-25 17:41:36","2025-12-25 17:41:36");
INSERT INTO product_warehouse VALUES("615","662","","","","1","188","","2026-01-03 16:33:21","2026-01-13 16:18:37");
INSERT INTO product_warehouse VALUES("616","661","","","","1","0","","2026-01-03 16:33:21","2026-01-11 16:08:20");
INSERT INTO product_warehouse VALUES("617","660","","","","1","0","","2026-01-03 16:33:21","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("618","659","","","","1","0","","2026-01-03 16:33:21","2026-01-11 14:11:25");
INSERT INTO product_warehouse VALUES("619","658","","","","1","0","","2026-01-03 16:33:21","2026-01-11 15:12:54");
INSERT INTO product_warehouse VALUES("620","657","","","","1","1","","2026-01-03 16:33:21","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("621","656","","","","1","0","","2026-01-03 16:33:21","2026-01-11 15:12:54");
INSERT INTO product_warehouse VALUES("622","655","","","","1","0","","2026-01-03 16:33:21","2026-01-13 16:21:35");
INSERT INTO product_warehouse VALUES("623","654","","","","1","1","","2026-01-03 16:33:21","2026-01-11 16:00:47");
INSERT INTO product_warehouse VALUES("624","653","","","","1","0","","2026-01-03 16:33:21","2026-01-11 14:11:25");
INSERT INTO product_warehouse VALUES("625","652","","","","1","1","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_warehouse VALUES("626","651","","","","1","1","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_warehouse VALUES("627","650","","","","1","0","","2026-01-03 16:33:21","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("628","649","","","","1","0","","2026-01-03 16:33:21","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("629","648","","","","1","1","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_warehouse VALUES("630","647","","","","1","1","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_warehouse VALUES("631","646","","","","1","1","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_warehouse VALUES("632","645","","","","1","1","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO product_warehouse VALUES("633","666","","","","1","2","","2026-01-03 17:15:45","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("634","665","","","","1","2","","2026-01-03 17:15:45","2026-01-03 17:18:16");
INSERT INTO product_warehouse VALUES("635","664","","","","1","1","","2026-01-03 17:15:45","2026-01-07 14:22:06");
INSERT INTO product_warehouse VALUES("636","663","","","","1","1","","2026-01-03 17:15:45","2026-01-07 14:22:06");
INSERT INTO product_warehouse VALUES("637","672","","","","1","2","","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("638","673","","","","1","2","","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("639","671","","","","1","2","","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("640","670","","","","1","2","","2026-01-11 13:40:44","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("641","669","","","","1","15","","2026-01-11 13:40:44","2026-01-12 17:46:48");
INSERT INTO product_warehouse VALUES("642","674","","","","1","100","","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("643","667","","","","1","20","","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO product_warehouse VALUES("644","675","","","","1","100","","2026-01-11 15:35:21","2026-01-11 15:35:21");
INSERT INTO product_warehouse VALUES("645","676","","","","1","1","","2026-01-11 16:36:23","2026-01-11 16:40:20");



CREATE TABLE `products` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `code` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `barcode_symbology` varchar(191) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `purchase_unit_id` int(11) NOT NULL,
  `sale_unit_id` int(11) NOT NULL,
  `cost` varchar(191) NOT NULL,
  `price` varchar(191) NOT NULL,
  `qty` double DEFAULT NULL,
  `alert_quantity` double DEFAULT NULL,
  `promotion` tinyint(4) DEFAULT NULL,
  `promotion_price` varchar(191) DEFAULT NULL,
  `starting_date` varchar(200) DEFAULT NULL,
  `last_date` date DEFAULT NULL,
  `tax_id` int(11) DEFAULT NULL,
  `tax_method` int(11) DEFAULT NULL,
  `image` longtext DEFAULT NULL,
  `file` varchar(191) DEFAULT NULL,
  `is_variant` tinyint(1) DEFAULT NULL,
  `is_batch` tinyint(1) DEFAULT NULL,
  `is_diffPrice` tinyint(1) DEFAULT NULL,
  `is_imei` tinyint(1) DEFAULT NULL,
  `featured` tinyint(4) DEFAULT NULL,
  `product_list` varchar(191) DEFAULT NULL,
  `variant_list` varchar(191) DEFAULT NULL,
  `qty_list` varchar(191) DEFAULT NULL,
  `price_list` varchar(191) DEFAULT NULL,
  `product_details` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `hsn_code` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=677 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO products VALUES("1","586A","2000052102255861","standard","UPCE","5","2","1","1","1","2125","4250","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","0","2025-03-24 18:11:46","2025-03-25 17:16:27","83062920");
INSERT INTO products VALUES("2","K/W DESTROYER GOLDEN PU POLISH","100302250002","standard","UPCE","3","1","1","1","1","2021.6","4499","28","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:32:45","2026-01-12 15:21:43","950699");
INSERT INTO products VALUES("3","CB03T K/W BULLET SCOOP","100302250003","standard","UPCE","3","1","1","1","1","1074.64","2199","7","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:38:57","2026-01-12 18:20:00","950699");
INSERT INTO products VALUES("4","CB12EA K/W COBRA SCOOP","100302250004","standard","UPCE","3","1","1","1","1","835.24","1495","4","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:42:41","2025-12-02 18:54:02","950699");
INSERT INTO products VALUES("5","CB07F H/W DB SUPER VK-18XL","100302250005","standard","UPCE","3","1","1","1","1","547.96","998","18","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:44:52","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("6","CB18 H/W SUPER PRACTICE AA","100302250006","standard","UPCE","3","1","1","1","1","457.52","898","17","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:46:21","2025-12-20 20:00:56","950699");
INSERT INTO products VALUES("7","CBS-8A H/W C/BAT SUPER NX-250 NO.2","100302250007","standard","UPCE","3","1","1","1","1","340.48","500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:49:17","2026-01-13 16:14:17","950699");
INSERT INTO products VALUES("8","CBS-8A H/W C/BAT SUPER NX-250 NO.3","100302250008","standard","UPCE","3","1","1","1","1","351.12","550","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:50:37","2025-08-06 17:15:05","950699");
INSERT INTO products VALUES("9","CBS-8A H/W C/BAT SUPER NX-250 NO.4","100302250009","standard","UPCE","3","1","1","1","1","361.76","600","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:52:15","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("10","CBS-8A H/W C/BAT SUPER NX-250 NO.5","100302250010","standard","UPCE","3","1","1","1","1","372.4","650","4","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:01:28","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("11","CB01C K/W C/BAT MAX POWER W.F.COVER","100302250011","standard","UPCE","3","1","1","1","1","1553.44","3000","4","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:08:55","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("12","CB04 K/W C/BAT CT-100 W.F.COVER","100302250012","standard","UPCE","3","1","1","1","1","1154.44","2500","6","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:23:26","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("13","PCB01 C/BAT PLASTIC NO.1","100302250013","standard","UPCE","3","1","1","1","1","92.736","150","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:25:06","2025-11-29 20:05:06","950300");
INSERT INTO products VALUES("14","PCB01 C/BAT PLASTIC NO.3","100302250014","standard","UPCE","3","1","1","1","1","105.84","200","13","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:26:35","2026-01-11 16:40:20","950300");
INSERT INTO products VALUES("15","PCB01 C/BAT PLASTIC NO.5","100302250015","standard","UPCE","3","1","1","1","1","139.104","250","8","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:28:29","2026-01-11 16:40:20","950300");
INSERT INTO products VALUES("16","PCB01 C/BAT D/B PLASTIC NO.8","100302250016","standard","UPCE","3","1","1","1","1","201.6","400","16","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:32:03","2025-12-08 12:07:18","950300");
INSERT INTO products VALUES("17","6 PCB01 C/BAT D/B PLASTIC BLACK NO.8","100302250017","standard","UPCE","3","1","1","1","1","181.44","400","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:33:10","2025-10-04 18:39:14","950300");
INSERT INTO products VALUES("18","7 PCS01 PLASTIC CRICKET STUMP SET","500302250018","standard","UPCE","3","5","1","1","1","176.4","300","7","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:36:00","2026-01-11 16:36:08","950300");
INSERT INTO products VALUES("19","PCS02 PLASTIC CRICKET STUMP SET JR.","500302250019","standard","UPCE","3","5","1","1","1","105.84","200","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:36:54","2025-08-06 17:15:05","950300");
INSERT INTO products VALUES("20","CS03 C/STUMP SOLDIER S/W","500302250020","standard","UPCE","3","5","1","1","1","94.76","200","51","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:39:28","2026-01-11 16:21:03","950699");
INSERT INTO products VALUES("21","WB02 W/BAILS NATURAL POLISH","600302250021","standard","UPCE","3","6","1","1","1","8.512","25","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:40:44","2026-01-11 16:21:03","950699");
INSERT INTO products VALUES("22","IG04 I/GLOVES NX-100","400302250022","standard","UPCE","3","4","1","1","1","30.856","50","49","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:41:47","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("23","ABDOMINAL GUARDS MEN","700302250023","standard","UPCE","3","7","1","1","1","58.52","150","24","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:44:30","2025-12-23 13:36:30","950699");
INSERT INTO products VALUES("24","AG08 A/GUARD WOMEN FENDER","700302250024","standard","UPCE","3","7","1","1","1","47.88","100","5","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:45:23","2025-07-31 17:43:12","950699");
INSERT INTO products VALUES("25","BG06 B/GLOVES PRACTICE","400302250025","standard","UPCE","3","4","1","1","1","212.8","300","9","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:46:32","2025-07-31 17:43:12","420321");
INSERT INTO products VALUES("26","TB TENIS BALL LIGHT","900302250026","standard","UPCE","3","9","1","1","1","29.792","60","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:47:54","2025-08-06 16:34:51","95066100");
INSERT INTO products VALUES("27","TROPHY-GOLD-GT-109-A","200402250027","standard","UPCE","4","2","1","1","1","2226","4000","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 11:54:14","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("28","TROPHY-GOLD-GT-109-B","200402250028","standard","UPCE","4","2","1","1","1","2671.2","4800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 11:58:44","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("29","TROPHY-GOLD-GT-109-C","200402250029","standard","UPCE","4","2","1","1","1","3099.6","5600","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 11:59:56","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("30","TROPHY-SILVER-GT-110-A","200402250030","standard","UPCE","4","2","1","1","1","2226","4000","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:08:10","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("31","TROPHY-SILVER-GT-110-B","200402250031","standard","UPCE","4","2","1","1","1","2671.2","4800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:17:38","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("32","TROPHY-SILVER-GT-110-C","200402250032","standard","UPCE","4","2","1","1","1","3099.6","5550","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:19:53","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("33","TROPHY-SILVER-384-A","200402250033","standard","UPCE","4","2","1","1","1","2171.4","3900","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:29:06","2025-04-05 14:30:04","830621");
INSERT INTO products VALUES("34","TROPHY-SILVER-384-B","200402250034","standard","UPCE","4","2","1","1","1","2847.6","5100","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:36:12","2026-01-11 14:47:46","830621");
INSERT INTO products VALUES("35","TROPHY-SILVER-384-C","200402250035","standard","UPCE","4","2","1","1","1","3351.6","6000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:37:37","2026-01-11 14:47:46","830621");
INSERT INTO products VALUES("36","TROPHY-GOLD-532-A","200402250036","standard","UPCE","4","2","1","1","1","709.8","1300","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 13:02:15","2025-12-27 17:17:04","830621");
INSERT INTO products VALUES("37","TROPHY-GOLD-532-B","200402250037","standard","UPCE","4","2","1","1","1","999.6","1800","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 13:49:05","2025-12-27 17:17:04","830621");
INSERT INTO products VALUES("38","TROPHY-GOLD-532-C","200402250038","standard","UPCE","4","2","1","1","1","1213.8","2200","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:32:23","2025-10-04 18:39:14","830621");
INSERT INTO products VALUES("39","TROPHY-GOLD/SILVER-538-A","200402250039","standard","UPCE","4","2","1","1","1","665.44","1550","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:42:05","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("40","TROPHY-GOLD/SILVER-538-B","200402250040","standard","UPCE","4","2","1","1","1","937.125","2250","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:43:29","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("41","TROPHY-GOLD-532-D","200402250041","standard","UPCE","4","2","1","1","1","1549.8","2800","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:43:31","2025-10-04 18:39:14","830621");
INSERT INTO products VALUES("42","TROPHY-GOLD/SILVER-538-C","200402250042","standard","UPCE","4","2","1","1","1","1137.94","2750","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:44:37","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("43","TROPHY-GOLD/SILVER-538-D","200402250043","standard","UPCE","4","2","1","1","1","1452.94","3500","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:45:21","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("44","PLATE-GOLD-WITH-VELVET-BOX-3824-8&amp;amp;amp;quot;-A","200402250044","standard","UPCE","4","2","1","1","1","546.64","950","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:46:11","2025-05-02 15:37:09","442199");
INSERT INTO products VALUES("45","PLATE-GOLD-WITH-VELVET-BOX-3824-10&quot;-B","200402250045","standard","UPCE","4","2","1","1","1","747.24","1300","3","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:47:14","2025-10-04 18:39:14","442199");
INSERT INTO products VALUES("46","PLATE-GOLD-WITH-VELVET-BOX-3824-12&quot;-C","200402250046","standard","UPCE","4","2","1","1","1","947.84","1650","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:50:10","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("47","PLATE-SILVER-WITH-VELVET-BOX-3825-8&quot;-A","200402250047","standard","UPCE","4","2","1","1","1","496.49","850","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:51:10","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("48","PLATE-SILVER-WITH-VELVET-BOX-3825-10&quot;-B","200402250048","standard","UPCE","4","2","1","1","1","697.09","1200","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:53:00","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("49","PLATE-SILVER-WITH-VELVET-BOX-3825-12&quot;-C","200402250049","standard","UPCE","4","2","1","1","1","897.69","1550","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:53:53","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("50","PLATE-GOLD-WITH-VELVET-BOX-3826-8&quot;-A","200402250050","standard","UPCE","4","2","1","1","1","546.64","950","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:56:35","2026-01-09 16:01:58","442199");
INSERT INTO products VALUES("51","PLATE-GOLD-WITH-VELVET-BOX-3826-10&quot;-B","200402250051","standard","UPCE","4","2","1","1","1","747.24","1300","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:01:04","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("52","PLATE-GOLD-WITH-VELVET-BOX-3826-12&quot;-C","200402250052","standard","UPCE","4","2","1","1","1","947.84","1650","3","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:17:05","2026-01-11 14:56:57","442199");
INSERT INTO products VALUES("53","GOLD TROPHY MCG 209. A","200402250053","standard","UPCE","4","2","1","1","1","626.06","1500","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:17:40","2025-12-23 18:54:30","830629");
INSERT INTO products VALUES("54","PLATE-GOLD-WITH-VELVET-BOX-3827-8&quot;-A","200402250054","standard","UPCE","4","2","1","1","1","496.49","850","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:18:11","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("55","GOLD TROPHY MCG 209. B","200402250055","standard","UPCE","4","2","1","1","1","854.96","2050","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:18:32","2025-12-18 19:23:47","830629");
INSERT INTO products VALUES("56","PLATE-GOLD-WITH-VELVET-BOX-3827-10&quot;-B","200402250056","standard","UPCE","4","2","1","1","1","697.09","1200","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:18:51","2025-04-05 14:30:03","442199");
INSERT INTO products VALUES("57","GOLD TROPHY MCG 209. C","200402250057","standard","UPCE","4","2","1","1","1","1019.81","2450","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:19:33","2025-12-23 18:54:30","830629");
INSERT INTO products VALUES("58","PLATE-GOLD-WITH-VELVET-BOX-3827-12&quot;-C","200402250058","standard","UPCE","4","2","1","1","1","897.69","1650","3","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:20:10","2025-10-04 18:39:14","442199");
INSERT INTO products VALUES("59","TROPHY 262. A GOLD","200402250059","standard","UPCE","4","2","1","1","1","1423.8","2550","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:20:31","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("60","TROPHY 6117. A GOLD","200402250060","standard","UPCE","4","2","1","1","1","87.62","150","11","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:21:03","2025-07-19 18:09:59","392690");
INSERT INTO products VALUES("61","TROPHY 262. B GOLD","200402250061","standard","UPCE","4","2","1","1","1","1927.8","3450","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:21:18","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("62","TROPHY 6117. B GOLD","200402250062","standard","UPCE","4","2","1","1","1","119.48","210","10","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:21:49","2026-01-11 16:25:42","392690");
INSERT INTO products VALUES("63","TROPHY 262. C GOLD","200402250063","standard","UPCE","4","2","1","1","1","2431.8","4350","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:22:15","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("64","TROPHY 6117. C GOLD","200402250064","standard","UPCE","4","2","1","1","1","167.27","300","9","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:22:35","2026-01-11 16:25:42","392690");
INSERT INTO products VALUES("65","TROPHY 310. A","200402250065","standard","UPCE","4","2","1","1","1","2058","3700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:22:57","2026-01-09 13:11:10","830621");
INSERT INTO products VALUES("66","TROPHY 6123. A GOLD","200402250066","standard","UPCE","4","2","1","1","1","57.53","100","9","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:23:15","2026-01-09 13:11:10","392690");
INSERT INTO products VALUES("67","TROPHY 6123. B GOLD","200402250067","standard","UPCE","4","2","1","1","1","92.93","160","9","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:24:08","2025-08-02 19:10:21","392690");
INSERT INTO products VALUES("68","TROPHY 310. B","200402250068","standard","UPCE","4","2","1","1","1","2478","4450","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:24:18","2026-01-09 13:11:10","830621");
INSERT INTO products VALUES("69","TROPHY 6123. C GOLD","200402250069","standard","UPCE","4","2","1","1","1","110.63","200","8","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:24:48","2025-08-02 19:10:21","392690");
INSERT INTO products VALUES("70","TROPHY 6123. D GOLD","200402250070","standard","UPCE","4","2","1","1","1","172.58","300","12","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:25:28","2025-04-05 14:30:03","392690");
INSERT INTO products VALUES("71","TROPHY 6132. B   GOLD","200402250071","standard","UPCE","4","2","1","1","1","130.98","230","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:26:07","2025-12-06 21:39:29","392690");
INSERT INTO products VALUES("72","1901A","20113003250072","standard","UPCE","11","2","1","1","1","1000","2000","0","","","","","","1","1","zummXD2dvAtI.png","","1","","","","","","","","","this is test product with variant","0","2025-03-26 15:26:18","2025-03-26 15:26:44","");
INSERT INTO products VALUES("73","TROPHY 6132. C GOLD","200402250073","standard","UPCE","4","2","1","1","1","172.58","300","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:26:59","2025-12-06 21:39:29","392690");
INSERT INTO products VALUES("74","WINDOW-TROPHY-7311-A","200402250074","standard","UPCE","4","2","1","1","1","225.68","400","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:31:28","2025-12-30 19:31:17","392690");
INSERT INTO products VALUES("75","WINDOW-TROPHY-7311-B","200402250075","standard","UPCE","4","2","1","1","1","307.98","550","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:31:30","2025-12-30 19:31:17","392690");
INSERT INTO products VALUES("76","TROPHY 6132. D GOLD","200402250076","standard","UPCE","4","2","1","1","1","252.23","440","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-08-07 16:03:54","392690");
INSERT INTO products VALUES("77","TROPHY 6133. B GOLD","200402250077","standard","UPCE","4","2","1","1","1","137.18","240","3","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-12-20 19:43:35","392690");
INSERT INTO products VALUES("78","TROPHY 6133. C GOLD","200402250078","standard","UPCE","4","2","1","1","1","172.58","300","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 15:12:54","392690");
INSERT INTO products VALUES("79","TROPHY 6133. D GOLD","200402250079","standard","UPCE","4","2","1","1","1","256.65","440","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 15:12:54","392690");
INSERT INTO products VALUES("80","TROPHY 6215. A","200402250080","standard","UPCE","4","2","1","1","1","69.92","120","1","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-12-18 12:24:04","392690");
INSERT INTO products VALUES("81","TROPHY 6215. B","200402250081","standard","UPCE","4","2","1","1","1","86.73","150","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-05-02 15:57:54","392690");
INSERT INTO products VALUES("82","TROPHY 6215. C","200402250082","standard","UPCE","4","2","1","1","1","104.43","180","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-07-19 18:09:59","392690");
INSERT INTO products VALUES("83","GOLD 6218. A","200402250083","standard","UPCE","4","2","1","1","1","51.33","90","8","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 15:50:11","392690");
INSERT INTO products VALUES("84","TROPHY 6220. A","200402250084","standard","UPCE","4","2","1","1","1","47.79","90","14","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 15:50:11","392690");
INSERT INTO products VALUES("85","TROPHY 6225. A","200402250085","standard","UPCE","4","2","1","1","1","87.62","180","29","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-01 19:50:28","392690");
INSERT INTO products VALUES("86","TROPHY 6225. B","200402250086","standard","UPCE","4","2","1","1","1","119.48","240","21","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 16:08:20","392690");
INSERT INTO products VALUES("87","TROPHY 6225. C","200402250087","standard","UPCE","4","2","1","1","1","141.6","300","24","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-12-31 15:22:22","392690");
INSERT INTO products VALUES("88","TROPHY-GOLD-6326-A","200402250088","standard","UPCE","4","2","1","1","1","97.35","200","30","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-13 16:09:38","392690");
INSERT INTO products VALUES("89","TROPHY-GOLD-6326-B","200402250089","standard","UPCE","4","2","1","1","1","119.48","250","1","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-13 16:09:38","392690");
INSERT INTO products VALUES("90","TROPHY-GOLD-6326-C","200402250090","standard","UPCE","4","2","1","1","1","146.03","300","2","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 15:46:26","392690");
INSERT INTO products VALUES("91","TROPHY-GOLD-6327-A","200402250091","standard","UPCE","4","2","1","1","1","77.88","150","3","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-09-05 16:49:33","392690");
INSERT INTO products VALUES("92","TROPHY-GOLD-6327-B","200402250092","standard","UPCE","4","2","1","1","1","101.78","180","3","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-11-03 12:13:41","392690");
INSERT INTO products VALUES("93","TROPHY-GOLD-6327-C","200402250093","standard","UPCE","4","2","1","1","1","119.48","210","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-04-05 14:30:03","392690");
INSERT INTO products VALUES("94","TROPHY-GOLD-6328-A","200402250094","standard","UPCE","4","2","1","1","1","72.5","180","51","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-03 17:18:16","392690");
INSERT INTO products VALUES("95","TROPHY-GOLD-6328-B","200402250095","standard","UPCE","4","2","1","1","1","106.2","210","11","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-09 16:01:58","392690");
INSERT INTO products VALUES("96","TROPHY-GOLD-6328-C","200402250096","standard","UPCE","4","2","1","1","1","123.9","260","18","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-09 13:11:10","392690");
INSERT INTO products VALUES("97","TROPHY-GOLD-6334-A","200402250097","standard","UPCE","4","2","1","1","1","77.88","160","13","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-13 16:18:37","392690");
INSERT INTO products VALUES("98","TROPHY-GOLD-6334-B","200402250098","standard","UPCE","4","2","1","1","1","101.78","200","30","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-11 16:21:03","392690");
INSERT INTO products VALUES("99","TROPHY-GOLD-6354-A","200402250099","standard","UPCE","4","2","1","1","1","84.08","150","7","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-09-05 16:49:33","392690");
INSERT INTO products VALUES("100","TROPHY-GOLD-6354-B","200402250100","standard","UPCE","4","2","1","1","1","107.97","200","8","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-09-05 16:49:33","392690");
INSERT INTO products VALUES("101","TROPHY-GOLD-6354-C","200402250101","standard","UPCE","4","2","1","1","1","128.33","250","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-04-05 14:30:03","392690");
INSERT INTO products VALUES("102","TROPHY-GOLD-6357-A","200402250102","standard","UPCE","4","2","1","1","1","84.08","150","4","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-10-04 18:39:14","392690");
INSERT INTO products VALUES("103","TROPHY-GOLD-6357-B","200402250103","standard","UPCE","4","2","1","1","1","107.97","200","9","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-10-04 18:39:14","392690");
INSERT INTO products VALUES("104","TROPHY-GOLD-6357-C","200402250104","standard","UPCE","4","2","1","1","1","128.33","250","11","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-10-04 18:39:14","392690");
INSERT INTO products VALUES("105","TROPHY-GOLD-6360-A","200402250105","standard","UPCE","4","2","1","1","1","86.73","150","4","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-06-28 17:09:26","392690");
INSERT INTO products VALUES("106","TROPHY-GOLD-6360-B","200402250106","standard","UPCE","4","2","1","1","1","110.63","200","4","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-05-02 15:56:15","392690");
INSERT INTO products VALUES("107","TROPHY-GOLD-6360-C","200402250107","standard","UPCE","4","2","1","1","1","150.45","250","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-04-18 13:28:14","392690");
INSERT INTO products VALUES("108","WINDOW-TROPHY-7305-A","200402250108","standard","UPCE","4","2","1","1","1","146.03","250","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-05-02 15:52:05","392690");
INSERT INTO products VALUES("109","WINDOW-TROPHY-7305-B","200402250109","standard","UPCE","4","2","1","1","1","216.83","400","11","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-08-07 16:03:54","392690");
INSERT INTO products VALUES("110","WINDOW-TROPHY-7305-C","200402250110","standard","UPCE","4","2","1","1","1","261.08","450","8","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2026-01-12 17:46:48","392690");
INSERT INTO products VALUES("111","TROPHY 310. C","200402250111","standard","UPCE","4","2","1","1","1","3024","5400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:54:51","2025-08-07 16:03:54","830621");
INSERT INTO products VALUES("112","TROPHY 11111 ACRYLIC","200402250112","standard","UPCE","9","2","1","1","1","230","250","0","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:44:30","2025-05-02 15:50:07","83062120");
INSERT INTO products VALUES("113","TROPHY 310. D","200402250113","standard","UPCE","4","2","1","1","1","3696","6600","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-08-07 16:03:54","830621");
INSERT INTO products VALUES("114","TROPHY 311. A","200402250114","standard","UPCE","4","2","1","1","1","2058","3700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-06-07 13:50:23","830621");
INSERT INTO products VALUES("115","TROPHY 311. B","200402250115","standard","UPCE","4","2","1","1","1","2478","4450","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-06-07 13:50:23","830621");
INSERT INTO products VALUES("116","TROPHY 311. C","200402250116","standard","UPCE","4","2","1","1","1","3024","5400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-06-06 13:13:04","830621");
INSERT INTO products VALUES("117","TROPHY 311. D","200402250117","standard","UPCE","4","2","1","1","1","3696","6600","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-06-06 13:13:04","830621");
INSERT INTO products VALUES("118","TROPHY-GOLD/SILVER-313-A","200402250118","standard","UPCE","4","2","1","1","1","1929.38","4600","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:49:32","2025-12-18 12:24:04","830629");
INSERT INTO products VALUES("119","TROPHY-GOLD/SILVER-313-B","200402250119","standard","UPCE","4","2","1","1","1","2323.13","5550","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:49:32","2025-12-18 12:24:04","830621");
INSERT INTO products VALUES("120","TROPHY-GOLD/SILVER-313-C","200402250120","standard","UPCE","4","2","1","1","1","3024","5400","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-06-03 19:28:09","830621");
INSERT INTO products VALUES("121","TROPHY-GOLD/SILVER-313-D","200402250121","standard","UPCE","4","2","1","1","1","3696","6600","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-06-03 19:28:09","830621");
INSERT INTO products VALUES("122","TROPHY 353. A","200402250122","standard","UPCE","4","2","1","1","1","1562.4","2800","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("123","TROPHY 353. B","200402250123","standard","UPCE","4","2","1","1","1","1797.6","3250","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("124","TROPHY 353. C","200402250124","standard","UPCE","4","2","1","1","1","2062.2","3700","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("125","TROPHY-GOLD-383-A","200402250125","standard","UPCE","4","2","1","1","1","2171.4","3900","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("126","TROPHY-GOLD-383-B","200402250126","standard","UPCE","4","2","1","1","1","2847.6","5100","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2026-01-02 19:06:37","830621");
INSERT INTO products VALUES("127","TROPHY-GOLD-383-C","200402250127","standard","UPCE","4","2","1","1","1","3351.6","6000","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2026-01-02 19:06:37","830621");
INSERT INTO products VALUES("128","TROPHY-GOLD/SILVER-527-A","200402250128","standard","UPCE","4","2","1","1","1","2767.8","4950","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("129","TROPHY-GOLD/SILVER-527-B","200402250129","standard","UPCE","4","2","1","1","1","3355.8","6000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("130","TROPHY-GOLD/SILVER-527-C","200402250130","standard","UPCE","4","2","1","1","1","4523.4","8100","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","830621");
INSERT INTO products VALUES("131","Trophy 5527. A","200402250131","standard","UPCE","4","2","1","1","1","100.89","200","9","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-12-18 13:04:03","392690");
INSERT INTO products VALUES("132","Trophy 5527. B","200402250132","standard","UPCE","4","2","1","1","1","143.37","250","9","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-05-02 15:56:15","392690");
INSERT INTO products VALUES("133","TROPHY 6127. A GOLD","200402250133","standard","UPCE","4","2","1","1","1","66.38","160","16","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:49:32","2026-01-13 16:18:37","392690");
INSERT INTO products VALUES("134","TROPHY 6127. B GOLD","200402250134","standard","UPCE","4","2","1","1","1","84.08","200","35","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:49:32","2026-01-11 16:21:03","392690");
INSERT INTO products VALUES("135","TROPHY 5573. A","200402250135","standard","UPCE","4","2","1","1","1","269.93","500","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-10-03 18:07:46","392690");
INSERT INTO products VALUES("136","TROPHY 5573. B","200402250136","standard","UPCE","4","2","1","1","1","384.98","700","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-10-03 18:28:21","392690");
INSERT INTO products VALUES("137","TROPHY 5573. C","200402250137","standard","UPCE","4","2","1","1","1","495.6","850","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-05-24 17:55:55","392690");
INSERT INTO products VALUES("138","TROPHY 5573. D","200402250138","standard","UPCE","4","2","1","1","1","601.8","1050","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-05-24 17:55:55","392690");
INSERT INTO products VALUES("139","TROPHY-GOLD-2154-A","200402250139","standard","UPCE","4","2","1","1","1","504","900","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-12-18 19:23:47","830621");
INSERT INTO products VALUES("140","TROPHY-GOLD-2154-B","200402250140","standard","UPCE","4","2","1","1","1","709.8","1300","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-12-25 18:53:44","830621");
INSERT INTO products VALUES("141","TROPHY-GOLD-2168-A","200402250141","standard","UPCE","4","2","1","1","1","100.89","200","10","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","392690");
INSERT INTO products VALUES("142","TROPHY-GOLD-2168-B","200402250142","standard","UPCE","4","2","1","1","1","143.37","250","10","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-04-04 19:48:52","392690");
INSERT INTO products VALUES("143","TROPHY-GOLD-SILVER-503-A","200402250143","standard","UPCE","4","2","1","1","1","1087.5","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33","830621");
INSERT INTO products VALUES("144","TROPHY-GOLD-SILVER-503-B","200402260144","standard","UPCE","4","2","1","1","1","1338.75","2700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33","830621");
INSERT INTO products VALUES("145","TROPHY-GOLD-SILVER-503-C","200402270145","standard","UPCE","4","2","1","1","1","1758.75","3550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33","830621");
INSERT INTO products VALUES("146","TROPHY-GOLD-SILVER-503-D","200402280146","standard","UPCE","4","2","1","1","1","2242.5","4500","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33","830621");
INSERT INTO products VALUES("147","TROPHY-ROSE-GOLD-SILVER-504-A","200402290147","standard","UPCE","4","2","1","1","1","1087.5","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22","830621");
INSERT INTO products VALUES("148","TROPHY-ROSE-GOLD-SILVER-504-B","200402300148","standard","UPCE","4","2","1","1","1","1338.75","2700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22","830621");
INSERT INTO products VALUES("149","TROPHY-ROSE-GOLD-SILVER-504-C","200402310149","standard","UPCE","4","2","1","1","1","1758.75","3550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22","830621");
INSERT INTO products VALUES("150","TROPHY-ROSE-GOLD-SILVER-504-D","200402320150","standard","UPCE","4","2","1","1","1","2242.5","4500","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22","830621");
INSERT INTO products VALUES("151","TROPHY-GOLD-510-A","200402330151","standard","UPCE","4","2","1","1","1","1721.25","3450","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:47","830621");
INSERT INTO products VALUES("152","TROPHY-GOLD-510-B","200402340152","standard","UPCE","4","2","1","1","1","2173.5","4350","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:47","830621");
INSERT INTO products VALUES("153","TROPHY-GOLD-510-C","200402350153","standard","UPCE","4","2","1","1","1","2756.25","5550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:47","830621");
INSERT INTO products VALUES("154","TROPHY-GOLD-SILVER-512-A","200402360154","standard","UPCE","4","2","1","1","1","1721.25","3450","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:54","830621");
INSERT INTO products VALUES("155","TROPHY-GOLD-SILVER-512-B","200402370155","standard","UPCE","4","2","1","1","1","2171.25","4350","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:54","830621");
INSERT INTO products VALUES("156","TROPHY-GOLD-SILVER-512-C","200402380156","standard","UPCE","4","2","1","1","1","2756.25","5550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:54","830621");
INSERT INTO products VALUES("157","TROPHY-ROSE/GOLD-SILVER-544-A","200402390157","standard","UPCE","4","2","1","1","1","633.75","1300","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11","830621");
INSERT INTO products VALUES("158","TROPHY-ROSE/GOLD-SILVER-544-B","200402400158","standard","UPCE","4","2","1","1","1","892.5","1800","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11","830621");
INSERT INTO products VALUES("159","TROPHY-ROSE/GOLD-SILVER-544-C","200402410159","standard","UPCE","4","2","1","1","1","1083.75","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11","830621");
INSERT INTO products VALUES("160","TROPHY-ROSE/GOLD-SILVER-544-D","200402420160","standard","UPCE","4","2","1","1","1","1383.75","2800","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11","830621");
INSERT INTO products VALUES("161","TROPHY-GOLD-2154-C","200402430161","standard","UPCE","4","2","1","1","1","746.25","1500","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:35","830621");
INSERT INTO products VALUES("162","TROPHY 5081 A","200402440162","standard","UPCE","4","2","1","1","1","333.75","700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:01","830621");
INSERT INTO products VALUES("163","TROPHY 5081 B","200402450163","standard","UPCE","4","2","1","1","1","423.75","850","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:04:39","830621");
INSERT INTO products VALUES("164","TROPHY 5081 C","200402460164","standard","UPCE","4","2","1","1","1","573.75","1150","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:04:39","830621");
INSERT INTO products VALUES("165","TROPHY-GOLD-SILVER-503-A","200402250165","standard","UPCE","4","2","1","1","1","1218","2200","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-04-04 19:37:33","830621");
INSERT INTO products VALUES("166","TROPHY-GOLD-SILVER-503-B","200402250166","standard","UPCE","4","2","1","1","1","1499.4","2700","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-06-14 13:40:09","830621");
INSERT INTO products VALUES("167","TROPHY-GOLD-SILVER-503-C","200402250167","standard","UPCE","4","2","1","1","1","1969.8","3550","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-07-05 18:36:37","830621");
INSERT INTO products VALUES("168","TROPHY-GOLD-SILVER-503-D","200402250168","standard","UPCE","4","2","1","1","1","2511.6","4500","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-07-05 18:36:37","830621");
INSERT INTO products VALUES("169","TROPHY-ROSE-GOLD-SILVER-504-A","200402250169","standard","UPCE","4","2","1","1","1","1218","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2026-01-11 15:07:26","830621");
INSERT INTO products VALUES("170","TROPHY-ROSE-GOLD-SILVER-504-B","200402250170","standard","UPCE","4","2","1","1","1","1499.4","2700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-12-12 15:11:29","830621");
INSERT INTO products VALUES("171","TROPHY-ROSE-GOLD-SILVER-504-C","200402250171","standard","UPCE","4","2","1","1","1","1969.8","3550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-10-31 19:22:31","83062120");
INSERT INTO products VALUES("172","TROPHY-ROSE-GOLD-SILVER-504-D","200402250172","standard","UPCE","4","2","1","1","1","2511.6","4500","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2026-01-11 15:07:26","83062120");
INSERT INTO products VALUES("173","TROPHY-GOLD-510-A","200402250173","standard","UPCE","4","2","1","1","1","1927.8","3450","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-04-04 19:37:33","830621");
INSERT INTO products VALUES("174","TROPHY-GOLD-510-B","200402250174","standard","UPCE","4","2","1","1","1","2434.32","4350","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-05-26 18:52:59","830621");
INSERT INTO products VALUES("175","TROPHY-GOLD-510-C","200402250175","standard","UPCE","4","2","1","1","1","3087","5550","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-05-26 18:52:59","830621");
INSERT INTO products VALUES("176","TROPHY-GOLD-SILVER-512-A","200402250176","standard","UPCE","4","2","1","1","1","1927.8","3450","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2026-01-13 16:21:35","830621");
INSERT INTO products VALUES("177","TROPHY-GOLD-SILVER-512-B","200402250177","standard","UPCE","4","2","1","1","1","2431.8","4350","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2026-01-13 16:21:35","830621");
INSERT INTO products VALUES("178","TROPHY-GOLD-SILVER-512-C","200402250178","standard","UPCE","4","2","1","1","1","3087","5550","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-04-04 19:37:33","830621");
INSERT INTO products VALUES("179","TROPHY-ROSE/GOLD-SILVER-544-A","200402250179","standard","UPCE","4","2","1","1","1","709.8","1300","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-07-05 18:51:31","830621");
INSERT INTO products VALUES("180","TROPHY-ROSE/GOLD-SILVER-544-B","200402250180","standard","UPCE","4","2","1","1","1","999.6","1800","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-07-05 18:51:31","830621");
INSERT INTO products VALUES("181","TROPHY-ROSE/GOLD-SILVER-544-C","200402250181","standard","UPCE","4","2","1","1","1","1213.8","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-06-07 14:31:55","830621");
INSERT INTO products VALUES("182","TROPHY-ROSE/GOLD-SILVER-544-D","200402250182","standard","UPCE","4","2","1","1","1","1549.8","2800","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-06-07 14:31:55","830621");
INSERT INTO products VALUES("183","TROPHY-GOLD-2154-C","200402250183","standard","UPCE","4","2","1","1","1","835.8","1500","3","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:08:12","2025-06-07 14:40:12","830621");
INSERT INTO products VALUES("184","TROPHY 5081 A","200402250184","standard","UPCE","4","2","1","1","1","373.8","900","3","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:08:12","2025-12-18 12:24:04","830621");
INSERT INTO products VALUES("185","TROPHY 5081 B","200402250185","standard","UPCE","4","2","1","1","1","444.9375","1100","6","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:08:12","2026-01-03 17:18:16","830621");
INSERT INTO products VALUES("186","TROPHY 5081 C","200402250186","standard","UPCE","4","2","1","1","1","602.44","1450","3","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:08:12","2026-01-12 15:20:18","830629");
INSERT INTO products VALUES("187","3005 A TROPHY","200502250187","standard","UPCE","5","2","1","1","1","2520","4500","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-04-14 17:24:20","83062920");
INSERT INTO products VALUES("188","3005 B TROPHY","200502250188","standard","UPCE","5","2","1","1","1","3360","6000","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-04-14 17:24:50","83062920");
INSERT INTO products VALUES("189","3005 C TROPHY","200502250189","standard","UPCE","5","2","1","1","1","4410.56","7900","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-04-14 17:25:00","83062920");
INSERT INTO products VALUES("190","CUP-4&quot;","200502250190","standard","UPCE","5","2","1","1","1","67.2","100","46","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-07-01 13:51:55","83062920");
INSERT INTO products VALUES("191","IC CUP","200502250191","standard","UPCE","5","2","1","1","1","952","1700","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("192","3043 A TROPHY","200502250192","standard","UPCE","5","2","1","1","1","1512","2700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2026-01-06 16:07:29","83062920");
INSERT INTO products VALUES("193","3043 B TROPHY","200502250193","standard","UPCE","5","2","1","1","1","2228.8","4000","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-12-18 12:47:35","83062920");
INSERT INTO products VALUES("194","KHI 3021 G S B","200502250194","standard","UPCE","5","2","1","1","1","2116.8","3800","6","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("195","CUS TROPHY G S","200502250195","standard","UPCE","5","2","1","1","1","3584","6400","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("196","CUP CHITAI A","200502250196","standard","UPCE","5","2","1","1","1","952","1700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-03 14:25:47","83062920");
INSERT INTO products VALUES("197","CUP CHITAI B","200502250197","standard","UPCE","5","2","1","1","1","2184","3900","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-03 14:25:47","83062920");
INSERT INTO products VALUES("198","KHI CUP A","200502250198","standard","UPCE","5","2","1","1","1","2940","5250","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("199","KHI CUP B","200502250199","standard","UPCE","5","2","1","1","1","3780","6750","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("200","KHI CUP C","200502250200","standard","UPCE","5","2","1","1","1","5880","10500","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("201","4002 TROPHY","200502250201","standard","UPCE","5","2","1","1","1","210.56","400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("202","KHI LOTUS LEAF A","200502250202","standard","UPCE","5","2","1","1","1","3360","6000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("203","KHI LOTUS LEAF B","200502250203","standard","UPCE","5","2","1","1","1","3920","7000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("204","1966 A TROPHY","200502250204","standard","UPCE","5","2","1","1","1","644","1150","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-06-21 12:43:15","83062920");
INSERT INTO products VALUES("205","1788 A TROPHY","200502250205","standard","UPCE","5","2","1","1","1","532","950","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2026-01-09 16:01:58","83062920");
INSERT INTO products VALUES("206","1784 A TROPHY","200502250206","standard","UPCE","5","2","1","1","1","322.56","600","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-07-05 18:36:37","83062920");
INSERT INTO products VALUES("207","1784 B TROPHY","200502250207","standard","UPCE","5","2","1","1","1","392","700","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2026-01-09 16:01:58","83062920");
INSERT INTO products VALUES("208","1784 C TROPHY","200502250208","standard","UPCE","5","2","1","1","1","490.56","900","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-06-12 18:36:08","83062920");
INSERT INTO products VALUES("209","1785 A TROPHY","200502250209","standard","UPCE","5","2","1","1","1","322.56","600","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-08-02 18:58:26","83062920");
INSERT INTO products VALUES("210","1785 B TROPHY","200502250210","standard","UPCE","5","2","1","1","1","392","700","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2026-01-09 16:01:58","83062920");
INSERT INTO products VALUES("211","1785 C TROPHY","200502250211","standard","UPCE","5","2","1","1","1","490.56","900","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-06-12 18:36:08","83062920");
INSERT INTO products VALUES("212","22406 C TROPHY","200502250212","standard","UPCE","5","2","1","1","1","935.2","1700","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-10-04 18:39:14","83062920");
INSERT INTO products VALUES("213","22368 TROPHY","200502250213","standard","UPCE","5","2","1","1","1","246.4","450","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2026-01-09 16:01:58","83062920");
INSERT INTO products VALUES("214","3021 C TROPHY","200502250214","standard","UPCE","5","2","1","1","1","4480","8000","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("215","3021 B TROPHY","200502250215","standard","UPCE","5","2","1","1","1","2520","4500","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("216","3021 A TROPHY","200502250216","standard","UPCE","5","2","1","1","1","1960","3500","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("217","22304 TROPHY","200502250217","standard","UPCE","5","2","1","1","1","840","1500","5","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("218","22405 B TROPHY","200502250218","standard","UPCE","5","2","1","1","1","761.6","1400","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("219","22405 C TROPHY","200502250219","standard","UPCE","5","2","1","1","1","1019.2","1850","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("220","22406 A TROPHY","200502250220","standard","UPCE","5","2","1","1","1","543.2","1000","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-12-20 19:43:35","83062920");
INSERT INTO products VALUES("221","22406 B TROPHY","200502250221","standard","UPCE","5","2","1","1","1","711.2","1300","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("222","1865 TROPHY","200502250222","standard","UPCE","5","2","1","1","1","406.56","750","5","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("223","2685 A TROPHY","200502250223","standard","UPCE","5","2","1","1","1","1673.28","3000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("224","2685 B TROPHY","200502250224","standard","UPCE","5","2","1","1","1","2162.72","3900","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("225","2685 C TROPHY","200502250225","standard","UPCE","5","2","1","1","1","2590.56","4650","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("226","2685 D TROPHY","200502250226","standard","UPCE","5","2","1","1","1","3010.56","5400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("227","2680 AA TROPHY","200502250227","standard","UPCE","5","2","1","1","1","448","800","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("228","2680 A TROPHY","200502250228","standard","UPCE","5","2","1","1","1","616","1100","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("229","22405 A TROPHY","200502250229","standard","UPCE","5","2","1","1","1","582.4","1050","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-10-04 18:39:14","83062920");
INSERT INTO products VALUES("230","3048 A TROPHY","200502250230","standard","UPCE","5","2","1","1","1","3136","5600","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("231","3048 B TROPHY","200502250231","standard","UPCE","5","2","1","1","1","4144","7400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-28 17:55:10","83062920");
INSERT INTO products VALUES("232","3043 C TROPHY ","200502250232","standard","UPCE","5","2","1","1","1","2643.2","4750","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-12-18 12:47:35","83062920");
INSERT INTO products VALUES("233","568 A TROPHY","200502250233","standard","UPCE","5","2","1","1","1","2380","4250","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:50:40","83062920");
INSERT INTO products VALUES("234","568 B TROPHY","200502250234","standard","UPCE","5","2","1","1","1","3080","5500","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:50:40","83062920");
INSERT INTO products VALUES("235","568 C TROPHY","200502250235","standard","UPCE","5","2","1","1","1","3920","7000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:50:40","83062920");
INSERT INTO products VALUES("236","3005 AA TROPHY","200502250236","standard","UPCE","5","2","1","1","1","1925.28","3450","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-04-14 17:24:42","83062920");
INSERT INTO products VALUES("237","1872 TROPHY","200502250237","standard","UPCE","5","2","1","1","1","594.72","1100","10","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:50:40","83062920");
INSERT INTO products VALUES("238","3005 E TROPHY","200502250238","standard","UPCE","5","2","1","1","1","7448","13300","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-04-14 17:25:09","83062920");
INSERT INTO products VALUES("239","3005 F TROPHY","200502250239","standard","UPCE","5","2","1","1","1","10276","18350","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-04-14 17:25:16","83062920");
INSERT INTO products VALUES("240","JK CHAMPION TROPHY","200502250240","standard","UPCE","5","2","1","1","1","6720","12000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-04-05 18:50:40","83062920");
INSERT INTO products VALUES("241","CUP-3&quot;","200502250241","standard","UPCE","5","2","1","1","1","44.8","80","39","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-05-02 15:40:52","83062920");
INSERT INTO products VALUES("242","22303 TROPHY","200502250242","standard","UPCE","5","2","1","1","1","616","1100","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-27 17:56:21","2025-10-04 18:39:14","83062920");
INSERT INTO products VALUES("243","22303 TROPHY","200502250243","standard","UPCE","5","2","1","1","1","550","1100","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-27 17:56:21","2025-03-27 17:56:39","83062920");
INSERT INTO products VALUES("244","SS MAGNUM","100103250244","standard","UPCE","1","1","1","1","1","3628.8","5400","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:14:56","2025-04-30 12:29:38","95069920");
INSERT INTO products VALUES("245","SS SUPER POWER","100103250245","standard","UPCE","1","1","1","1","1","6652.8","9900","0","0","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:16:39","2025-06-14 13:28:07","95069920");
INSERT INTO products VALUES("246","SS POWER PLAY","100103250246","standard","UPCE","1","1","1","1","1","5443.2","8100","0","-1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:18:18","2025-05-20 19:42:26","95069920");
INSERT INTO products VALUES("247","SS POWER KW","100103250247","standard","UPCE","1","1","1","1","1","1753.92","2610","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:19:59","2025-04-30 12:29:38","95069920");
INSERT INTO products VALUES("248","SS SKY STUNNER KW","100103250248","standard","UPCE","1","1","1","1","1","1787.52","2660","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:25:19","2025-05-02 15:39:20","95069920");
INSERT INTO products VALUES("249","SS KLASSEN BLADE (SCOOP)","100103250249","standard","UPCE","1","1","1","1","1","1935.36","2880","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:31:10","2025-05-30 10:49:15","95069920");
INSERT INTO products VALUES("250","SS SOFT PRO PLAYERS SCOOP","100103250250","standard","UPCE","1","1","1","1","1","1747.2","3000","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:34:46","2025-06-11 22:53:45","95069920");
INSERT INTO products VALUES("251","SS PLAYERS JUMBO KW","100103250251","standard","UPCE","1","1","1","1","1","1921.92","3300","4","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:36:38","2025-04-30 12:29:38","95069920");
INSERT INTO products VALUES("252","SS SOFT PRO PLAYERS WITH FIBER SCOOP","100103250252","standard","UPCE","1","1","1","1","1","1456","2500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:39:45","2025-11-03 12:16:42","95069920");
INSERT INTO products VALUES("253","BAT SS TILAK VERMA KW(NP)","100103250253","standard","UPCE","1","1","1","1","1","1787.52","2660","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:41:08","2025-04-30 12:29:38","95069920");
INSERT INTO products VALUES("254","BAT SS JADDU KW (NP)","100103250254","standard","UPCE","1","1","1","1","1","1787.52","2660","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:42:26","2025-11-18 14:26:40","95069920");
INSERT INTO products VALUES("255","SS KASHMIR WILLOW KIT FULL","800103250255","standard","UPCE","1","8","1","1","1","1943.2","3110","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 16:57:51","2025-04-30 12:51:04","95069990");
INSERT INTO products VALUES("256","SS PRINCE HELMET","110103250256","standard","UPCE","1","11","1","1","1","994.98","1360","0","0","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 18:07:05","2025-04-30 12:51:04","65061090");
INSERT INTO products VALUES("257","SS CLASSIC DUFFLE BAG","100103250257","standard","UPCE","1","1","1","1","1","695.02","950","0","-2","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 18:11:25","2025-04-30 12:51:04","42021110");
INSERT INTO products VALUES("258","K/W SPG LEATHER PREMIUM","100703250258","standard","UPCE","7","1","1","1","1","2240","4999","9","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-05-02 15:42:01","950699");
INSERT INTO products VALUES("259","K/W SPG LEATHER SPECIAL","100703250259","standard","UPCE","7","1","1","1","1","1680","3999","5","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-04-01 18:51:39","950699");
INSERT INTO products VALUES("260","K/W SPG KATHUA SPECIAL","100703250260","standard","UPCE","7","1","1","1","1","1176","2499","6","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-12-06 17:27:15","950699");
INSERT INTO products VALUES("261","K/W SPG KATHUA BURNED","100703250261","standard","UPCE","7","1","1","1","1","896","1699","5","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-05-02 15:51:24","950699");
INSERT INTO products VALUES("262","K/W SPG KATHUA SPECIAL GRADE 2","100703250262","standard","UPCE","7","1","1","1","1","1176","2499","6","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:49:27","2025-05-27 14:40:59","950699");
INSERT INTO products VALUES("263","MUMBAI","200502250263","standard","UPCE","5","2","1","1","1","952","3500","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 20:43:59","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("264","CROWN","200502250264","standard","UPCE","5","2","1","1","1","2184","8000","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 20:45:47","2025-04-05 18:48:00","83062920");
INSERT INTO products VALUES("265","3047 A TROPHY","200503250265","standard","UPCE","5","2","1","1","1","2844.8","5100","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:06:41","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("266","3047 B TROPHY","200503250266","standard","UPCE","5","2","1","1","1","3152.8","5650","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:06:41","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("267","3047 C TROPHY","200503250267","standard","UPCE","5","2","1","1","1","4004","7150","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("268","3031 A TROPHY","200503250268","standard","UPCE","5","2","1","1","1","5376","9600","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("269","3031 B TROPHY","200503250269","standard","UPCE","5","2","1","1","1","6944","12400","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("270","2292 A TROPHY","200503250270","standard","UPCE","5","2","1","1","1","1870.4","3350","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("271","2292 B TROPHY","200503250271","standard","UPCE","5","2","1","1","1","2452.8","4400","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("272","2292 C TROPHY","200503250272","standard","UPCE","5","2","1","1","1","3270.4","5850","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("273","2291 A TROPHY","200503250273","standard","UPCE","5","2","1","1","1","1814.4","3250","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2026-01-12 18:42:49","83062920");
INSERT INTO products VALUES("274","2291 B TROPHY","200503250274","standard","UPCE","5","2","1","1","1","2374.4","4250","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2026-01-12 18:42:49","83062920");
INSERT INTO products VALUES("275","2291 C TROPHY","200503250275","standard","UPCE","5","2","1","1","1","3158.4","5650","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-04-04 18:48:58","83062920");
INSERT INTO products VALUES("276","537 B TROPHY","200503250276","standard","UPCE","5","2","1","1","1","1330.56","2400","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-05-02 15:57:54","83062920");
INSERT INTO products VALUES("277","537 C TROPHY","200503250277","standard","UPCE","5","2","1","1","1","1589.28","2850","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-05-02 15:57:54","83062920");
INSERT INTO products VALUES("278","503 C TROPHY","200503250278","standard","UPCE","5","2","1","1","1","5460","6300","2","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-08-06 17:36:08","83062920");
INSERT INTO products VALUES("279","503 B TROPHY","200503250279","standard","UPCE","5","2","1","1","1","4648","5500","2","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-08-06 17:35:34","83062920");
INSERT INTO products VALUES("280","503 A TROPHY","200503250280","standard","UPCE","5","2","1","1","1","3241.28","3600","2","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-08-06 17:35:02","83062920");
INSERT INTO products VALUES("281","PACKAGING 5","140902250281","standard","UPCE","9","14","1","1","1","10.5","10.5","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-01 15:38:58","2025-04-03 18:50:40","");
INSERT INTO products VALUES("282","PACKAGING 12","140902250282","standard","UPCE","9","14","1","1","1","11.2","11.2","741","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-01 15:38:58","2025-07-31 17:43:12","");
INSERT INTO products VALUES("283","PACKAGING 18","140902250283","standard","UPCE","9","14","1","1","1","11.8","11.8","2505","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-01 15:38:58","2025-10-04 18:10:44","");
INSERT INTO products VALUES("284","PACKAGING 28","140902250284","standard","UPCE","9","14","1","1","1","12.8","12.8","0","","","","","","4","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-01 15:38:58","2025-04-03 18:50:40","");
INSERT INTO products VALUES("285","CB03B K/W BIGBASH PRO","100303250285","standard","UPCE","3","1","1","1","1","1181.04","3499","7","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-01 18:20:15","2026-01-11 14:40:13","950699");
INSERT INTO products VALUES("286","SG SIERRA 150","100203250286","standard","UPCE","2","1","1","1","1","6406.4","11000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-04-08 18:00:16","95069920");
INSERT INTO products VALUES("287","SG COBRA XTREME","100203250287","standard","UPCE","2","1","1","1","1","9576","15000","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-12-04 19:08:11","95069920");
INSERT INTO products VALUES("288","SG HP SPARK","100203250288","standard","UPCE","2","1","1","1","1","2096.64","3600","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-04-08 18:00:16","95069920");
INSERT INTO products VALUES("289","SG KLR SPARK","100203250289","standard","UPCE","2","1","1","1","1","1980.16","3400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-06-05 13:16:29","95069920");
INSERT INTO products VALUES("290","SG HP FLICKER","100203250290","standard","UPCE","2","1","1","1","1","1572.48","2700","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-04-08 18:00:16","95069920");
INSERT INTO products VALUES("291","SG STROKEWELL XTREME","100203250291","standard","UPCE","2","1","1","1","1","3203.2","5500","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-10-04 18:39:14","95069920");
INSERT INTO products VALUES("292","SG CLUB RED","900203250292","standard","UPCE","2","9","1","1","1","694.4","1000","9","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-11-29 20:26:39","95069920");
INSERT INTO products VALUES("293","SG CLUB WHITE","900203250293","standard","UPCE","2","9","1","1","1","798.56","1150","12","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-04-08 18:00:16","95069920");
INSERT INTO products VALUES("294","SG TENNIS T-1600","100203250294","standard","UPCE","2","1","1","1","1","1747.2","3000","3","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-04-08 18:00:16","95069920");
INSERT INTO products VALUES("295","SG TENNIS T-1000","100203250295","standard","UPCE","2","1","1","1","1","1106.56","1900","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-11-10 12:28:08","95069920");
INSERT INTO products VALUES("296","SG T-FLAME","100203250296","standard","UPCE","2","1","1","1","1","1281.28","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-05-02 15:41:15","95069920");
INSERT INTO products VALUES("297","SG SAVAGE EW COMBO","800203250297","standard","UPCE","2","8","1","1","1","3514.39","5505","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-05 14:54:37","2025-05-02 15:39:20","95069990");
INSERT INTO products VALUES("298","SG KITBAG EW COMBO","120203250298","standard","UPCE","2","12","1","1","1","795.0132","1182","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-05-02 15:39:20","42021110");
INSERT INTO products VALUES("299","SG HELMET EW COMBO","110203250299","standard","UPCE","2","11","1","1","1","917.4264","1364","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 14:54:37","2025-05-02 15:39:20","65061090");
INSERT INTO products VALUES("300","BSC TENNIS BALL YELLOW HEAVY","900803250300","standard","UPCE","8","9","1","1","1","42.175","70","330","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-05 15:21:19","2026-01-12 17:46:48","95066100");
INSERT INTO products VALUES("301","BSC TENNIS BALL YELLOW LIGHT","900803250301","standard","UPCE","8","9","1","1","1","44.98","70","168","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-05 15:22:08","2026-01-11 16:21:03","95066100");
INSERT INTO products VALUES("302","BSC TENNIS BALL YELLOW ULTRA LIGHT","900803250302","standard","UPCE","8","9","1","1","1","42.175","70","543","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-05 15:23:31","2026-01-11 16:40:20","95066100");
INSERT INTO products VALUES("303","MEDAL OLYMPIC GOLD 2&quot;","101202250303","standard","UPCE","12","10","1","1","1","4.5","20","409","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 19:05:07","2026-01-13 16:21:35","8306");
INSERT INTO products VALUES("304","MEDAL OLYMPIC SILVER 2&quot;","101202250304","standard","UPCE","12","10","1","1","1","4.5","20","420","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-05 19:06:09","2026-01-13 16:21:35","8306");
INSERT INTO products VALUES("305","MEDAL OLYMPIC GOLD 2.5&quot;","101202250305","standard","UPCE","12","10","1","1","1","9","40","212","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 19:07:02","2025-12-31 12:52:09","8306");
INSERT INTO products VALUES("306","MEDAL OLYMPIC SILVER 2.5&quot;","101202250306","standard","UPCE","12","10","1","1","1","9","40","251","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 19:07:54","2026-01-07 14:22:06","8306");
INSERT INTO products VALUES("307","MEDAL OLYMPIC BRONZE 2&quot;","101202250307","standard","UPCE","12","10","1","1","1","4.5","20","101","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 19:09:33","2025-12-31 15:16:41","8306");
INSERT INTO products VALUES("308","MEDAL OLYMPIC BRONZE 2.5&quot;","101202250308","standard","UPCE","12","10","1","1","1","9","40","50","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-05 19:13:57","2025-04-11 17:55:53","8306");
INSERT INTO products VALUES("309","SG EW SAVAGE","100203250309","standard","UPCE","2","1","1","1","1","6351.44","9949","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-08 17:58:34","2025-05-10 14:58:00","95069920");
INSERT INTO products VALUES("310","MEDAL THIRD BRONZE 2&amp;quot;","101204250310","standard","UPCE","12","10","1","1","1","4.50","30","88","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-11 18:12:16","2026-01-11 16:36:08","8306");
INSERT INTO products VALUES("311","MEDAL SECOND SILVER 2&quot;","101204250311","standard","UPCE","12","10","1","1","1","4.5","30","45","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-11 18:14:36","2026-01-11 16:36:08","8306");
INSERT INTO products VALUES("312","MEDAL FIRST GOLD 2&quot;","101204250312","standard","UPCE","12","10","1","1","1","4.5","30","94","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-11 18:16:53","2026-01-11 16:36:08","8306");
INSERT INTO products VALUES("313","MEDAL GOLD HEAVY 2&quot;","101204250313","standard","UPCE","12","10","1","1","1","9","40","200","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-11 18:19:45","2025-04-11 18:37:21","8306");
INSERT INTO products VALUES("314","MEDAL SILVER HEAVY 2&quot;","101204250314","standard","UPCE","12","10","1","1","1","9","40","197","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-11 18:20:25","2025-05-10 14:53:54","8306");
INSERT INTO products VALUES("315","MEDAL BRONZE HEAVY 2&quot;","101204250315","standard","UPCE","12","10","1","1","1","9","40","100","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-11 18:21:12","2025-04-11 18:37:21","8306");
INSERT INTO products VALUES("316","GOLD TROPHY PCG 411. D","200404250316","standard","UPCE","4","2","1","1","1","907.13","2000","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:09:31","2025-07-19 19:24:48","392690");
INSERT INTO products VALUES("317","GOLD TROPHY PCG 411. E","200404250317","standard","UPCE","4","2","1","1","1","1146.08","2500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:11:19","2025-07-19 19:24:48","392690");
INSERT INTO products VALUES("318","GOLD TROPHY PCG 413. D","200404250318","standard","UPCE","4","2","1","1","1","924.83","2000","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:13:35","2025-06-12 16:10:06","392690");
INSERT INTO products VALUES("319","GOLD TROPHY PCG 413. E","200404250319","standard","UPCE","4","2","1","1","1","1146.08","2500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:14:36","2025-06-12 16:10:06","392690");
INSERT INTO products VALUES("320","GOLD TROPHY PCG 419. B","200404250320","standard","UPCE","4","2","1","1","1","747.83","1850","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:18:51","2025-06-23 16:00:59","392690");
INSERT INTO products VALUES("321","GOLD TROPHY PCG 419. C","200404250321","standard","UPCE","4","2","1","1","1","1044.3","2400","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:27:09","2025-06-23 16:00:59","392690");
INSERT INTO products VALUES("322","GOLD TROPHY PCG 419. D","200404250322","standard","UPCE","4","2","1","1","1","1411.58","3100","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:28:32","2025-06-04 20:14:16","392690");
INSERT INTO products VALUES("323","GOLD TROPHY PCG 419. E","200404250323","standard","UPCE","4","2","1","1","1","1677.08","3600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:30:06","2025-06-04 20:14:16","392690");
INSERT INTO products VALUES("324","GOLD TROPHY PCG 422. B","200404250324","standard","UPCE","4","2","1","1","1","747.83","1850","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:34:01","2025-04-17 19:29:52","392690");
INSERT INTO products VALUES("325","GOLD TROPHY PCG 422. C","200404250325","standard","UPCE","4","2","1","1","1","1044.3","2400","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:34:57","2025-04-17 19:29:52","392690");
INSERT INTO products VALUES("326","GOLD TROPHY PCG 422. D","200404250326","standard","UPCE","4","2","1","1","1","1411.58","3100","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:36:46","2025-05-19 12:04:03","392690");
INSERT INTO products VALUES("327","GOLD TROPHY PCG 422. E","200404250327","standard","UPCE","4","2","1","1","1","1677.08","3600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-14 16:37:36","2025-05-19 12:04:03","392690");
INSERT INTO products VALUES("328","TROPHY-GOLD-539-A","200404250328","standard","UPCE","4","2","1","1","1","1335.6","2700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 16:42:54","2025-06-28 17:09:26","830621");
INSERT INTO products VALUES("329","TROPHY-GOLD-539-B","200404250329","standard","UPCE","4","2","1","1","1","1675.8","3400","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 16:44:51","2025-06-28 17:09:26","830621");
INSERT INTO products VALUES("330","TROPHY-GOLD/SILVER-545-C","200404250330","standard","UPCE","4","2","1","1","1","1243.2","2500","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 16:52:03","2025-08-02 18:58:26","830621");
INSERT INTO products VALUES("331","TROPHY-GOLD/SILVER-545-B","200404250331","standard","UPCE","4","2","1","1","1","991.2","2000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 16:52:33","2025-07-05 18:48:05","830621");
INSERT INTO products VALUES("332","TROPHY-GOLD/SILVER-545-A","200404250332","standard","UPCE","4","2","1","1","1","823.2","1650","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 16:52:53","2025-08-02 18:58:26","830621");
INSERT INTO products VALUES("333","RED CRICKET TROPHY","200504250333","standard","UPCE","5","2","1","1","1","2164.94","3000","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 17:30:27","2025-04-19 16:12:52","83062920");
INSERT INTO products VALUES("334","HEXA GRIP","301003250334","standard","UPCE","10","3","1","1","1","46.67","100","462","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 19:40:35","2025-12-25 19:49:40","95069990");
INSERT INTO products VALUES("335","GRIP 123","301003250335","standard","UPCE","10","3","1","1","1","6.53","30","72","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 19:42:31","2025-04-14 19:47:59","95069990");
INSERT INTO products VALUES("336","GRIP 456","301003250336","standard","UPCE","10","3","1","1","1","8.4","40","72","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 19:43:37","2025-04-14 19:47:59","95069990");
INSERT INTO products VALUES("337","GRIP OTHER","301003250337","standard","UPCE","10","3","1","1","1","46.67","100","76","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-14 19:45:48","2026-01-13 16:13:17","95069990");
INSERT INTO products VALUES("338","WOODEN MOMENTO 488 11 INCH","201204250338","standard","UPCE","12","2","1","1","1","73.5","300","125","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-15 18:33:44","2026-01-11 15:35:21","8306");
INSERT INTO products VALUES("339","TROPHY 1195 A","201204250339","standard","UPCE","12","2","1","1","1","15","30","10","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-15 18:43:08","2026-01-11 13:47:37","8306");
INSERT INTO products VALUES("340","TROPHY 1195 B","201204250340","standard","UPCE","12","2","1","1","1","18","40","27","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-15 18:44:25","2026-01-11 13:47:37","8306");
INSERT INTO products VALUES("341","TROPHY 1195 C","201204250341","standard","UPCE","12","2","1","1","1","21","50","28","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-15 18:46:01","2026-01-03 19:10:30","8306");
INSERT INTO products VALUES("342","TROPHY 1195 D","201204250342","standard","UPCE","12","2","1","1","1","26","60","29","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-15 18:47:20","2025-12-10 11:56:17","8306");
INSERT INTO products VALUES("343","TROPHY 1902 A","201204250343","standard","UPCE","12","2","1","1","1","150","300","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-15 19:05:06","2025-11-03 12:15:59","8306");
INSERT INTO products VALUES("344","TROPHY 1902 B","201204250344","standard","UPCE","12","2","1","1","1","165","350","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-15 19:13:38","2025-06-14 19:23:34","8306");
INSERT INTO products VALUES("345","TROPHY 1902 C","201204250345","standard","UPCE","12","2","1","1","1","180","400","1","1","","","","","1","2","202504250233492.jpg","","","","0","","0","","","","","","1","2025-04-15 19:15:37","2025-06-14 19:23:34","8306");
INSERT INTO products VALUES("346","TROPHY 1780 A","201204250346","standard","UPCE","12","2","1","1","1","100","200","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:14:06","2026-01-07 14:22:06","8306");
INSERT INTO products VALUES("347","TROPHY 1780 B","201204250347","standard","UPCE","12","2","1","1","1","115","240","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:15:14","2026-01-12 18:42:49","8306");
INSERT INTO products VALUES("348","TROPHY 1780 C","201204250348","standard","UPCE","12","2","1","1","1","130","280","7","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:16:42","2026-01-12 18:42:49","8306");
INSERT INTO products VALUES("349","TROPHY 1782 A","201204250349","standard","UPCE","12","2","1","1","1","100","200","9","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-17 18:18:28","2025-12-27 17:17:04","8306");
INSERT INTO products VALUES("350","TROPHY 1782 B","201204250350","standard","UPCE","12","2","1","1","1","110","220","10","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:19:38","2025-04-17 19:25:50","8306");
INSERT INTO products VALUES("351","TROPHY 1782 C","201204250351","standard","UPCE","12","2","1","1","1","120","250","10","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:20:33","2025-04-17 19:25:50","8306");
INSERT INTO products VALUES("352","TROPHY 306 A","201204250352","standard","UPCE","12","2","1","1","1","80","160","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:23:47","2026-01-12 18:42:49","8306");
INSERT INTO products VALUES("353","TROPHY 306 B","201204250353","standard","UPCE","12","2","1","1","1","90","180","10","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:24:29","2025-04-17 19:25:50","8306");
INSERT INTO products VALUES("354","TROPHY 306 C","201204250354","standard","UPCE","12","2","1","1","1","100","200","10","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-17 18:25:08","2025-04-17 19:25:50","8306");
INSERT INTO products VALUES("355","TROPHY 1207 S","201304250355","standard","UPCE","13","2","1","1","1","19.47","40","114","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-19 18:02:57","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("356","TROPHY 1207 XS","201304250356","standard","UPCE","13","2","1","1","1","11.8","30","136","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-19 18:04:07","2026-01-11 13:40:44","39269029");
INSERT INTO products VALUES("357","TROPHY 1206 S","201304250357","standard","UPCE","13","2","1","1","1","25.96","55","118","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-19 18:05:52","2026-01-13 16:09:38","392690");
INSERT INTO products VALUES("358","TROPHY 1206 M","201304250358","standard","UPCE","13","2","1","1","1","32.45","65","82","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-19 18:07:04","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("359","TROPHY 1301 XS","201304250359","standard","UPCE","13","2","1","1","1","19.47","40","139","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-19 18:08:19","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("360","TROPHY 1301 M","201304250360","standard","UPCE","13","2","1","1","1","32.45","65","97","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-19 18:10:37","2025-07-12 13:01:58","392690");
INSERT INTO products VALUES("361","TROPHY VOLLEYBALL","201304250361","standard","UPCE","13","2","1","1","1","51.44","150","4","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-19 18:11:51","2026-01-11 15:12:54","392690");
INSERT INTO products VALUES("362","TROPHY CRACK CUP  A","200604250362","standard","UPCE","6","2","1","1","1","1875","3750","1","1","1","2000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 12:00:17","2025-11-05 15:49:46","83062920");
INSERT INTO products VALUES("363","TROPHY CRACK CUP  B","200604250363","standard","UPCE","6","2","1","1","1","2500","5000","1","1","1","3000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 12:02:05","2025-11-05 15:50:04","83062920");
INSERT INTO products VALUES("364","TROPHY CRACK CUP  C","200604250364","standard","UPCE","6","2","1","1","1","3125","6250","1","1","1","3300","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 12:04:06","2025-11-05 15:50:30","83062920");
INSERT INTO products VALUES("365","TROPHY CRACK CUP  D","200604250365","standard","UPCE","6","2","1","1","1","3750","7500","1","1","1","4000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 12:05:41","2025-11-05 15:51:02","83062920");
INSERT INTO products VALUES("366","TROPHY V CUP A","200604250366","standard","UPCE","6","2","1","1","1","3093.75","6200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 12:10:02","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("367","TROPHY V CUP B","200604250367","standard","UPCE","6","2","1","1","1","3843.75","7800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 12:11:34","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("368","TROPHY AN-784 A","200604250368","standard","UPCE","6","2","1","1","1","2737.50","5500","0","1","1","3000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 12:14:14","2025-12-18 12:59:37","83062920");
INSERT INTO products VALUES("369","TROPHY AN-784 B","200604250369","standard","UPCE","6","2","1","1","1","3050","6200","0","1","1","3500","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 12:16:17","2025-12-18 12:59:37","83062920");
INSERT INTO products VALUES("370","TROPHY E2 CUP A","200604250370","standard","UPCE","6","2","1","1","1","1468.75","3000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 12:22:33","2025-05-28 18:16:00","83062920");
INSERT INTO products VALUES("371","TROPHY E2 CUP B","200604250371","standard","UPCE","6","2","1","1","1","1968.75","4000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 12:24:51","2025-05-28 18:16:00","83062920");
INSERT INTO products VALUES("372","TROPHY E1 CUP A","200604250372","standard","UPCE","6","2","1","1","1","1937.50","4000","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 12:52:23","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("373","TROPHY E1 CUP B","200604250373","standard","UPCE","6","2","1","1","1","2312.5","4600","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 12:53:43","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("374","TROPHY LIGER CUP A","200604250374","standard","UPCE","6","2","1","1","1","1343.75","2700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 13:59:34","2025-11-29 20:23:39","83062920");
INSERT INTO products VALUES("375","TROPHY LIGER CUP B","200604250375","standard","UPCE","6","2","1","1","1","1468.75","3000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:00:49","2025-11-29 20:23:39","83062920");
INSERT INTO products VALUES("376","TROPHY LIGER CUP C","200604250376","standard","UPCE","6","2","1","1","1","1656.25","3400","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:02:11","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("377","TROPHY LIGER CUP D","200604250377","standard","UPCE","6","2","1","1","1","2187.5","4400","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:10:38","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("378","TROPHY LIGER CUP E","200604250378","standard","UPCE","6","2","1","1","1","2687.50","5500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:11:44","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("379","TROPHY LIGER CUP F","200604250379","standard","UPCE","6","2","1","1","1","3187.50","6500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:13:11","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("380","TROPHY LIGER CUP G","200604250380","standard","UPCE","6","2","1","1","1","3750","7600","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:15:26","2025-04-24 14:58:58","83062920");
INSERT INTO products VALUES("381","TROPHY AN-750 A","200604250381","standard","UPCE","6","2","1","1","1","3125","6400","1","1","1","3200","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 14:18:33","2025-12-03 16:46:44","83062920");
INSERT INTO products VALUES("382","TROPHY AN-750 B","200604250382","standard","UPCE","6","2","1","1","1","3750","7600","0","1","1","3800","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 14:19:47","2026-01-11 16:00:47","83062920");
INSERT INTO products VALUES("383","TROPHY AN-750 C","200604250383","standard","UPCE","6","2","1","1","1","4687.50","9000","1","1","1","5000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-24 14:22:43","2026-01-11 16:00:47","83062920");
INSERT INTO products VALUES("384","TROPHY AH-308 A","200604250384","standard","UPCE","6","2","1","1","1","206.25","400","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:25:46","2025-06-07 13:50:23","83062920");
INSERT INTO products VALUES("385","TROPHY AH-308 B","200604250385","standard","UPCE","6","2","1","1","1","237.5","480","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:27:36","2025-12-02 14:24:02","83062920");
INSERT INTO products VALUES("386","TROPHY AH-308 C","200604250386","standard","UPCE","6","2","1","1","1","268.75","550","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-04-24 14:28:47","2026-01-12 18:42:49","83062920");
INSERT INTO products VALUES("387","SS JOSH","100103250387","standard","UPCE","1","1","1","1","1","1876","3050","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-04-30 12:26:47","2025-04-30 12:35:07","95069920");
INSERT INTO products VALUES("388","TROPHY AN-752 A","200605250388","standard","UPCE","6","2","1","1","1","1919.12","3900","0","1","1","2000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-01 17:31:22","2026-01-12 18:13:23","83062920");
INSERT INTO products VALUES("389","TROPHY AN-752 B","200605250389","standard","UPCE","6","2","1","1","1","2176.72","4400","0","1","1","2200","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-01 17:34:09","2026-01-12 18:13:23","83062920");
INSERT INTO products VALUES("390","TROPHY AN-752 C","200605250390","standard","UPCE","6","2","1","1","1","3220","6400","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-01 17:36:26","2025-06-04 19:07:55","83062920");
INSERT INTO products VALUES("391","TROPHY AN-752 D","200605250391","standard","UPCE","6","2","1","1","1","3864","7600","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-01 17:43:41","2025-06-04 19:07:55","83062920");
INSERT INTO products VALUES("392","TROPHY EIFFEL TOWER A","200605250392","standard","UPCE","6","2","1","1","1","5602.8","11250","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-01 17:55:52","2026-01-11 16:08:20","83062920");
INSERT INTO products VALUES("393","TROPHY EIFFEL TOWER B","200605250393","standard","UPCE","6","2","1","1","1","6568.8","13150","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-01 17:57:11","2026-01-11 16:08:20","83062920");
INSERT INTO products VALUES("394","TROPHY AN-785 A","200605250394","standard","UPCE","6","2","1","1","1","1932","3900","1","1","1","2000","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-01 18:34:57","2025-11-05 15:47:01","83062920");
INSERT INTO products VALUES("395","TROPHY AN-785 B","200605250395","standard","UPCE","6","2","1","1","1","2254","4500","1","1","1","2300","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-01 18:37:27","2025-11-05 15:48:19","83062920");
INSERT INTO products VALUES("396","TROPHY AN-785 C","200605250396","standard","UPCE","6","2","1","1","1","2576","5100","1","1","1","2600","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-01 18:38:42","2025-11-05 15:48:49","83062920");
INSERT INTO products VALUES("397","TROPHY AN-785 D","200605250397","standard","UPCE","6","2","1","1","1","3464.72","7000","1","1","1","3600","2025-11-05","2025-12-31","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-01 18:40:28","2025-11-05 15:49:20","83062920");
INSERT INTO products VALUES("398","TROPHY PC 335 M","201305250398","standard","UPCE","13","2","1","1","1","855.5","2050","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:14:43","2025-12-01 19:02:58","392690");
INSERT INTO products VALUES("399","TROPHY PC 335 L","201305250399","standard","UPCE","13","2","1","1","1","1014.8","2450","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:16:48","2025-12-01 19:02:58","392690");
INSERT INTO products VALUES("400","TROPHY FC 14 M","201305250400","standard","UPCE","13","2","1","1","1","967.6","2500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:19:17","2025-12-03 16:56:43","392690");
INSERT INTO products VALUES("401","TROPHY FC 14 L","201305250401","standard","UPCE","13","2","1","1","1","1109.2","2700","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-15 14:20:31","2025-12-03 16:56:43","392690");
INSERT INTO products VALUES("402","TROPHY FC 17 S","201305250402","standard","UPCE","13","2","1","1","1","908.6","2300","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:23:29","2025-05-24 17:53:18","392690");
INSERT INTO products VALUES("403","TROPHY FC 17 M","201305250403","standard","UPCE","13","2","1","1","1","1144.6","2900","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:29:10","2025-05-24 17:53:18","392690");
INSERT INTO products VALUES("404","TROPHY BOWLER M","201305250404","standard","UPCE","13","2","1","1","1","88.5","180","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-15 14:39:06","2025-07-19 18:09:59","392690");
INSERT INTO products VALUES("405","TROPHY IC 16","201305250405","standard","UPCE","13","2","1","1","1","129.8","300","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-15 14:40:57","2025-10-03 18:21:47","392690");
INSERT INTO products VALUES("406","TROPHY BATSMAN M","201305250406","standard","UPCE","13","2","1","1","1","47.2","150","10","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-15 14:51:34","2025-05-15 15:04:51","392690");
INSERT INTO products VALUES("407","TROPHY BATSMAN S","201305250407","standard","UPCE","13","2","1","1","1","25.96","100","6","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:54:15","2025-07-05 18:54:19","392690");
INSERT INTO products VALUES("408","TROPHY BASE 7 CM","201305250408","standard","UPCE","13","2","1","1","1","59","150","10","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-15 14:58:19","2025-05-15 15:04:51","392690");
INSERT INTO products VALUES("409","SG ECO KIT 4 W/O HELMET W/O BAT","800205250409","standard","UPCE","2","8","1","1","1","2946","4160","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-17 18:48:03","2026-01-11 16:36:23","95069980");
INSERT INTO products VALUES("410","SG ECO KIT 5 W/O HELMET W/O BAT","800205250410","standard","UPCE","2","8","1","1","1","2846.3","4260","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-17 18:49:39","2026-01-11 16:36:23","95064000");
INSERT INTO products VALUES("411","SG CHEST GUARD SUPALITE YOUTH","800205250411","standard","UPCE","2","8","1","1","1","433.30","619","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 18:56:06","2026-01-11 16:36:23","95069990");
INSERT INTO products VALUES("412","SG CHEST GUARD SUPALITE BOYS","800205250412","standard","UPCE","2","8","1","1","1","433.30","619","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 18:57:02","2026-01-11 16:36:23","95069990");
INSERT INTO products VALUES("413","SG ABDOMEN GUARD TOURNAMENT BOYS","800205250413","standard","UPCE","2","7","1","1","1","125.30","179","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-17 18:59:06","2026-01-11 16:36:23","95069980");
INSERT INTO products VALUES("414","SG ABDOMEN GUARD TOURNAMENT YOUTH","700205250414","standard","UPCE","2","7","1","1","1","125.30","179","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 19:05:34","2026-01-11 16:36:23","95069980");
INSERT INTO products VALUES("415","SG BATTING GLOVES YOUTH RH","400205250415","standard","UPCE","2","4","1","1","1","839.30","1199","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 19:10:02","2026-01-11 16:36:23","95069110");
INSERT INTO products VALUES("416","SG BATTING GLOVES YOUTH LH","400205250416","standard","UPCE","2","4","1","1","1","909.30","1299","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 19:12:49","2026-01-11 16:36:23","95069110");
INSERT INTO products VALUES("417","YONKER HELMET S","801405250417","standard","UPCE","14","8","1","1","1","629.30","899","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 19:29:19","2026-01-11 16:36:23","65061090");
INSERT INTO products VALUES("418","YONKER HELMET XS","801405250418","standard","UPCE","14","8","1","1","1","629.30","899","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-17 19:30:07","2026-01-11 16:36:23","65061090");
INSERT INTO products VALUES("419","TROPHY IC 18 S","201305250419","standard","UPCE","13","2","1","1","1","1050","2500","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 17:43:27","2026-01-11 16:30:52","830621");
INSERT INTO products VALUES("420","TROPHY IC 18 M","201305250420","standard","UPCE","13","2","1","1","1","1128.75","2700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 17:46:15","2026-01-11 16:30:52","830621");
INSERT INTO products VALUES("421","TROPHY PC 223 M","201305250421","standard","UPCE","13","2","1","1","1","371.7","800","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 17:48:09","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("422","TROPHY PC 223 L","201305250422","standard","UPCE","13","2","1","1","1","448.4","1100","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 17:50:52","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("423","TROPHY PC 223 XL","201305250423","standard","UPCE","13","2","1","1","1","684.4","1700","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 17:55:46","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("424","TROPHY PC 334 S","201305250424","standard","UPCE","13","2","1","1","1","436.6","900","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 17:57:22","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("425","TROPHY PC 334 M","201305250425","standard","UPCE","13","2","1","1","1","590","1450","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 17:58:13","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("426","TROPHY PC 334 L","201305250426","standard","UPCE","13","2","1","1","1","708","1700","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 18:06:12","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("427","TROPHY PC 63 M","201305250427","standard","UPCE","13","2","1","1","1","224.2","500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 18:08:33","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("428","TROPHY PC 63 L","201305250428","standard","UPCE","13","2","1","1","1","283.2","650","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 18:09:33","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("429","TROPHY PC 236 M","201305250429","standard","UPCE","13","2","1","1","1","365.8","800","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 18:11:52","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("430","TROPHY PC 236 L","201305250430","standard","UPCE","13","2","1","1","1","436.6","1200","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 18:15:31","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("431","TROPHY PC 241 M","201305250431","standard","UPCE","13","2","1","1","1","365.8","900","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 18:18:38","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("432","TROPHY PC 241 L","201305250432","standard","UPCE","13","2","1","1","1","436.6","1400","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 18:20:05","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("433","TROPHY FC 13 M","201305250433","standard","UPCE","13","2","1","1","1","910.96","2200","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 18:44:16","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("434","TROPHY FC 13 L","201305250434","standard","UPCE","13","2","1","1","1","1138.7","2400","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 18:47:54","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("435","TROPHY IC 07 M","201305250435","standard","UPCE","13","2","1","1","1","728","1600","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 18:53:58","2025-10-10 16:56:10","830621");
INSERT INTO products VALUES("436","TROPHY IC 07 L","201305250436","standard","UPCE","13","2","1","1","1","784","2000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-05-31 18:54:50","2025-10-10 16:56:10","830621");
INSERT INTO products VALUES("437","TROPHY FC 24 S","201305250437","standard","UPCE","13","2","1","1","1","590","1400","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 20:08:48","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("438","TROPHY FC 24 M","201305250438","standard","UPCE","13","2","1","1","1","767","1800","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 20:12:00","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("439","TROPHY BASE","201305250439","standard","UPCE","13","2","1","1","1","21.24","50","50","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-05-31 20:27:15","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("440","TROPHY PLASTIC NUT","201305250440","standard","UPCE","13","2","1","1","1","2.36","10","50","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-06-06 13:23:10","2025-10-10 16:56:10","392690");
INSERT INTO products VALUES("441","ABDOMINAL GUARDS YOUTH","700306250441","standard","UPCE","3","7","1","1","1","53.2","150","10","1","","","2025-06-30","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-06-30 15:57:58","2025-12-18 12:59:37","950699");
INSERT INTO products VALUES("442","SG RSD SPARK KW 4","100205250442","standard","UPCE","2","1","1","1","1","1820","2649","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-06-30 18:57:09","2026-01-11 16:36:23","950699");
INSERT INTO products VALUES("443","SG ECO KIT 5 WO HELMET W/O BAT","800205250443","standard","UPCE","2","8","1","1","1","2946","4160","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-06-30 19:05:45","2025-06-30 19:16:50","95064000");
INSERT INTO products VALUES("444","K/W SUPER R4","100306250444","standard","UPCE","3","1","1","1","1","1383.2","3000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-07-31 17:34:22","2025-10-31 19:06:15","950699");
INSERT INTO products VALUES("445","K/W CLASSIC","100306250445","standard","UPCE","3","1","1","1","1","798","1800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-07-31 17:36:12","2025-07-31 17:42:29","950699");
INSERT INTO products VALUES("446","K/W DYNAMIC","100306250446","standard","UPCE","3","1","1","1","1","1278.8","3600","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-07-31 17:37:28","2025-07-31 17:42:29","950699");
INSERT INTO products VALUES("447","K/W NX-500","100306250447","standard","UPCE","3","1","1","1","1","691.6","1950","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-07-31 17:40:30","2025-07-31 17:42:29","950699");
INSERT INTO products VALUES("448","J 1008 M","201508250448","standard","UPCE","15","2","1","1","1","796.5","1900","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-08-11 18:30:56","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("449","J 1008 S","201508250449","standard","UPCE","15","2","1","1","1","678.5","1600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-08-11 18:32:44","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("450","J 1009 M","201508250450","standard","UPCE","15","2","1","1","1","826","2000","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:43:20","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("451","J 1009 S","201508250451","standard","UPCE","15","2","1","1","1","737.5","1700","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:44:14","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("452","J 1015 L","201508250452","standard","UPCE","15","2","1","1","1","649","1600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:48:07","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("453","J 1015 M","201508250453","standard","UPCE","15","2","1","1","1","542.8","1400","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:50:07","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("454","J 1015 S","201508250454","standard","UPCE","15","2","1","1","1","472","1200","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:51:42","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("455","J 1015 XS","201508250455","standard","UPCE","15","2","1","1","1","413","1000","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:55:28","2025-08-11 18:55:28","39269099");
INSERT INTO products VALUES("456","J 8001 XXL","201508250456","standard","UPCE","15","2","1","1","1","1416","3400","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 18:58:00","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("457","J 1011 L","201508250457","standard","UPCE","15","2","1","1","1","849.6","2050","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-08-11 18:59:56","2025-12-08 15:21:55","39269099");
INSERT INTO products VALUES("458","J 1011 M","201508250458","standard","UPCE","15","2","1","1","1","708","1700","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-08-11 19:02:16","2025-12-08 15:22:32","39269099");
INSERT INTO products VALUES("459","J 1011 S","201508250459","standard","UPCE","15","2","1","1","1","590","1500","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-08-11 19:04:41","2025-11-06 17:58:04","39269099");
INSERT INTO products VALUES("460","J 1011 XS","201508250460","standard","UPCE","15","2","1","1","1","330.4","900","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:05:55","2025-11-06 17:58:04","39269099");
INSERT INTO products VALUES("461","ABS 76 L","201508250461","standard","UPCE","15","2","1","1","1","236","700","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:08:24","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("462","ABS 76 M","101508250462","standard","UPCE","15","1","1","1","1","230.1","600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:11:46","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("463","ABS 81 L","201508250463","standard","UPCE","15","2","1","1","1","247.8","600","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:14:51","2025-12-01 17:38:10","39269099");
INSERT INTO products VALUES("464","ABS 81 M","200008250464","standard","UPCE","","2","1","1","1","194.7","500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:17:06","2025-12-01 17:38:10","39269099");
INSERT INTO products VALUES("465","ABS 104","201508250465","standard","UPCE","15","2","1","1","1","94.4","230","18","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:18:49","2025-12-23 18:54:30","39269099");
INSERT INTO products VALUES("466","ABS 139 L","201508250466","standard","UPCE","15","2","1","1","1","501.5","1350","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:21:28","2025-12-06 21:36:58","39269099");
INSERT INTO products VALUES("467","ABS 139 M","201508250467","standard","UPCE","15","2","1","1","1","483.8","1200","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:23:50","2025-12-06 21:36:58","39269099");
INSERT INTO products VALUES("468","MC 16 L","201508250468","standard","UPCE","15","2","1","1","1","1091.5","2650","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:26:09","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("469","MC 16 M","201508250469","standard","UPCE","15","2","1","1","1","926.3","2250","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:29:16","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("470","MC 17 L","201508250470","standard","UPCE","15","2","1","1","1","1121","2700","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:31:02","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("471","MC 17 M","201508250471","standard","UPCE","15","2","1","1","1","1003","2450","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-08-11 19:32:39","2025-11-06 17:53:22","39269099");
INSERT INTO products VALUES("472","WOODEN SHANTI A","201609250472","standard","UPCE","16","2","1","1","1","70.80","150","7","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-03 17:33:45","2025-12-18 14:04:25","3926");
INSERT INTO products VALUES("473","WOODEN SHANTI B","201609250473","standard","UPCE","16","2","1","1","1","94.40","200","10","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-03 17:37:06","2025-12-18 14:04:25","3926");
INSERT INTO products VALUES("474","WOODEN SHANTI C","201609250474","standard","UPCE","16","2","1","1","1","118","250","5","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-03 17:38:05","2025-10-18 17:15:20","3926");
INSERT INTO products VALUES("475","WOODEN SHANTI D","201609250475","standard","UPCE","16","2","1","1","1","141.6","300","5","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-03 17:41:01","2025-12-18 19:23:47","3926");
INSERT INTO products VALUES("476","3145 CRICKET 1","201710250476","standard","UPCE","17","2","1","1","1","1110","2700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:23:42","2026-01-11 15:43:16","83062920");
INSERT INTO products VALUES("477","3145 CRICKET 2","201710250477","standard","UPCE","17","2","1","1","1","1340","3200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:28:04","2026-01-11 15:43:16","83062920");
INSERT INTO products VALUES("478","3145 1","201710250478","standard","UPCE","17","2","1","1","1","1110","2700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:29:54","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("479","3145 2","201710450479","standard","UPCE","17","2","1","1","1","1340","3200","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:30:54","2025-12-22 18:21:51","83062920");
INSERT INTO products VALUES("480","2138 0","201710250480","standard","UPCE","17","2","1","1","1","1710","4100","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:37:43","2025-10-31 18:42:02","83062920");
INSERT INTO products VALUES("481","2138 00","201710250481","standard","UPCE","17","2","1","1","1","1470","3500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:39:17","2025-10-31 18:42:02","83062920");
INSERT INTO products VALUES("482","2189 1","201710250482","standard","UPCE","17","2","1","1","1","790","1900","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:41:09","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("483","2189 2","201710250483","standard","UPCE","17","2","1","1","1","920","2200","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-18 11:42:13","2026-01-01 19:50:28","83062920");
INSERT INTO products VALUES("484","2192 1","201710250484","standard","UPCE","17","2","1","1","1","1240","3000","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:30:50","2025-10-31 18:42:02","83062920");
INSERT INTO products VALUES("485","2192 2","201710250485","standard","UPCE","17","2","1","1","1","1440","3500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:31:32","2025-10-31 18:42:02","83062920");
INSERT INTO products VALUES("486","3155 2","201710250486","standard","UPCE","17","2","1","1","1","1055","2550","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:32:36","2026-01-11 15:50:11","83062920");
INSERT INTO products VALUES("487","3155 3","201710250487","standard","UPCE","17","2","1","1","1","1250","3000","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:33:31","2026-01-11 15:50:11","83062920");
INSERT INTO products VALUES("488","2190 1","201710250488","standard","UPCE","17","2","1","1","1","1610","3900","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:34:55","2026-01-11 15:46:26","83062920");
INSERT INTO products VALUES("489","2190 2","201710250489","standard","UPCE","17","2","1","1","1","1970","4700","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:36:19","2026-01-11 15:46:26","83062920");
INSERT INTO products VALUES("490","3149 BAT+BOWL","201710250490","standard","UPCE","17","2","1","1","1","225","550","6","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-20 15:38:58","2026-01-12 18:42:49","83062920");
INSERT INTO products VALUES("491","3149 FIELDER","201710250491","standard","UPCE","17","2","1","1","1","225","550","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:40:06","2026-01-12 18:42:49","83062920");
INSERT INTO products VALUES("492","3115 NEW","201710250492","standard","UPCE","17","2","1","1","1","225","550","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:41:17","2026-01-11 15:43:16","83062920");
INSERT INTO products VALUES("493","3122 BAT+BOWL","201710250493","standard","UPCE","17","2","1","1","1","260","650","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:42:54","2026-01-12 18:13:23","83062920");
INSERT INTO products VALUES("494","3122 MOM","201710250494","standard","UPCE","17","2","1","1","1","260","650","4","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:43:41","2026-01-11 16:08:20","83062920");
INSERT INTO products VALUES("495","3122 FIELDER","201710250495","standard","UPCE","17","2","1","1","1","260","650","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:44:47","2026-01-13 16:21:35","83062920");
INSERT INTO products VALUES("496","3122 CRICKET","201710250496","standard","UPCE","17","2","1","1","1","280","700","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:45:40","2026-01-12 18:13:23","83062920");
INSERT INTO products VALUES("497","3150 WICKET","201710250497","standard","UPCE","17","2","1","1","1","225","550","10","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:46:45","2025-10-31 18:42:01","83062920");
INSERT INTO products VALUES("498","3106 BOWLER GOLD","201710250498","standard","UPCE","17","2","1","1","1","280","800","4","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-20 15:48:09","2026-01-13 16:21:35","83062920");
INSERT INTO products VALUES("499","3106 BATSMEN GOLD","201710250499","standard","UPCE","17","2","1","1","1","280","800","4","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-20 15:48:53","2026-01-13 16:21:35","83062920");
INSERT INTO products VALUES("500","3106 BATSMEN SILVER","201710250500","standard","UPCE","17","2","1","1","1","280","700","4","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:53:25","2026-01-11 15:07:26","83062920");
INSERT INTO products VALUES("501","3106 BOWLER SILVER","201710250501","standard","UPCE","17","2","1","1","1","280","700","4","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:55:07","2026-01-11 15:07:26","83062920");
INSERT INTO products VALUES("502","3106 FIELDER SILVER","201710250502","standard","UPCE","17","2","1","1","1","280","700","5","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:56:02","2025-10-31 18:42:01","83062920");
INSERT INTO products VALUES("503","3106 MOM SILVER","201710250503","standard","UPCE","17","2","1","1","1","280","700","3","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-20 15:56:47","2026-01-11 15:43:16","83062920");
INSERT INTO products VALUES("504","SILVER TROPHY MCS 210 A","200410250504","standard","UPCE","4","2","1","1","1","626.06","1500","0","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 14:25:12","2026-01-11 16:21:03","830629");
INSERT INTO products VALUES("505","SILVER TROPHY MCS 210 B","100410250505","standard","UPCE","4","1","1","1","1","854.96","2050","1","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 14:26:42","2026-01-11 16:21:03","830629");
INSERT INTO products VALUES("506","SILVER TROPHY MCS 210 C","200410250506","standard","UPCE","4","2","1","1","1","1019.81","2450","2","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 14:28:01","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("507","TROPHY 260 A SILVER","200410250507","standard","UPCE","4","2","1","1","1","626.06","1500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:06:50","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("508","TROPHY 260 B SILVER","200410250508","standard","UPCE","4","2","1","1","1","744.19","1800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:08:09","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("509","TROPHY 260 C SILVER","200410250509","standard","UPCE","4","2","1","1","1","862.31","2100","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:09:16","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("510","TROPHY 260 D SILVER","200410250510","standard","UPCE","4","2","1","1","1","1051.31","2550","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:47:53","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("511","TROPHY 261 A GOLD","200410250511","standard","UPCE","4","2","1","1","1","626.06","1500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:49:37","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("512","TROPHY 261 B GOLD","200410250512","standard","UPCE","4","2","1","1","1","744.19","1800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:50:21","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("513","TROPHY 261 C GOLD","200410250513","standard","UPCE","4","2","1","1","1","862.31","2100","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:51:27","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("514","SILVER TROPHY PCS 412 D","200410250514","standard","UPCE","4","2","1","1","1","907.13","2200","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 17:56:35","2025-12-03 12:22:30","392690");
INSERT INTO products VALUES("515","SILVER TROPHY PCS 412 E","200410250515","standard","UPCE","4","2","1","1","1","1146.08","2750","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 17:57:55","2025-12-03 12:22:30","392690");
INSERT INTO products VALUES("516","SILVER TROPHY PCS 414 D","200410250516","standard","UPCE","4","2","1","1","1","924.83","2200","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:00:09","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("517","SILVER TROPHY PCS 414 E","200410250517","standard","UPCE","4","2","1","1","1","1146.08","2750","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:01:09","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("518","TROPHY RED GOLD 515 A","200410250518","standard","UPCE","4","2","1","1","1","921.38","2200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:06:36","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("519","TROPHY RED GOLD 515 B","200410250519","standard","UPCE","4","2","1","1","1","1173.38","2800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:08:11","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("520","TROPHY BLUE SILVER 516 A","200410250520","standard","UPCE","4","2","1","1","1","921.38","2200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:10:01","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("521","TROPHY BLUE SILVER 516 B","200410250521","standard","UPCE","4","2","1","1","1","1173.38","2800","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:10:59","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("522","TROPHY GOLD 546 A","200410250522","standard","UPCE","4","2","1","1","1","917.44","2200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:13:14","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("523","TROPHY GOLD 546 B","200410250523","standard","UPCE","4","2","1","1","1","1137.94","2750","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:14:18","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("524","TROPHY ROSE SILVER 548 A","200410250524","standard","UPCE","4","2","1","1","1","917.44","2200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:15:33","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("525","TROPHY ROSE SILVER 548 B","200410250525","standard","UPCE","4","2","1","1","1","1137.94","2750","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:16:40","2025-10-31 18:41:46","830629");
INSERT INTO products VALUES("526","TROPHY RED GOLD 2158 A","200410250526","standard","UPCE","4","2","1","1","1","336.75","800","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:19:32","2025-11-29 20:23:39","392690");
INSERT INTO products VALUES("527","TROPHY RED GOLD 2158 C","100405250527","standard","UPCE","4","2","1","1","1","769.95","1850","2","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 18:21:22","2025-11-29 20:23:39","392690");
INSERT INTO products VALUES("528","TROPHY RED GOLD 2158 D","200410250528","standard","UPCE","4","2","1","1","1","1146.08","2750","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:23:06","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("529","TROPHY GOLD 4440 B","200410250529","standard","UPCE","4","2","1","1","1","690.3","1650","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 18:24:57","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("530","TROPHY GOLD 4440 C","200410250530","standard","UPCE","4","2","1","1","1","911.55","2200","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:29:35","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("531","TROPHY SILVER 4441 B","200410250531","standard","UPCE","4","2","1","1","1","690.3","1650","6","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:31:37","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("532","TROPHY SILVER 4441 C","200410250532","standard","UPCE","4","2","1","1","1","911.55","2200","3","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:32:22","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("533","TROPHY GOLD 5533 A","200410250533","standard","UPCE","4","2","1","1","1","199.13","500","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:48:47","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("534","TROPHY GOLD 5533 B","200410250534","standard","UPCE","4","2","1","1","1","261.08","650","2","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:50:08","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("535","TROPHY GOLD 5533 C","100410250535","standard","UPCE","4","1","1","1","1","336.3","800","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 18:51:09","2025-10-31 18:41:46","392690");
INSERT INTO products VALUES("536","TROPHY FC 01 S","200410250536","standard","UPCE","13","2","1","1","1","1180","2800","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 18:58:35","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("537","TROPHY FC 01 M","200410250537","standard","UPCE","13","2","1","1","1","1315.7","3150","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 18:59:43","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("538","TROPHY FC 02 S","201310250538","standard","UPCE","13","2","1","1","1","1121","2700","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:01:23","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("539","TROPHY FC 02 M","201310250539","standard","UPCE","13","2","1","1","1","1239","3000","1","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:02:42","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("540","TROPHY FC 18 S","201310250540","standard","UPCE","13","2","1","1","1","1091.5","2600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:06:45","2025-12-03 17:08:23","392690");
INSERT INTO products VALUES("541","TROPHY FC 18 M","201310250541","standard","UPCE","13","2","1","1","1","1215.4","2900","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:07:52","2025-12-03 17:08:23","392690");
INSERT INTO products VALUES("542","TROPHY FC 23 S","201310250542","standard","UPCE","13","2","1","1","1","979.4","2350","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:09:07","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("543","TROPHY 1302 XS","201310250543","standard","UPCE","13","2","1","1","1","17.7","45","36","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:13:51","2026-01-13 16:18:37","39269029");
INSERT INTO products VALUES("544","TROPHY 1204 S","201310250544","standard","UPCE","13","2","1","1","1","17.7","45","36","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-29 19:15:07","2025-12-25 18:29:38","39269029");
INSERT INTO products VALUES("545","PC 17 M","201810250545","standard","UPCE","18","2","1","1","1","295","700","1","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 19:29:17","2025-12-23 15:30:35","3926");
INSERT INTO products VALUES("546","PC 17 L","201810250546","standard","UPCE","18","2","1","1","1","354","850","1","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-29 19:29:51","2025-12-23 15:30:35","3926");
INSERT INTO products VALUES("547","PC 18 M","201810250547","standard","UPCE","18","2","1","1","1","200.6","500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-30 18:28:03","2025-12-04 19:18:59","3926");
INSERT INTO products VALUES("548","PC 18 L","201810250548","standard","UPCE","18","2","1","1","1","218.3","600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-30 18:29:40","2025-12-04 19:18:59","3926");
INSERT INTO products VALUES("549","PC 112 M","201810250549","standard","UPCE","18","2","1","1","1","1180","2500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 18:46:53","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("550","PC 112 L","201810250550","standard","UPCE","18","2","1","1","1","1298","2800","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 18:48:14","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("551","PC 12 L","201810250551","standard","UPCE","18","2","1","1","1","194.7","600","0","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-10-30 18:53:50","2025-12-18 14:04:25","3926");
INSERT INTO products VALUES("552","PC 12 M","201810250552","standard","UPCE","18","2","1","1","1","182.9","500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 18:54:03","2025-12-18 14:04:25","3926");
INSERT INTO products VALUES("553","PC 14 L","201810250553","standard","UPCE","18","2","1","1","1","188.8","550","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 18:56:29","2025-11-27 14:57:43","3926");
INSERT INTO products VALUES("554","PC 14 M","201810250554","standard","UPCE","18","2","1","1","1","171.1","450","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 18:56:33","2025-11-27 14:57:43","3926");
INSERT INTO products VALUES("555","PC 10 L","201810250555","standard","UPCE","18","2","1","1","1","442.5","1050","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 19:01:21","2025-12-08 15:37:06","3926");
INSERT INTO products VALUES("556","PC 10 M","201810250556","standard","UPCE","18","2","1","1","1","365.8","850","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 19:01:24","2025-12-08 15:37:06","3926");
INSERT INTO products VALUES("557","SMC 041 M","201810250557","standard","UPCE","18","2","1","1","1","944","2500","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 19:06:11","2026-01-03 19:06:59","3926");
INSERT INTO products VALUES("558","SMC 041 L","201810250558","standard","UPCE","18","2","1","1","1","1062","3000","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 19:06:15","2026-01-03 19:06:59","3926");
INSERT INTO products VALUES("559","SMC 038 XL","201810250559","standard","UPCE","18","2","1","1","1","944","2500","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 19:14:16","2025-11-27 14:57:43","3926");
INSERT INTO products VALUES("560","SMC 038 L","201810250560","standard","UPCE","18","2","1","1","1","885","2300","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-30 19:14:23","2025-11-27 14:57:43","3926");
INSERT INTO products VALUES("561","TROPHY FC 23 M","201310250561","standard","UPCE","13","2","1","1","1","1121","2700","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-10-31 18:59:16","2025-10-31 18:59:59","392690");
INSERT INTO products VALUES("562","TROPHY SILVER 533 A","200410250562","standard","UPCE","4","2","1","1","1","665.44","1550","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 14:40:10","2025-11-05 15:32:37","830629");
INSERT INTO products VALUES("563","TROPHY SILVER 533 B","200410250563","standard","UPCE","4","2","1","1","1","937.13","2250","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 14:56:15","2025-11-05 15:32:37","830629");
INSERT INTO products VALUES("564","TROPHY SILVER 533 C","200410250564","standard","UPCE","4","2","1","1","1","1137.94","2750","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:03:25","2025-11-05 15:32:37","830629");
INSERT INTO products VALUES("565","TROPHY SILVER 533 D","200410250565","standard","UPCE","4","2","1","1","1","1452.94","3500","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:05:57","2025-11-05 15:32:37","830629");
INSERT INTO products VALUES("566","TROPHY SILVER 547 A","200410250566","standard","UPCE","4","2","1","1","1","917.44","2250","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:08:32","2025-11-05 15:32:37","830629");
INSERT INTO products VALUES("567","TROPHY SILVER 547 B","200410250567","standard","UPCE","4","2","1","1","1","1137.94","2750","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:09:55","2025-11-05 15:32:37","830629");
INSERT INTO products VALUES("568","TROPHY GOLD CUP 4456 B","200410250568","standard","UPCE","4","2","1","1","1","588.53","1450","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:12:43","2025-12-05 20:08:57","392690");
INSERT INTO products VALUES("569","TROPHY GOLD CUP 4456 C","200410250569","standard","UPCE","4","2","1","1","1","703.58","1700","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:14:03","2025-12-05 20:08:57","392690");
INSERT INTO products VALUES("570","TROPHY RED GOLD 4472 B","200410250570","standard","UPCE","4","2","1","1","1","166.38","400","6","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:17:47","2025-11-05 15:32:37","392690");
INSERT INTO products VALUES("571","TROPHY RED GOLD 4472 C","200410250571","standard","UPCE","4","2","1","1","1","228.33","550","6","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:19:34","2025-11-05 15:32:37","392690");
INSERT INTO products VALUES("572","TROPHY RED GOLD 4473 B","200410250572","standard","UPCE","4","2","1","1","1","166.38","400","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:20:49","2025-11-29 20:35:48","392690");
INSERT INTO products VALUES("573","TROPHY RED GOLD 4473 C","200410250573","standard","UPCE","4","2","1","1","1","228.33","550","5","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:21:56","2025-11-27 14:57:43","392690");
INSERT INTO products VALUES("574","TROPHY GOLD 4478 B","200410250574","standard","UPCE","4","2","1","1","1","526.58","1300","6","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:23:28","2025-11-05 15:32:37","392690");
INSERT INTO products VALUES("575","TROPHY GOLD 4478 C","200410250575","standard","UPCE","4","2","1","1","1","677.03","1650","6","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:24:33","2025-11-05 15:32:37","392690");
INSERT INTO products VALUES("576","TROPHY MEENA GOLD 4480  B","200410250576","standard","UPCE","4","2","1","1","1","157.53","450","20","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-05 15:26:47","2025-11-05 15:32:37","392690");
INSERT INTO products VALUES("577","GOLD TROPHY MCG 201 A","200411250577","standard","UPCE","4","2","1","1","1","586.69","1400","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-21 17:07:40","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("578","GOLD TROPHY MCG 201 B","200411250578","standard","UPCE","4","2","1","1","1","807.19","1950","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-21 17:09:26","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("579","GOLD TROPHY MCG 201 C","200411250579","standard","UPCE","4","2","1","1","1","964.69","2300","2","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-21 17:12:12","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("580","TROPHY RED GOLD 380 A","200411250580","standard","UPCE","4","2","1","1","1","685.125","1650","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 12:32:17","2025-12-01 17:55:05","830629");
INSERT INTO products VALUES("581","TROPHY RED GOLD 380 B","200411250581","standard","UPCE","4","2","1","1","1","1020.6","2450","0","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 12:34:49","2025-12-01 17:55:05","830629");
INSERT INTO products VALUES("582","TROPHY GOLD 550 A","200411250582","standard","UPCE","4","2","1","1","1","854.44","2050","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 15:48:12","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("583","TROPHY GOLD 550 B","200411250583","standard","UPCE","4","2","1","1","1","1090.69","2600","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 15:49:59","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("584","TROPHY GOLD 550 C","200411250584","standard","UPCE","4","2","1","1","1","1374.19","3300","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 15:52:24","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("585","TROPHY GOLD 550 D","200411250585","standard","UPCE","4","2","1","1","1","1689.19","4050","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:38:54","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("586","TROPHY-GOLD-GT-103-A","200411250586","standard","UPCE","4","2","1","1","1","771.75","1850","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:40:43","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("587","TROPHY-GOLD-GT-103-B","200411250587","standard","UPCE","4","2","1","1","1","929.25","2250","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:41:42","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("588","TROPHY-GOLD-GT-103-C","200411250588","standard","UPCE","4","2","1","1","1","1086.75","2600","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:43:37","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("589","TROPHY-GOLD-GT-103-D","200411250589","standard","UPCE","4","2","1","1","1","1323","3200","1","1","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:45:05","2025-11-22 19:09:05","830629");
INSERT INTO products VALUES("590","TROPHY 6102 A","200411250590","standard","UPCE","4","2","1","1","1","48.66","120","11","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-11-22 18:48:53","2026-01-09 13:11:10","392690");
INSERT INTO products VALUES("591","TROPHY 6105 A","200411250591","standard","UPCE","4","2","1","1","1","48.66","120","15","1","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-11-22 18:49:59","2026-01-12 17:46:48","392690");
INSERT INTO products VALUES("592","TROPHY 6111 A","200411250592","standard","UPCE","4","2","1","1","1","65.49","150","30","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:51:40","2025-11-22 19:09:05","392690");
INSERT INTO products VALUES("593","TROPHY 6216 A","200411250593","standard","UPCE","4","2","1","1","1","81.42","200","30","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-11-22 18:55:20","2025-11-22 19:09:05","392690");
INSERT INTO products VALUES("594","PC 05  M","201812250594","standard","UPCE","18","2","1","1","1","365.8","900","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:29:51","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("595","PC 05  L","201812250595","standard","UPCE","18","2","1","1","1","430.7","1050","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:32:00","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("596","PC 11 M","201812250596","standard","UPCE","18","2","1","1","1","454.30","1100","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:33:44","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("597","PC 11 L","201812250597","standard","UPCE","18","2","1","1","1","519.2","1250","2","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:34:47","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("598","PC 24 M","201812250598","standard","UPCE","18","2","1","1","1","354","850","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:39:24","2026-01-09 16:01:58","3926");
INSERT INTO products VALUES("599","PC 24 L","201812250599","standard","UPCE","18","2","1","1","1","413","1000","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:40:34","2026-01-09 16:01:58","3926");
INSERT INTO products VALUES("600","PC 20 M","201812250600","standard","UPCE","18","2","1","1","1","230.1","550","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:41:45","2025-12-23 18:22:26","3926");
INSERT INTO products VALUES("601","PC 20 L","201812250601","standard","UPCE","18","2","1","1","1","253.7","610","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:43:50","2025-12-23 18:22:26","3926");
INSERT INTO products VALUES("602","PC 37 S","201812250602","standard","UPCE","18","2","1","1","1","165.2","400","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:45:10","2026-01-01 18:50:22","3926");
INSERT INTO products VALUES("603","PC 37 M","201812250603","standard","UPCE","18","2","1","1","1","194.7","470","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:46:31","2026-01-01 18:50:22","3926");
INSERT INTO products VALUES("604","PC 122 M","201812250604","standard","UPCE","18","2","1","1","1","1121","2690","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:47:40","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("605","PC 122 L","201812250605","standard","UPCE","18","2","1","1","1","1239","2980","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:48:48","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("606","PC 142 M","201812250606","standard","UPCE","18","2","1","1","1","944","2265","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:50:41","2026-01-11 16:12:17","3926");
INSERT INTO products VALUES("607","PC 142 L","201812250607","standard","UPCE","18","2","1","1","1","1062","2550","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:51:45","2026-01-11 16:12:17","3926");
INSERT INTO products VALUES("608","PC 161 S","201812250608","standard","UPCE","18","2","1","1","1","560.5","1350","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:52:56","2026-01-03 19:10:30","3926");
INSERT INTO products VALUES("609","PC 161 M","201812250609","standard","UPCE","18","2","1","1","1","619.5","1500","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:54:20","2026-01-03 19:10:30","3926");
INSERT INTO products VALUES("610","PC 194 M","201812250610","standard","UPCE","18","2","1","1","1","885","2130","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:55:29","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("611","PC 194 L","201812250611","standard","UPCE","18","2","1","1","1","1003","2410","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:56:45","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("612","SMC 008 M","201812250612","standard","UPCE","18","2","1","1","1","442.5","1065","1","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:58:38","2025-12-15 15:21:38","3926");
INSERT INTO products VALUES("613","PC 03 M","201812250613","standard","UPCE","18","2","1","1","1","188.8","460","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 14:59:32","2025-12-18 13:04:03","3926");
INSERT INTO products VALUES("614","PC 03 L","201812250614","standard","UPCE","18","2","1","1","1","200.6","480","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 15:00:33","2025-12-18 13:04:03","3926");
INSERT INTO products VALUES("615","PC 13 M","201812250615","standard","UPCE","18","2","1","1","1","212.4","510","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 15:01:36","2026-01-11 15:15:06","3926");
INSERT INTO products VALUES("616","PC 13 L","201812250616","standard","UPCE","18","2","1","1","1","230.1","550","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 15:03:37","2026-01-11 15:15:06","3926");
INSERT INTO products VALUES("617","PC 22 M","201812250617","standard","UPCE","18","2","1","1","1","224.2","540","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 15:04:59","2026-01-02 19:09:55","3926");
INSERT INTO products VALUES("618","PC 22 L","201812250618","standard","UPCE","18","2","1","1","1","253.7","610","0","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-15 15:06:12","2026-01-02 19:09:55","3926");
INSERT INTO products VALUES("619","PC 237 M","201312250619","standard","UPCE","13","2","1","1","1","590","1450","2","","","","2025-12-17","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:00:57","2025-12-17 17:56:48","39269029");
INSERT INTO products VALUES("620","PC 237 L","201312250620","standard","UPCE","13","2","1","1","1","649","1600","2","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:05:23","2025-12-17 17:56:48","39269029");
INSERT INTO products VALUES("621","TROPHY 1301 S","201312250621","standard","UPCE","13","2","1","1","1","23.6","55","116","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:21:27","2026-01-11 16:25:42","392690");
INSERT INTO products VALUES("622","TROPHY PF 166","201312250622","standard","UPCE","13","2","1","1","1","59","150","20","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:24:03","2026-01-12 17:46:48","392690");
INSERT INTO products VALUES("623","PC 332 M","201312250623","standard","UPCE","13","2","1","1","1","613.6","1500","1","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:27:13","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("624","PC 332 L","201312250624","standard","UPCE","13","2","1","1","1","737.5","1800","1","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:29:43","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("625","FC 31 S","201312250625","standard","UPCE","13","2","1","1","1","472","1150","1","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:38:24","2025-12-31 16:25:38","392690");
INSERT INTO products VALUES("626","FC 31 M","201312250626","standard","UPCE","13","2","1","1","1","531","1300","1","","","","","","","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:40:18","2025-12-31 16:25:38","392690");
INSERT INTO products VALUES("627","FC 33 S","201312250627","standard","UPCE","13","2","1","1","1","324.5","800","1","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:41:52","2026-01-13 16:18:37","392690");
INSERT INTO products VALUES("628","FC 33 M","201312250628","standard","UPCE","13","2","1","1","1","371.7","900","1","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 15:43:32","2026-01-13 16:18:37","392690");
INSERT INTO products VALUES("629","PF 161 M","201312250629","standard","UPCE","13","2","1","1","1","80.24","200","14","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 16:13:29","2026-01-11 16:30:52","392690");
INSERT INTO products VALUES("630","PF 162 M","201312250630","standard","UPCE","13","2","1","1","1","80.24","200","14","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 16:14:48","2026-01-11 16:30:52","392690");
INSERT INTO products VALUES("631","FC 29 S","201312250631","standard","UPCE","13","2","1","1","1","649","1600","2","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 16:17:08","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("632","FC 29 M","201312250632","standard","UPCE","13","2","1","1","1","767","1900","2","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-17 16:20:54","2025-12-17 17:56:48","392690");
INSERT INTO products VALUES("633","WOODEN MOMENTO 488 9.5 INCH","201212250633","standard","UPCE","12","2","1","1","1","63","250","86","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-12-18 12:25:31","2026-01-12 17:46:48","8306");
INSERT INTO products VALUES("634","2189 3","201712250634","standard","UPCE","17","2","1","1","1","1050","2550","2","","","","","","","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-20 19:28:20","2026-01-01 19:50:28","83062920");
INSERT INTO products VALUES("635","ACRYLIC CUSTOMISED MEDAL","100912250635","standard","UPCE","9","10","1","1","1","55","120","0","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-22 18:34:56","2025-12-30 19:31:17","39264000");
INSERT INTO products VALUES("636","3145 3","201712250636","standard","UPCE","17","2","1","1","1","1450","3500","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-12-23 19:59:13","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("637","MEDAL GOLD 2&quot; EXTRA","201712250637","standard","UPCE","17","2","1","1","1","12","40","200","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-12-25 17:11:00","2025-12-25 17:15:29","8306");
INSERT INTO products VALUES("638","3145 CRICKET 3","201712250638","standard","UPCE","17","2","1","1","1","1570","3800","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:26:07","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("639","3085 CRICKET 1","201712250639","standard","UPCE","17","2","1","1","1","1400","3350","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:28:04","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("640","3085 CRICKET 3","201712250640","standard","UPCE","17","2","1","1","1","1950","4650","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:30:02","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("641","2140  0","201712250641","standard","UPCE","17","2","1","1","1","2220","5300","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:31:16","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("642","2140  00","201712250642","standard","UPCE","17","2","1","1","1","1930","4600","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:32:06","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("643","3134 CRICKET 1","201712250643","standard","UPCE","17","2","1","1","1","1290","3000","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:34:52","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("644","3134 CRICKET 2","201712250644","standard","UPCE","17","2","1","1","1","1290","3500","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-12-25 17:36:10","2025-12-25 17:41:36","83062920");
INSERT INTO products VALUES("645","TROPHY AN 916 D","201901260645","standard","UPCE","19","2","1","1","1","1260","3050","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2026-01-03 14:25:06","2026-01-03 16:33:21","8306");
INSERT INTO products VALUES("646","TROPHY AN 916 C","201901260646","standard","UPCE","19","2","1","1","1","1155","2800","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 14:27:53","2026-01-03 16:33:21","8306");
INSERT INTO products VALUES("647","TROPHY AN 916 B","201901260647","standard","UPCE","19","2","1","1","1","1050","2550","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 14:55:36","2026-01-03 16:33:21","8306");
INSERT INTO products VALUES("648","TROPHY AN 916 A","201901260648","standard","UPCE","19","2","1","1","1","945","2300","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 14:59:31","2026-01-03 16:33:21","8306");
INSERT INTO products VALUES("649","TROPHY AN 891 B","201901260649","standard","UPCE","19","2","1","1","1","2478","5950","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 15:01:10","2026-01-12 17:46:48","8306");
INSERT INTO products VALUES("650","TROPHY AN 891 A","201901260650","standard","UPCE","19","2","1","1","1","2037","4900","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 15:17:44","2026-01-12 17:46:48","8306");
INSERT INTO products VALUES("651","TROPHY AN 769 B","201901260651","standard","UPCE","19","2","1","1","1","871.5","2100","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 15:19:55","2026-01-03 16:33:21","8306");
INSERT INTO products VALUES("652","TROPHY AN 769 C","201901260652","standard","UPCE","19","2","1","1","1","987","2400","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 15:21:46","2026-01-03 16:33:21","8306");
INSERT INTO products VALUES("653","TROPHY AN 735 C","201901260653","standard","UPCE","19","2","1","1","1","735","1800","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:03:58","2026-01-11 14:11:25","8306");
INSERT INTO products VALUES("654","TROPHY AN 732 B","201901260654","standard","UPCE","19","2","1","1","1","330.75","800","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:05:40","2026-01-11 16:00:47","8306");
INSERT INTO products VALUES("655","TROPHY AN 732 A","201901260655","standard","UPCE","19","2","1","1","1","278.25","700","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:06:46","2026-01-13 16:21:35","8306");
INSERT INTO products VALUES("656","TROPHY AN 1066 C","201901260656","standard","UPCE","19","2","1","1","1","908.25","2200","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:09:50","2026-01-11 15:12:54","8306");
INSERT INTO products VALUES("657","TROPHY AN 732 C","201901260657","standard","UPCE","19","2","1","1","1","388.5","950","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:14:08","2026-01-13 16:21:35","8306");
INSERT INTO products VALUES("658","TROPHY AN 1066 B","201901260658","standard","UPCE","19","2","1","1","1","845.25","2050","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:15:33","2026-01-11 15:12:54","8306");
INSERT INTO products VALUES("659","TROPHY AN 735 B","201901260659","standard","UPCE","19","2","1","1","1","630","1550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:16:57","2026-01-11 14:11:25","8306");
INSERT INTO products VALUES("660","TROPHY AN 847 B","201901260660","standard","UPCE","19","2","1","1","1","945","2300","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:18:00","2026-01-12 17:46:48","8306");
INSERT INTO products VALUES("661","TROPHY AN 847 C","201901260661","standard","UPCE","19","2","1","1","1","1050","2550","0","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:19:39","2026-01-11 16:08:20","8306");
INSERT INTO products VALUES("662","MEDAL AN 865","201901260662","standard","UPCE","19","2","1","1","1","5.775","30","188","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:25:28","2026-01-13 16:18:37","8306");
INSERT INTO products VALUES("663","TROPHY GOLD GT 105 A","200401260663","standard","UPCE","4","2","1","1","1","771.75","1869","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:39:47","2026-01-07 14:22:06","830629");
INSERT INTO products VALUES("664","TROPHY GOLD GT 105 B","200401260664","standard","UPCE","4","2","1","1","1","890","2150","1","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2026-01-03 16:41:21","2026-01-07 14:22:06","830629");
INSERT INTO products VALUES("665","TROPHY GOLD GT 105 C","200401260665","standard","UPCE","4","2","1","1","1","1086.75","2600","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:43:01","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("666","TROPHY GOLD GT 105 D","200401260666","standard","UPCE","4","2","1","1","1","1323","3200","2","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-03 16:44:49","2026-01-03 17:18:16","830629");
INSERT INTO products VALUES("667","PF-100","201301260667","standard","UPCE","13","2","1","1","1","94.4","230","20","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:15:22","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("668","1202 M","201301260668","standard","UPCE","13","2","1","1","1","23.6","60","0","","","","","","4","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:17:28","2026-01-11 13:17:28","392690");
INSERT INTO products VALUES("669","PW-1405 M","201301260669","standard","UPCE","13","2","1","1","1","12.98","40","15","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:20:16","2026-01-12 17:46:48","392690");
INSERT INTO products VALUES("670","PW-1407 S","201301260670","standard","UPCE","13","2","1","1","1","20.06","50","2","","","","","","4","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:21:52","2026-01-12 17:46:48","392690");
INSERT INTO products VALUES("671","ROD 2 SOOT 39&amp;quot;","141301260671","standard","UPCE","13","14","1","1","1","36.81","90","2","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2026-01-11 13:23:18","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("672","WOODEN TAPPER BASE 10&quot;","131301260672","standard","UPCE","13","13","1","1","1","259.6","630","2","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:24:41","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("673","WOODEN TAPPER BASE 12&quot;","131301260673","standard","UPCE","13","13","1","1","1","330.4","800","2","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:25:31","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("674","1207 M","131301260674","standard","UPCE","13","13","1","1","1","23.6","60","100","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 13:28:51","2026-01-11 13:40:44","392690");
INSERT INTO products VALUES("675","WOODEN MOMENTO 488 8 INCH","201201260675","standard","UPCE","12","2","1","1","1","52.5","200","100","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 15:34:37","2026-01-11 15:35:21","8306");
INSERT INTO products VALUES("676","SG RSD SPARK KW 5","100205250676","standard","UPCE","2","1","1","1","1","1920","2849","1","","","","","","1","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2026-01-11 16:23:06","2026-01-11 16:40:20","950699");



CREATE TABLE `purchase_product_return` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `return_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_batch_id` int(11) DEFAULT NULL,
  `variant_id` int(11) DEFAULT NULL,
  `imei_number` text DEFAULT NULL,
  `qty` double NOT NULL,
  `purchase_unit_id` int(11) NOT NULL,
  `net_unit_cost` double NOT NULL,
  `discount` double NOT NULL,
  `tax_rate` double NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `purchases` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `item` int(11) NOT NULL,
  `total_qty` double NOT NULL,
  `total_discount` double NOT NULL,
  `total_tax` double NOT NULL,
  `total_cost` double NOT NULL,
  `order_tax_rate` double DEFAULT NULL,
  `order_tax` double DEFAULT NULL,
  `order_discount` double DEFAULT NULL,
  `shipping_cost` double DEFAULT NULL,
  `grand_total` double NOT NULL,
  `paid_amount` double NOT NULL,
  `status` int(11) NOT NULL,
  `payment_status` int(11) NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO purchases VALUES("5","pr-20250401-062214","1","1","1","2","38","0","1925.7","17973.2","0","0","0","0","17973.2","0","1","1","","NEED TO UPDATE PACKAGE QTY IN DATABASE MANUALLY","2025-03-24 13:38:14","2025-04-03 18:55:41");
INSERT INTO purchases VALUES("6","pr-20250401-065139","1","1","4","5","37","0","5862","54712","0","0","","","54712","0","1","1","","","2025-03-25 18:51:39","2025-04-01 18:51:39");
INSERT INTO purchases VALUES("7","pr-20250403-073218","1","1","1","26","427","0","9842.75","91865.65","0","0","0","0","91865.65","0","1","1","","","2025-02-03 12:37:18","2025-07-31 17:43:12");
INSERT INTO purchases VALUES("8","pr-20250404-064858","1","1","3","17","225","0","7723.44","72085.44","0","0","","","72085.44","0","1","1","","","2025-02-20 13:48:58","2025-04-04 18:48:58");
INSERT INTO purchases VALUES("9","pr-20250404-071426","1","1","5","15","21","0","5088.18","46773.58","0","0","0","0","46773.58","0","1","1","","","2025-03-26 19:14:26","2025-04-30 12:29:38");
INSERT INTO purchases VALUES("10","pr-20250404-073733","1","1","2","23","612","0","10062.99","91171.24","0","0","","","91171.24","0","1","1","","","2025-03-17 15:37:33","2025-04-04 19:37:33");
INSERT INTO purchases VALUES("11","pr-20250404-074852","1","1","2","44","1120","0","16684.69","142866.26","0","0","","","142866.26","0","1","1","","","2025-03-17 15:37:33","2025-04-04 19:48:52");
INSERT INTO purchases VALUES("12","pr-20250405-023003","1","1","2","76","1563","0","21017.04","147692.38","0","0","","","147692.38","0","1","1","","","2025-02-13 14:30:03","2025-04-05 14:30:03");
INSERT INTO purchases VALUES("13","pr-20250405-025644","1","1","5","15","42","0","7165.39","66151.39","0","0","0","0","66151.39","0","1","1","","","2025-03-31 14:56:44","2025-04-08 18:00:16");
INSERT INTO purchases VALUES("14","pr-20250405-033859","1","1","6","3","840","0","4049.11","37791.6","0","0","0","0","37791.6","0","1","1","","","2025-04-05 15:38:59","2025-10-10 15:42:12");
INSERT INTO purchases VALUES("15","pr-20250405-063552","1","1","3","31","298","0","9562.44","89249.44","0","0","0","0","89249.44","0","1","1","Sales_KN-4777_2024-25.pdf","","2025-02-20 13:48:58","2025-04-19 16:40:11");
INSERT INTO purchases VALUES("16","pr-20250405-064800","1","1","3","18","82","0","7691.52","71787.52","0","0","","","71787.52","0","1","1","","","2025-03-29 16:48:00","2025-04-05 18:48:00");
INSERT INTO purchases VALUES("17","pr-20250405-065040","1","1","3","10","152","0","4809.48","44888.48","0","0","","","44888.48","0","1","1","","","2025-03-02 13:50:40","2025-04-05 18:50:40");
INSERT INTO purchases VALUES("18","pr-20250405-071723","1","1","7","6","300","0","0","2025","0","0","0","0","2025","0","1","1","","","2025-02-02 19:17:23","2025-04-11 17:55:53");
INSERT INTO purchases VALUES("19","pr-20250410-122650","1","1","8","1","6","0","0","240","0","0","","","240","0","1","1","","","2025-04-10 12:26:50","2025-04-10 12:26:50");
INSERT INTO purchases VALUES("20","pr-20250411-063721","1","1","7","10","2150","0","0","7450","12","894","","","8344","0","1","1","","","2025-04-11 18:37:21","2025-04-11 18:37:21");
INSERT INTO purchases VALUES("21","pr-20250414-074759","1","1","9","4","744","0","3115.38","29076.96","0","0","","","29076.96","0","1","1","","","2025-03-19 19:47:59","2025-04-14 19:47:59");
INSERT INTO purchases VALUES("22","pr-20250417-072550","1","1","7","17","477","0","0","15000","12","1800","","","16800","0","1","1","","","2025-04-17 19:25:50","2025-04-17 19:25:50");
INSERT INTO purchases VALUES("23","pr-20250417-072952","1","1","2","19","30","0","4384.83","33293.62","0","0","","","33293.62","0","1","1","","","2025-04-15 19:29:52","2025-04-17 19:29:52");
INSERT INTO purchases VALUES("24","pr-20250419-041252","1","1","3","1","3","0","695.87","6494.82","0","0","","","6494.82","0","1","1","","","2025-04-06 16:12:52","2025-04-19 16:12:52");
INSERT INTO purchases VALUES("25","pr-20250419-061508","1","1","8","1","5","0","0","1150","0","0","","","1150","0","1","1","","","2025-04-19 18:15:08","2025-04-19 18:15:08");
INSERT INTO purchases VALUES("26","pr-20250419-062950","1","1","10","7","610","0","2233.59","14642.4","0","0","","","14642.4","0","1","1","","","2025-04-19 18:29:50","2025-04-19 18:29:50");
INSERT INTO purchases VALUES("27","pr-20250424-025858","1","1","11","26","131","0","0","58545","12","7025.4","","","65570.4","0","1","1","","","2025-04-24 14:58:58","2025-04-24 14:58:58");
INSERT INTO purchases VALUES("28","pr-20250502-063306","1","1","11","10","10","0","0","26070","12","3128.4","","","29198.4","0","1","1","","","2025-04-25 18:33:06","2025-05-02 18:33:06");
INSERT INTO purchases VALUES("29","pr-20250515-030451","1","1","10","13","60","0","1742.4","11422.4","0","0","","","11422.4","11422.4","1","2","","","2025-05-15 15:04:51","2025-05-26 17:36:39");
INSERT INTO purchases VALUES("30","pr-20250517-074411","1","1","12","12","20","0","1775.3","20798.8","0","0","1565.8","0","19233","19233","1","2","","DISCOUNT INCLUDES 1 HELMET , 2 CHEST GUARD","2025-05-17 19:44:11","2026-01-11 16:36:23");
INSERT INTO purchases VALUES("31","pr-20250531-082839","1","1","10","26","145","0","4376.4","29831.4","0","0","0","0","29831.4","25749","1","1","","BASE AND NUT ENTRY PENDING","2025-05-31 20:28:39","2025-06-06 14:07:17");
INSERT INTO purchases VALUES("32","pr-20250630-055342","1","1","1","10","129","0","8548.14","79782.68","0","0","0","0","79782.68","79774","1","1","","","2025-06-30 17:53:42","2025-07-31 17:42:29");
INSERT INTO purchases VALUES("33","pr-20250705-063510","29","1","8","1","3","0","0","540","0","0","","","540","540","1","2","","","2025-07-05 18:35:10","2025-07-05 18:35:33");
INSERT INTO purchases VALUES("34","pr-20250722-071849","1","1","2","5","300","0","2697.87","17686","0","0","","","17686","17686","1","2","","","2025-07-22 19:18:49","2025-07-22 19:20:18");
INSERT INTO purchases VALUES("35","pr-20250815-032247","30","1","13","23","60","0","3945.6","25865.6","0","0","0","0","25865.6","28904","1","1","","","2025-08-15 15:22:47","2025-11-06 17:53:22");
INSERT INTO purchases VALUES("36","pr-20251003-054358","29","1","14","5","196","0","2383.2","15623.2","0","0","0","0","15623.2","15623.2","1","2","","","2025-09-25 17:43:58","2025-10-10 15:31:31");
INSERT INTO purchases VALUES("37","pr-20251010-034948","29","1","6","1","360","0","723","15183","0","0","","","15183","15183","1","2","","","2025-10-10 15:49:48","2025-10-10 15:50:56");
INSERT INTO purchases VALUES("38","pr-20251020-041123","29","1","15","28","101","0","0","42410","0","0","0","0","42410","0","1","1","","","2025-10-20 16:11:23","2025-10-31 18:42:02");
INSERT INTO purchases VALUES("39","pr-20251029-073137","29","1","16","16","52","0","2709.9","17764.9","0","0","0","1180","18944.9","0","1","1","","","2025-10-29 19:31:37","2025-10-31 18:45:20");
INSERT INTO purchases VALUES("40","pr-20251031-064146","29","1","2","36","62","0","4573.1","48608.91","0","0","","6490","55098.91","0","1","1","","","2025-10-31 18:41:46","2025-10-31 18:41:46");
INSERT INTO purchases VALUES("41","pr-20251031-065939","29","1","10","19","170","0","3173.7","21863.51","0","0","0","0","21863.51","0","1","1","","","2025-10-31 18:59:39","2025-10-31 18:59:59");
INSERT INTO purchases VALUES("42","pr-20251105-033237","29","1","2","15","74","0","3784.9","29110.27","0","0","","","29110.27","0","1","1","","","2025-11-05 15:32:37","2025-11-05 15:32:37");
INSERT INTO purchases VALUES("43","pr-20251122-070905","1","1","2","28","271","0","3821.81","41939.52","0","0","","","41939.52","0","1","1","","","2025-11-22 19:09:05","2025-11-22 19:09:05");
INSERT INTO purchases VALUES("44","pr-20251128-090643","29","1","8","1","30","0","0","450","0","0","","","450","450","1","2","","","2025-11-28 21:06:43","2025-11-29 18:31:01");
INSERT INTO purchases VALUES("45","pr-20251206-062759","29","1","15","1","4","0","0","1040","0","0","","","1040","0","1","1","","","2025-12-06 18:27:59","2025-12-06 18:27:59");
INSERT INTO purchases VALUES("46","pr-20251215-031852","29","1","16","27","55","0","3406.5","22331.5","0","0","0","1652","23983.5","26461.5","1","1","","","2025-12-15 15:18:52","2025-12-15 15:21:38");
INSERT INTO purchases VALUES("47","pr-20251217-055648","29","1","10","20","225","0","3231.25","23743.25","0","0","","","23743.25","0","1","1","","","2025-12-17 17:56:48","2025-12-17 17:56:48");
INSERT INTO purchases VALUES("48","pr-20251218-114339","29","1","10","1","50","0","198","1298","0","0","","","1298","0","1","1","","","2025-12-18 11:43:39","2025-12-18 11:43:39");
INSERT INTO purchases VALUES("49","pr-20251218-123233","29","1","7","8","1408","0","629.57","13221","0","0","0","315","13536","0","1","1","","","2025-12-18 12:32:33","2025-12-31 15:16:41");
INSERT INTO purchases VALUES("50","pr-20251220-072445","30","1","15","9","226","0","0","15260","0","0","0","0","15260","15260","1","2","","","2025-12-20 19:24:45","2025-12-25 17:17:03");
INSERT INTO purchases VALUES("51","pr-20251222-063550","30","1","8","1","24","0","0","1320","0","0","","","1320","1320","1","2","","","2025-12-22 18:35:50","2025-12-25 17:20:14");
INSERT INTO purchases VALUES("52","pr-20251223-080107","29","1","15","14","16","0","0","21555","0","0","0","0","21555","0","1","1","","","2025-12-23 20:01:07","2025-12-25 17:41:36");
INSERT INTO purchases VALUES("53","pr-20251225-063748","29","1","6","1","360","0","723","15183","0","0","","","15183","15183","1","2","","","2025-12-25 18:37:48","2025-12-25 18:38:04");
INSERT INTO purchases VALUES("54","pr-20251231-032222","29","1","2","3","72","0","1276.6","8368.8","0","0","","","8368.8","0","1","1","","","2025-12-31 15:22:22","2025-12-31 15:22:22");
INSERT INTO purchases VALUES("55","pr-20260103-043321","29","1","17","18","222","0","990.5","20800.5","0","0","","","20800.5","0","1","1","","","2026-01-03 16:33:21","2026-01-03 16:33:21");
INSERT INTO purchases VALUES("56","pr-20260103-051545","29","1","2","12","74","0","1559.88","24769.65","0","0","0","0","24769.65","0","1","1","","","2026-01-03 17:15:45","2026-01-03 17:18:16");
INSERT INTO purchases VALUES("57","pr-20260110-070302","29","1","1","1","72","0","324.89","6822.72","0","0","","189.28","7012","0","1","1","","","2026-01-10 19:03:02","2026-01-10 19:03:02");
INSERT INTO purchases VALUES("58","pr-20260111-014044","30","1","10","15","686","0","2741.83","17974.22","0","0","","232","18206.22","0","1","1","PHOTO-2025-12-25-13-04-37.jpg","","2026-01-11 13:40:44","2026-01-11 13:40:44");
INSERT INTO purchases VALUES("59","pr-20260111-033459","1","1","7","3","300","0","900","18900","0","0","0","0","18900","0","1","1","","","2026-01-11 15:34:59","2026-01-11 15:35:21");



CREATE TABLE `quotations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `biller_id` int(11) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `customer_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `total_qty` double NOT NULL,
  `total_discount` double NOT NULL,
  `total_tax` double NOT NULL,
  `total_price` double NOT NULL,
  `order_tax_rate` double DEFAULT NULL,
  `order_tax` double DEFAULT NULL,
  `order_discount` double DEFAULT NULL,
  `shipping_cost` double DEFAULT NULL,
  `grand_total` double NOT NULL,
  `quotation_status` int(11) NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `return_purchases` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `warehouse_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `total_qty` double NOT NULL,
  `total_discount` double NOT NULL,
  `total_tax` double NOT NULL,
  `total_cost` double NOT NULL,
  `order_tax_rate` double DEFAULT NULL,
  `order_tax` double DEFAULT NULL,
  `grand_total` double NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `return_note` text DEFAULT NULL,
  `staff_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `returns` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `cash_register_id` int(11) DEFAULT NULL,
  `customer_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `biller_id` int(11) NOT NULL,
  `account_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `total_qty` double NOT NULL,
  `total_discount` double NOT NULL,
  `total_tax` double NOT NULL,
  `total_price` double NOT NULL,
  `order_tax_rate` double DEFAULT NULL,
  `order_tax` double DEFAULT NULL,
  `grand_total` double NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `return_note` text DEFAULT NULL,
  `staff_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `reward_point_settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `per_point_amount` double NOT NULL,
  `minimum_amount` double NOT NULL,
  `duration` int(11) DEFAULT NULL,
  `type` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO reward_point_settings VALUES("1","300","1000","1","Year","1","2021-06-08 15:40:15","2021-06-27 05:20:55");



CREATE TABLE `role_has_permissions` (
  `permission_id` int(10) unsigned NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO role_has_permissions VALUES("4","1");
INSERT INTO role_has_permissions VALUES("5","1");
INSERT INTO role_has_permissions VALUES("6","1");
INSERT INTO role_has_permissions VALUES("7","1");
INSERT INTO role_has_permissions VALUES("8","1");
INSERT INTO role_has_permissions VALUES("9","1");
INSERT INTO role_has_permissions VALUES("10","1");
INSERT INTO role_has_permissions VALUES("11","1");
INSERT INTO role_has_permissions VALUES("12","1");
INSERT INTO role_has_permissions VALUES("13","1");
INSERT INTO role_has_permissions VALUES("14","1");
INSERT INTO role_has_permissions VALUES("15","1");
INSERT INTO role_has_permissions VALUES("16","1");
INSERT INTO role_has_permissions VALUES("17","1");
INSERT INTO role_has_permissions VALUES("18","1");
INSERT INTO role_has_permissions VALUES("19","1");
INSERT INTO role_has_permissions VALUES("20","1");
INSERT INTO role_has_permissions VALUES("21","1");
INSERT INTO role_has_permissions VALUES("22","1");
INSERT INTO role_has_permissions VALUES("23","1");
INSERT INTO role_has_permissions VALUES("24","1");
INSERT INTO role_has_permissions VALUES("25","1");
INSERT INTO role_has_permissions VALUES("26","1");
INSERT INTO role_has_permissions VALUES("27","1");
INSERT INTO role_has_permissions VALUES("28","1");
INSERT INTO role_has_permissions VALUES("29","1");
INSERT INTO role_has_permissions VALUES("30","1");
INSERT INTO role_has_permissions VALUES("31","1");
INSERT INTO role_has_permissions VALUES("32","1");
INSERT INTO role_has_permissions VALUES("33","1");
INSERT INTO role_has_permissions VALUES("34","1");
INSERT INTO role_has_permissions VALUES("35","1");
INSERT INTO role_has_permissions VALUES("36","1");
INSERT INTO role_has_permissions VALUES("37","1");
INSERT INTO role_has_permissions VALUES("38","1");
INSERT INTO role_has_permissions VALUES("39","1");
INSERT INTO role_has_permissions VALUES("40","1");
INSERT INTO role_has_permissions VALUES("41","1");
INSERT INTO role_has_permissions VALUES("42","1");
INSERT INTO role_has_permissions VALUES("43","1");
INSERT INTO role_has_permissions VALUES("44","1");
INSERT INTO role_has_permissions VALUES("45","1");
INSERT INTO role_has_permissions VALUES("46","1");
INSERT INTO role_has_permissions VALUES("47","1");
INSERT INTO role_has_permissions VALUES("48","1");
INSERT INTO role_has_permissions VALUES("49","1");
INSERT INTO role_has_permissions VALUES("50","1");
INSERT INTO role_has_permissions VALUES("51","1");
INSERT INTO role_has_permissions VALUES("52","1");
INSERT INTO role_has_permissions VALUES("53","1");
INSERT INTO role_has_permissions VALUES("54","1");
INSERT INTO role_has_permissions VALUES("55","1");
INSERT INTO role_has_permissions VALUES("56","1");
INSERT INTO role_has_permissions VALUES("57","1");
INSERT INTO role_has_permissions VALUES("58","1");
INSERT INTO role_has_permissions VALUES("59","1");
INSERT INTO role_has_permissions VALUES("60","1");
INSERT INTO role_has_permissions VALUES("61","1");
INSERT INTO role_has_permissions VALUES("62","1");
INSERT INTO role_has_permissions VALUES("63","1");
INSERT INTO role_has_permissions VALUES("64","1");
INSERT INTO role_has_permissions VALUES("65","1");
INSERT INTO role_has_permissions VALUES("66","1");
INSERT INTO role_has_permissions VALUES("67","1");
INSERT INTO role_has_permissions VALUES("68","1");
INSERT INTO role_has_permissions VALUES("69","1");
INSERT INTO role_has_permissions VALUES("70","1");
INSERT INTO role_has_permissions VALUES("71","1");
INSERT INTO role_has_permissions VALUES("72","1");
INSERT INTO role_has_permissions VALUES("73","1");
INSERT INTO role_has_permissions VALUES("74","1");
INSERT INTO role_has_permissions VALUES("75","1");
INSERT INTO role_has_permissions VALUES("76","1");
INSERT INTO role_has_permissions VALUES("77","1");
INSERT INTO role_has_permissions VALUES("78","1");
INSERT INTO role_has_permissions VALUES("79","1");
INSERT INTO role_has_permissions VALUES("80","1");
INSERT INTO role_has_permissions VALUES("81","1");
INSERT INTO role_has_permissions VALUES("82","1");
INSERT INTO role_has_permissions VALUES("83","1");
INSERT INTO role_has_permissions VALUES("84","1");
INSERT INTO role_has_permissions VALUES("85","1");
INSERT INTO role_has_permissions VALUES("86","1");
INSERT INTO role_has_permissions VALUES("87","1");
INSERT INTO role_has_permissions VALUES("88","1");
INSERT INTO role_has_permissions VALUES("89","1");
INSERT INTO role_has_permissions VALUES("90","1");
INSERT INTO role_has_permissions VALUES("91","1");
INSERT INTO role_has_permissions VALUES("92","1");
INSERT INTO role_has_permissions VALUES("93","1");
INSERT INTO role_has_permissions VALUES("94","1");
INSERT INTO role_has_permissions VALUES("95","1");
INSERT INTO role_has_permissions VALUES("96","1");
INSERT INTO role_has_permissions VALUES("97","1");
INSERT INTO role_has_permissions VALUES("98","1");
INSERT INTO role_has_permissions VALUES("99","1");
INSERT INTO role_has_permissions VALUES("100","1");
INSERT INTO role_has_permissions VALUES("101","1");
INSERT INTO role_has_permissions VALUES("102","1");
INSERT INTO role_has_permissions VALUES("103","1");
INSERT INTO role_has_permissions VALUES("104","1");
INSERT INTO role_has_permissions VALUES("105","1");
INSERT INTO role_has_permissions VALUES("106","1");
INSERT INTO role_has_permissions VALUES("107","1");
INSERT INTO role_has_permissions VALUES("4","2");
INSERT INTO role_has_permissions VALUES("5","2");
INSERT INTO role_has_permissions VALUES("6","2");
INSERT INTO role_has_permissions VALUES("7","2");
INSERT INTO role_has_permissions VALUES("8","2");
INSERT INTO role_has_permissions VALUES("9","2");
INSERT INTO role_has_permissions VALUES("10","2");
INSERT INTO role_has_permissions VALUES("11","2");
INSERT INTO role_has_permissions VALUES("12","2");
INSERT INTO role_has_permissions VALUES("13","2");
INSERT INTO role_has_permissions VALUES("14","2");
INSERT INTO role_has_permissions VALUES("15","2");
INSERT INTO role_has_permissions VALUES("16","2");
INSERT INTO role_has_permissions VALUES("17","2");
INSERT INTO role_has_permissions VALUES("18","2");
INSERT INTO role_has_permissions VALUES("19","2");
INSERT INTO role_has_permissions VALUES("20","2");
INSERT INTO role_has_permissions VALUES("21","2");
INSERT INTO role_has_permissions VALUES("22","2");
INSERT INTO role_has_permissions VALUES("23","2");
INSERT INTO role_has_permissions VALUES("24","2");
INSERT INTO role_has_permissions VALUES("25","2");
INSERT INTO role_has_permissions VALUES("26","2");
INSERT INTO role_has_permissions VALUES("27","2");
INSERT INTO role_has_permissions VALUES("28","2");
INSERT INTO role_has_permissions VALUES("29","2");
INSERT INTO role_has_permissions VALUES("30","2");
INSERT INTO role_has_permissions VALUES("31","2");
INSERT INTO role_has_permissions VALUES("32","2");
INSERT INTO role_has_permissions VALUES("33","2");
INSERT INTO role_has_permissions VALUES("34","2");
INSERT INTO role_has_permissions VALUES("35","2");
INSERT INTO role_has_permissions VALUES("36","2");
INSERT INTO role_has_permissions VALUES("37","2");
INSERT INTO role_has_permissions VALUES("38","2");
INSERT INTO role_has_permissions VALUES("39","2");
INSERT INTO role_has_permissions VALUES("40","2");
INSERT INTO role_has_permissions VALUES("41","2");
INSERT INTO role_has_permissions VALUES("42","2");
INSERT INTO role_has_permissions VALUES("43","2");
INSERT INTO role_has_permissions VALUES("44","2");
INSERT INTO role_has_permissions VALUES("45","2");
INSERT INTO role_has_permissions VALUES("46","2");
INSERT INTO role_has_permissions VALUES("47","2");
INSERT INTO role_has_permissions VALUES("48","2");
INSERT INTO role_has_permissions VALUES("49","2");
INSERT INTO role_has_permissions VALUES("50","2");
INSERT INTO role_has_permissions VALUES("51","2");
INSERT INTO role_has_permissions VALUES("52","2");
INSERT INTO role_has_permissions VALUES("53","2");
INSERT INTO role_has_permissions VALUES("54","2");
INSERT INTO role_has_permissions VALUES("55","2");
INSERT INTO role_has_permissions VALUES("56","2");
INSERT INTO role_has_permissions VALUES("57","2");
INSERT INTO role_has_permissions VALUES("58","2");
INSERT INTO role_has_permissions VALUES("59","2");
INSERT INTO role_has_permissions VALUES("60","2");
INSERT INTO role_has_permissions VALUES("61","2");
INSERT INTO role_has_permissions VALUES("62","2");
INSERT INTO role_has_permissions VALUES("63","2");
INSERT INTO role_has_permissions VALUES("64","2");
INSERT INTO role_has_permissions VALUES("65","2");
INSERT INTO role_has_permissions VALUES("66","2");
INSERT INTO role_has_permissions VALUES("67","2");
INSERT INTO role_has_permissions VALUES("68","2");
INSERT INTO role_has_permissions VALUES("69","2");
INSERT INTO role_has_permissions VALUES("70","2");
INSERT INTO role_has_permissions VALUES("71","2");
INSERT INTO role_has_permissions VALUES("72","2");
INSERT INTO role_has_permissions VALUES("73","2");
INSERT INTO role_has_permissions VALUES("74","2");
INSERT INTO role_has_permissions VALUES("75","2");
INSERT INTO role_has_permissions VALUES("76","2");
INSERT INTO role_has_permissions VALUES("77","2");
INSERT INTO role_has_permissions VALUES("78","2");
INSERT INTO role_has_permissions VALUES("79","2");
INSERT INTO role_has_permissions VALUES("80","2");
INSERT INTO role_has_permissions VALUES("81","2");
INSERT INTO role_has_permissions VALUES("82","2");
INSERT INTO role_has_permissions VALUES("83","2");
INSERT INTO role_has_permissions VALUES("84","2");
INSERT INTO role_has_permissions VALUES("85","2");
INSERT INTO role_has_permissions VALUES("86","2");
INSERT INTO role_has_permissions VALUES("87","2");
INSERT INTO role_has_permissions VALUES("88","2");
INSERT INTO role_has_permissions VALUES("89","2");
INSERT INTO role_has_permissions VALUES("90","2");
INSERT INTO role_has_permissions VALUES("91","2");
INSERT INTO role_has_permissions VALUES("92","2");
INSERT INTO role_has_permissions VALUES("93","2");
INSERT INTO role_has_permissions VALUES("94","2");
INSERT INTO role_has_permissions VALUES("95","2");
INSERT INTO role_has_permissions VALUES("96","2");
INSERT INTO role_has_permissions VALUES("97","2");
INSERT INTO role_has_permissions VALUES("98","2");
INSERT INTO role_has_permissions VALUES("99","2");
INSERT INTO role_has_permissions VALUES("100","2");
INSERT INTO role_has_permissions VALUES("101","2");
INSERT INTO role_has_permissions VALUES("102","2");
INSERT INTO role_has_permissions VALUES("103","2");
INSERT INTO role_has_permissions VALUES("104","2");
INSERT INTO role_has_permissions VALUES("105","2");
INSERT INTO role_has_permissions VALUES("106","2");
INSERT INTO role_has_permissions VALUES("107","2");
INSERT INTO role_has_permissions VALUES("4","4");
INSERT INTO role_has_permissions VALUES("6","4");
INSERT INTO role_has_permissions VALUES("7","4");
INSERT INTO role_has_permissions VALUES("12","4");
INSERT INTO role_has_permissions VALUES("13","4");
INSERT INTO role_has_permissions VALUES("14","4");
INSERT INTO role_has_permissions VALUES("16","4");
INSERT INTO role_has_permissions VALUES("17","4");
INSERT INTO role_has_permissions VALUES("18","4");
INSERT INTO role_has_permissions VALUES("24","4");
INSERT INTO role_has_permissions VALUES("25","4");
INSERT INTO role_has_permissions VALUES("26","4");
INSERT INTO role_has_permissions VALUES("28","4");
INSERT INTO role_has_permissions VALUES("29","4");
INSERT INTO role_has_permissions VALUES("30","4");
INSERT INTO role_has_permissions VALUES("32","4");
INSERT INTO role_has_permissions VALUES("33","4");
INSERT INTO role_has_permissions VALUES("34","4");
INSERT INTO role_has_permissions VALUES("38","4");
INSERT INTO role_has_permissions VALUES("39","4");
INSERT INTO role_has_permissions VALUES("55","4");
INSERT INTO role_has_permissions VALUES("56","4");
INSERT INTO role_has_permissions VALUES("57","4");
INSERT INTO role_has_permissions VALUES("82","4");
INSERT INTO role_has_permissions VALUES("84","4");
INSERT INTO role_has_permissions VALUES("92","4");
INSERT INTO role_has_permissions VALUES("93","4");
INSERT INTO role_has_permissions VALUES("94","4");
INSERT INTO role_has_permissions VALUES("95","4");
INSERT INTO role_has_permissions VALUES("98","4");
INSERT INTO role_has_permissions VALUES("104","4");
INSERT INTO role_has_permissions VALUES("106","4");
INSERT INTO role_has_permissions VALUES("8","6");
INSERT INTO role_has_permissions VALUES("12","6");
INSERT INTO role_has_permissions VALUES("55","6");



CREATE TABLE `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `guard_name` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO roles VALUES("1","Admin","admin can access all data...","web","1","2018-06-01 23:46:44","2018-06-02 23:13:05");
INSERT INTO roles VALUES("2","Owner","Owner of shop...","web","1","2018-10-22 02:38:13","2018-10-22 02:38:13");
INSERT INTO roles VALUES("4","staff","staff has specific acess...","web","1","2018-06-02 00:05:27","2018-06-02 00:05:27");
INSERT INTO roles VALUES("5","Customer","","web","1","2020-11-05 06:43:16","2020-11-15 00:24:15");
INSERT INTO roles VALUES("6","CA","Accounting","web","1","2025-04-19 16:22:05","2025-04-19 16:22:18");



CREATE TABLE `sales` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `cash_register_id` int(11) DEFAULT NULL,
  `customer_id` int(11) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `biller_id` int(11) DEFAULT NULL,
  `item` int(11) NOT NULL,
  `total_qty` double NOT NULL,
  `total_discount` double NOT NULL,
  `total_tax` double NOT NULL,
  `total_price` double NOT NULL,
  `grand_total` double NOT NULL,
  `order_tax_rate` double DEFAULT NULL,
  `order_tax` double DEFAULT NULL,
  `order_discount` double DEFAULT NULL,
  `coupon_id` int(11) DEFAULT NULL,
  `coupon_discount` double DEFAULT NULL,
  `shipping_cost` double DEFAULT NULL,
  `sale_status` int(11) NOT NULL,
  `payment_status` int(11) NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `paid_amount` double DEFAULT NULL,
  `sale_note` text DEFAULT NULL,
  `staff_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=496 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO sales VALUES("9","300325000000009","1","","3","1","1","12","43","0","468.55","4111.66","4111.66","0","0","0","","","0","1","4","","4111.66","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","SPONSORSHIP","2025-04-05 19:22:09","2025-05-02 17:10:10");
INSERT INTO sales VALUES("11","300325000000011","1","","5","1","1","5","23","0","215.18","1500","1500","0","0","0","","","0","1","4","","1500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-05 19:34:42","2025-05-02 15:30:11");
INSERT INTO sales VALUES("20","300325000000020","1","","7","1","1","1","1","0","214.29","2000","2000","0","0","0","","","0","1","4","","2000","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 15:15:17","2025-05-02 15:30:39");
INSERT INTO sales VALUES("21","300325000000021","1","","8","1","1","2","2","0","525","4900","4900","0","0","0","","","0","1","4","","4900","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 15:21:41","2025-05-02 15:31:50");
INSERT INTO sales VALUES("22","300325000000022","1","","10","1","1","2","2","0","259.33","1700","1700","0","0","0","","","0","1","4","","1700","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 15:28:58","2025-05-02 15:32:26");
INSERT INTO sales VALUES("23","300325000000023","1","","11","1","1","3","8","0","88.8","600","600","0","0","0","","","0","1","4","","600","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 15:42:18","2025-08-07 15:48:51");
INSERT INTO sales VALUES("24","300325000000024","1","","9","1","1","2","2","0","69.64","650","650","0","0","0","","","0","1","4","","650","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 16:17:08","2025-05-02 15:33:48");
INSERT INTO sales VALUES("25","300325000000025","1","","12","1","1","2","2","0","145.71","1360","1360","0","0","0","","","0","1","4","","1360","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 16:24:05","2025-05-02 15:34:10");
INSERT INTO sales VALUES("26","300325000000026","1","","13","1","1","1","1","0","21.43","200","200","0","0","0","","","0","1","4","","200","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 16:25:55","2025-05-02 15:34:46");
INSERT INTO sales VALUES("27","300325000000027","1","","14","1","1","5","15","0","598.49","5500","5500","0","0","0","","","0","1","4","","5500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 16:39:46","2025-05-02 15:35:08");
INSERT INTO sales VALUES("28","300325000000028","1","","15","1","1","7","23","0","464.46","3890","3890","0","0","0","","","0","1","4","","3890","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 16:46:54","2025-05-02 15:35:27");
INSERT INTO sales VALUES("29","300325000000029","1","","16","1","1","3","55","0","220.29","1700","1700","0","0","0","","","0","1","4","","1700","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 17:04:54","2025-09-12 17:43:45");
INSERT INTO sales VALUES("30","300325000000030","1","","17","1","1","1","1","0","37.5","350","350","0","0","0","","","0","1","4","","350","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 17:59:46","2025-05-02 15:36:11");
INSERT INTO sales VALUES("33","300325000000033","1","","19","1","1","3","47","0","270.5","2050","2050","0","0","0","","","0","1","4","","2050","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 18:25:44","2025-05-02 15:36:32");
INSERT INTO sales VALUES("35","300325000000035","1","","20","1","1","3","13","0","439.29","4100","4100","0","0","0","","","0","1","4","","4100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 18:32:25","2025-05-02 15:36:49");
INSERT INTO sales VALUES("36","300325000000036","1","","21","1","1","1","3","0","276.86","1815","1815","0","0","0","","","0","1","4","","1815","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-07 19:02:03","2025-05-02 15:37:09");
INSERT INTO sales VALUES("37","300325000000037","1","","22","1","1","7","24","0","646.31","5100","5100","0","0","0","","","0","1","4","","5100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","2 PIECE BROKEN, DIDUCTED IN FINAL BILL","2025-04-07 19:12:54","2025-05-02 15:38:02");
INSERT INTO sales VALUES("38","300325000000038","1","","1","1","1","1","1","0","128.57","1200","1200","0","0","0","","","0","1","4","","1200","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-08 12:32:34","2025-05-02 15:38:26");
INSERT INTO sales VALUES("39","300325000000039","1","","14","1","1","5","15","0","531","4850","4850","0","0","0","","","0","1","4","","4850","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-08 12:40:41","2025-05-02 15:38:50");
INSERT INTO sales VALUES("41","300325000000041","1","","24","1","1","6","6","0","1104.11","9500","9500","0","0","0","","","0","1","4","","9500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-08 18:08:12","2025-05-02 15:39:20");
INSERT INTO sales VALUES("42","300325000000042","1","","25","1","1","2","2","0","431.79","4030","4030","0","0","0","","","0","1","4","","4030","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-08 18:13:49","2025-05-02 17:28:45");
INSERT INTO sales VALUES("43","300325000000043","1","","26","1","1","3","4","0","80.36","750","750","0","0","0","","","0","1","4","","750","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-08 19:07:32","2025-05-02 15:39:53");
INSERT INTO sales VALUES("44","300325000000044","1","","27","1","1","1","1","0","53.57","500","500","0","0","0","","","0","1","4","","500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-09 14:03:55","2025-05-02 15:40:09");
INSERT INTO sales VALUES("45","300325000000045","1","","23","1","1","1","1","0","160.71","1500","1500","0","0","0","","","0","1","4","","1500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-09 14:05:56","2025-05-02 15:40:32");
INSERT INTO sales VALUES("46","300325000000046","1","","4","1","1","3","3","0","332.15","3100","3100","0","0","0","","","0","1","4","","3100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-10 12:39:56","2025-05-02 15:40:52");
INSERT INTO sales VALUES("47","300325000000047","1","","28","1","1","1","1","0","214.29","2000","2000","0","0","0","","","0","1","4","","2000","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-10 16:28:02","2025-05-02 15:41:15");
INSERT INTO sales VALUES("49","300325000000049","1","","29","1","1","10","41","0","464.32","3770","3770","0","0","0","","","0","1","4","","3770","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-11 18:43:34","2025-05-02 15:41:40");
INSERT INTO sales VALUES("55","300325000000055","1","","30","1","1","1","1","0","428.57","4000","4000","0","0","0","","","0","1","4","","4000","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-16 12:54:10","2025-05-02 15:42:01");
INSERT INTO sales VALUES("59","300325000000059","1","","31","1","1","6","24","0","133.05","1140","1140","0","0","0","","","0","1","4","","1140","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-17 19:39:59","2025-05-02 15:42:17");
INSERT INTO sales VALUES("63","300325000000063","1","","33","1","1","3","25","0","293.57","2740","2740","0","0","0","","","0","1","4","","2740","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:25:14","2025-05-02 15:42:32");
INSERT INTO sales VALUES("64","300325000000064","1","","34","1","1","1","7","0","262.5","2450","2450","0","0","0","","","0","1","4","","2450","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:28:40","2025-05-02 15:42:50");
INSERT INTO sales VALUES("66","300325000000066","1","","36","1","1","2","2","0","192.86","1800","1800","0","0","0","","","0","1","4","","1800","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:31:58","2025-05-02 15:43:09");
INSERT INTO sales VALUES("67","300325000000067","1","","5","1","1","3","3","0","122.04","800","800","0","0","0","","","0","1","4","","800","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:33:47","2025-05-02 15:43:25");
INSERT INTO sales VALUES("68","300325000000068","1","","37","1","1","1","1","0","6.43","60","60","0","0","0","","","0","1","4","","60","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:36:31","2025-05-02 15:43:43");
INSERT INTO sales VALUES("69","300325000000069","1","","21","1","1","1","1","0","37.5","350","350","0","0","0","","","0","1","4","","350","","","2025-04-18 18:39:33","2025-04-25 15:56:50");
INSERT INTO sales VALUES("70","300325000000070","1","","37","1","1","1","1","0","6.43","60","60","","0","0","","","0","1","4","","60","","","2025-04-18 18:40:52","2025-04-18 18:40:52");
INSERT INTO sales VALUES("71","300325000000071","1","","37","1","1","1","1","0","10.71","100","100","0","0","0","","","0","1","4","","100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:41:49","2025-05-02 15:43:59");
INSERT INTO sales VALUES("72","300325000000072","1","","39","1","1","1","1","0","96.43","900","900","0","0","0","","","0","1","4","","900","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:43:48","2025-05-02 15:44:21");
INSERT INTO sales VALUES("73","300325000000073","1","","40","1","1","1","2","0","21.43","200","200","0","0","0","","","0","1","4","","200","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:46:23","2025-05-02 15:48:06");
INSERT INTO sales VALUES("74","300325000000074","1","","37","1","1","1","2","0","10.71","100","100","0","0","0","","","0","1","4","","100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:50:00","2025-05-02 15:48:26");
INSERT INTO sales VALUES("75","300325000000075","1","","37","1","1","1","1","0","6.43","60","60","0","0","0","","","0","1","4","","60","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:50:32","2025-05-02 15:48:43");
INSERT INTO sales VALUES("76","300325000000076","1","","41","1","1","1","2","0","21.43","200","200","0","0","0","","","0","1","4","","200","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-18 18:52:02","2025-05-02 15:49:07");
INSERT INTO sales VALUES("77","300325000000077","32","","42","1","1","2","2","0","283.93","2650","2650","0","0","0","","","0","1","4","","2650","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-19 14:10:46","2025-05-02 15:49:21");
INSERT INTO sales VALUES("80","300325000000080","1","","43","1","1","3","231","0","3066.39","28090","28090","0","0","0","","","0","1","4","","28090","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","JK INDIA","2025-04-24 11:46:31","2025-05-02 15:50:07");
INSERT INTO sales VALUES("81","300325000000081","30","","45","1","1","1","1","0","26.79","250","250","0","0","0","","","0","1","4","","250","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-24 11:52:09","2025-05-02 15:50:36");
INSERT INTO sales VALUES("82","300325000000082","30","","44","1","1","2","2","0","332.14","3100","3100","0","0","0","","","0","1","4","","3100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-24 11:57:27","2025-05-02 15:50:51");
INSERT INTO sales VALUES("83","300325000000083","30","","47","1","1","1","1","0","321.43","3000","3000","0","0","0","","","0","1","4","","3000","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-24 11:59:50","2025-05-02 15:51:08");
INSERT INTO sales VALUES("84","300325000000084","30","","48","1","1","1","1","0","171.43","1600","1600","0","0","0","","","0","1","4","","1600","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-24 12:01:34","2025-05-02 15:51:24");
INSERT INTO sales VALUES("85","300325000000085","30","","37","1","1","1","1","0","5.36","50","50","0","0","0","","","0","1","4","","50","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-24 12:02:49","2025-05-02 15:51:39");
INSERT INTO sales VALUES("86","300325000000086","30","","49","1","1","1","1","0","42.86","400","400","0","0","0","","","0","1","4","","400","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-25 12:07:55","2025-05-02 15:51:52");
INSERT INTO sales VALUES("87","300325000000087","30","","32","1","1","1","12","0","366.1","2400","2400","0","0","0","","","0","1","4","","2400","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-25 12:46:17","2025-05-02 15:52:05");
INSERT INTO sales VALUES("88","300325000000088","1","","50","1","1","8","66","0","1049.18","9500","9500","0","0","0","","","0","1","4","","9500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","JK INDIA UPI","2025-04-25 15:32:06","2025-05-02 15:52:51");
INSERT INTO sales VALUES("90","300325000000090","32","","35","1","1","3","38","0","659.07","6151.32","6151.32","0","0","0","","","0","1","4","","6151.32","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","SPONSORSHIP","2025-04-25 18:13:27","2025-05-02 15:53:24");
INSERT INTO sales VALUES("91","300325000000091","32","","51","1","1","3","5","0","274.58","1800","1800","0","0","0","","","0","1","4","","1800","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","CASH SHOP 25/04/2025","2025-04-25 19:27:31","2025-05-02 15:53:57");
INSERT INTO sales VALUES("92","300325000000092","32","","52","1","1","3","4","0","98.57","920","920","0","0","0","","","0","1","4","","920","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","JK INDIA HDFC","2025-04-25 19:45:07","2025-05-02 15:54:32");
INSERT INTO sales VALUES("99","300325000000099","32","","56","1","1","1","1","0","150","1400","1400","0","0","0","","","0","1","4","","1400","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","HDFC","2025-04-26 18:08:00","2025-05-02 15:55:07");
INSERT INTO sales VALUES("100","300325000000100","30","","55","1","1","6","6","0","309.27","2700","2700","0","0","0","","","0","1","4","","2700","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","700 HDFC, 2000 Shop Cash","2025-04-26 18:12:07","2025-05-02 15:55:43");
INSERT INTO sales VALUES("101","300325000000101","32","","54","1","1","5","7","0","366.09","2400","2400","0","0","0","","","0","1","4","","2400","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","2200 shop
200 HDFC","2025-04-26 20:08:18","2025-05-02 15:56:15");
INSERT INTO sales VALUES("102","300325000000102","30","","53","1","1","2","2","0","228.81","1500","1500","0","0","0","","","0","1","4","","1500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","HDFC (DIP)","2025-04-28 11:38:16","2025-05-02 15:56:48");
INSERT INTO sales VALUES("103","300325000000103","30","","37","1","1","1","3","0","32.14","300","300","0","0","0","","","0","1","4","","300","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","200 SHOP CASH
100 HDFC (DIP)","2025-04-28 11:40:14","2025-05-02 15:57:22");
INSERT INTO sales VALUES("104","300325000000104","1","","6","1","1","7","18","0","810","6810","6810","0","0","0","","","0","1","4","","6810","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","Transferred to JKindia","2025-04-28 17:42:58","2025-05-02 15:57:54");
INSERT INTO sales VALUES("105","300325000000105","1","","18","1","1","6","20","0","501.22","4000","4000","0","0","0","","","0","1","4","","4000","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","2000 - Transferred to Jk India, 2000 - Cash to Dhaval","2025-04-28 17:44:36","2025-10-11 16:36:19");
INSERT INTO sales VALUES("106","300325000000106","30","","58","1","1","6","23","0","468.62","4200","4200","0","0","0","","","0","1","4","","4200","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","2500 Cash shop 
700 HDFC
1000 HDFC","2025-04-29 13:34:19","2025-06-06 14:01:11");
INSERT INTO sales VALUES("107","300325000000107","1","","57","1","1","4","4","0","804.11","6700","6700","0","0","0","","","0","1","4","","6700","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-30 12:42:01","2025-04-30 12:51:04");
INSERT INTO sales VALUES("108","300325000000108","30","","59","1","1","3","12","0","116.29","810","810","0","0","0","","","0","1","4","","810","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","HDFC","2025-04-30 13:01:53","2025-05-02 15:59:32");
INSERT INTO sales VALUES("109","300325000000109","30","","60","1","1","1","1","0","12.86","120","120","0","0","0","","","0","1","4","","120","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","Cash shop","2025-04-30 13:11:42","2025-05-02 15:59:49");
INSERT INTO sales VALUES("111","300325000000111","1","","14","1","1","4","4","0","579.66","3800","3800","0","0","","","","","1","4","","3800","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","CASH SHOP 30/04/2025","2025-04-30 18:04:50","2025-04-30 18:04:50");
INSERT INTO sales VALUES("112","300325000000112","1","","61","1","1","3","9","0","192.2","1260","1260","0","0","0","","","0","1","4","","1260","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","JK INDIA HDFC 30/03/2025","2025-04-30 18:19:25","2025-04-30 18:20:48");
INSERT INTO sales VALUES("113","300325000000113","29","","36","1","1","1","60","0","288.64","2694","2694","0","0","0","","","0","1","4","","2694","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","SPONSORSHIP","2025-04-30 19:44:09","2025-05-02 17:33:15");
INSERT INTO sales VALUES("114","300325000000114","1","","40","1","1","2","2","0","17.14","160","160","0","0","","","","","1","4","","160","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-04-30 19:46:09","2025-05-01 12:16:38");
INSERT INTO sales VALUES("116","300325000000116","1","","62","1","1","1","4","0","23.57","220","220","0","0","0","","","0","1","4","","220","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","To JKINDIA HDFC","2025-05-01 15:52:33","2025-05-30 18:14:27");
INSERT INTO sales VALUES("117","300325000000117","1","","63","1","1","6","30","0","427.12","2800","2800","0","0","","","","","1","4","","2800","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","To SHOP cash payment","2025-05-01 16:27:29","2025-05-01 16:27:29");
INSERT INTO sales VALUES("118","300325000000118","1","","64","1","1","4","4","0","141.88","930","930","0","0","","","","","1","4","","930","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","To SHOP cash","2025-05-01 19:10:31","2025-05-01 19:10:31");
INSERT INTO sales VALUES("121","300325000000121","32","","53","1","1","1","1","0","37.5","350","350","0","0","0","","","0","1","4","","350","","SHOP CASH","2025-05-05 18:02:51","2025-05-10 16:21:14");
INSERT INTO sales VALUES("123","300325000000123","32","","66","1","1","5","8","0","246.93","2220","2220","0","0","0","","","0","1","4","","2220","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","SHOP CASH","2025-05-05 18:32:12","2025-05-10 11:06:32");
INSERT INTO sales VALUES("124","300325000000124","32","","37","1","1","1","1","0","6.43","60","60","0","0","0","","","0","1","4","","60","1. Our responsibility ceases when the goods leave our Shop.

2. Goods once sold will not be taken back.

3. All disputes are subject to Bardoli jurisdiction only.","shop cash","2025-05-08 11:59:50","2025-05-10 11:04:55");
INSERT INTO sales VALUES("125","300325000000125","32","","68","1","1","5","5","0","432.74","3700","3700","0","0","0","","","0","1","4","","3700","1. Our responsibility ceases when the goods leave our Shop.

2. Goods once sold will not be taken back.

3. All disputes are subject to Bardoli jurisdiction only.","2200 shop cash 
1500 HDFC","2025-05-08 12:19:12","2025-05-31 19:53:59");
INSERT INTO sales VALUES("126","300325000000126","32","","69","1","1","1","1","0","10.71","100","100","0","0","0","","","0","1","4","","100","","100 shop cash","2025-05-10 10:32:01","2025-05-10 11:02:37");
INSERT INTO sales VALUES("131","300325000000131","1","","64","1","1","2","4","0","16.07","150","150","0","0","","","","","1","4","","150","","","2025-05-10 14:53:54","2025-05-10 16:18:08");
INSERT INTO sales VALUES("132","300325000000132","1","","47","1","1","1","1","0","857.14","8000","8000","0","0","","","","","1","2","","5000","","","2025-05-10 14:58:00","2025-05-10 16:13:43");
INSERT INTO sales VALUES("133","300325000000133","1","","71","1","1","2","2","0","233.68","2181","2181","0","0","","","","","1","1","","","","","2025-05-10 15:04:21","2025-05-10 15:04:21");
INSERT INTO sales VALUES("134","300325000000134","1","","67","1","1","6","6","0","305.1","2000","2000","","0","0","","","0","1","4","","2000","","","2025-05-10 15:14:27","2025-05-10 15:20:54");
INSERT INTO sales VALUES("135","300325000000135","1","","14","1","1","4","4","0","477.42","4350","4350","0","0","0","","","0","1","4","","4350","","TO SHOP CASH","2025-05-10 16:12:29","2025-05-17 16:54:05");
INSERT INTO sales VALUES("136","300325000000136","1","","65","1","1","2","2","0","32.15","300","300","","0","0","","","0","1","4","","300","","","2025-05-10 16:14:16","2025-06-30 19:25:18");
INSERT INTO sales VALUES("137","300325000000137","1","","1","1","1","1","1","0","208.93","1950","1950","0","0","","","","","1","4","","1950","","","2025-05-10 16:34:26","2025-05-10 16:34:26");
INSERT INTO sales VALUES("138","300325000000138","32","","73","1","1","1","1","0","37.5","350","350","0","0","","","","","1","4","","350","","250 HDFC
100 SHOP CASH","2025-05-12 11:42:57","2025-05-29 18:14:19");
INSERT INTO sales VALUES("139","300325000000139","32","","72","1","1","2","2","0","310.71","2900","2900","0","0","0","","","0","1","4","","2900","","2900 HDFC
payment manage in money transfer, do not change bank account in payment","2025-05-12 11:52:52","2025-05-31 19:55:14");
INSERT INTO sales VALUES("140","300325000000140","32","","74","1","1","1","1","0","133.93","1250","1250","0","0","","","","","1","4","","1250","","1250 HDFC","2025-05-12 11:57:32","2025-05-12 11:57:32");
INSERT INTO sales VALUES("141","300325000000141","32","","37","1","1","1","1","0","10.71","100","100","0","0","","","","","1","4","","100","","100 SHOP CASH","2025-05-12 11:58:45","2025-05-12 11:58:45");
INSERT INTO sales VALUES("142","300325000000142","32","","37","1","1","1","1","0","10.71","100","100","0","0","","","","","1","4","","100","","100 SHOP","2025-05-14 16:27:25","2025-05-14 16:27:25");
INSERT INTO sales VALUES("143","300325000000143","32","","37","1","1","1","1","0","10.71","100","100","0","0","","","","","1","4","","100","","100 shop cash","2025-05-14 16:28:51","2025-05-14 16:28:51");
INSERT INTO sales VALUES("148","300325000000148","1","","76","1","1","7","27","0","229.18","1550","1550","","0","0","","","0","1","4","","1550","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","TO HDFC","2025-05-17 20:45:35","2025-05-17 20:45:35");
INSERT INTO sales VALUES("149","300325000000149","1","","14","1","1","4","4","0","564.4","3700","3700","0","0","","","","","1","4","","3700","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","3500 CASH
200 HDFC","2025-05-17 20:47:39","2025-05-20 22:19:22");
INSERT INTO sales VALUES("150","300325000000150","1","","72","1","1","4","4","0","686.44","4500","4500","0","0","","","","","1","4","","4500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","4500 HDFC BHARAT PAY","2025-05-17 20:52:44","2025-05-17 20:52:44");
INSERT INTO sales VALUES("151","300325000000151","1","","34","1","1","5","5","0","301.27","2600","2600","0","0","","","","","1","4","","2600","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","CASH SHOP","2025-05-17 20:57:49","2025-05-17 20:57:49");
INSERT INTO sales VALUES("152","300325000000152","1","","64","1","1","3","4","0","239.53","1600","1600","0","0","","","","","1","4","","1600","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","1520 - CASH
80 - HDFC","2025-05-17 21:00:00","2025-05-17 21:01:16");
INSERT INTO sales VALUES("153","300325000000153","1","","64","1","1","2","2","0","37.5","350","350","0","0","","","","","1","4","","350","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-05-17 21:04:15","2025-05-17 21:04:15");
INSERT INTO sales VALUES("154","300325000000154","32","","37","1","1","1","1","0","6.43","60","60","0","0","","","","","1","4","","60","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","60 shop cash","2025-05-19 11:55:51","2025-05-19 11:55:51");
INSERT INTO sales VALUES("155","300325000000155","32","","75","1","1","8","51","0","1140.22","7676","7676","","0","0","","","0","1","4","","7676","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","7676 shop cash","2025-05-19 12:04:03","2025-05-19 12:04:03");
INSERT INTO sales VALUES("156","300325000000156","32","","77","1","1","7","33","0","402.25","3500","3500","0","0","","","","","1","4","","3500","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","1110 HDFC
500 ADVANCE
1890 SHOP CASH","2025-05-19 15:19:14","2025-05-26 18:47:14");
INSERT INTO sales VALUES("157","300325000000157","32","","78","1","1","2","2","0","77.14","720","720","0","0","","","","","1","4","","720","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","720 HDFC","2025-05-20 12:56:39","2025-05-20 12:56:39");
INSERT INTO sales VALUES("158","300325000000158","32","","21","1","1","1","1","0","728.57","6800","6800","0","0","","","","","1","4","","6800","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","1800 HDFC
5000 SHOP CASH","2025-05-20 19:42:26","2025-05-26 18:48:15");
INSERT INTO sales VALUES("159","300325000000159","30","","79","1","1","1","1","0","375","3500","3500","0","0","","","","","1","4","","3500","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","3500 HDFC","2025-05-22 12:35:12","2025-05-22 12:35:12");
INSERT INTO sales VALUES("160","300325000000160","30","","34","1","1","8","33","0","1045.09","9000","9000","0","0","","","","","1","4","","9000","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","Cash","2025-05-22 12:49:36","2025-05-22 12:49:36");
INSERT INTO sales VALUES("162","300325000000162","30","","37","1","1","1","1","0","53.57","500","500","0","0","","","","","1","4","","500","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","Cash 500","2025-05-22 18:43:06","2025-05-22 18:43:06");
INSERT INTO sales VALUES("163","300325000000163","32","","56","1","1","1","1","0","10.71","100","100","0","0","","","","","1","4","","100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","100 SHOP CASH","2025-05-22 19:36:58","2025-05-22 19:36:58");
INSERT INTO sales VALUES("165","300325000000165","32","","80","1","1","4","4","0","640.67","4200","4200","0","0","0","","","0","1","4","","4200","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","4000 SHOP CASH
200 HDFC","2025-05-22 19:59:17","2025-05-24 17:40:45");
INSERT INTO sales VALUES("167","300325000000167","30","","79","1","1","1","1","0","91.07","850","850","0","0","","","","","1","4","","850","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","","2025-05-24 17:38:08","2025-05-24 17:38:08");
INSERT INTO sales VALUES("169","300325000000169","30","","14","1","1","4","4","0","579.65","3800","3800","","0","0","","","0","1","4","","3800","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","","2025-05-24 17:55:14","2025-05-24 17:55:14");
INSERT INTO sales VALUES("170","300325000000170","30","","31","1","1","8","16","0","378.45","2600","2600","","0","0","","","0","1","4","","2600","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","","2025-05-24 17:55:55","2025-05-24 17:55:55");
INSERT INTO sales VALUES("171","300325000000171","1","","79","1","1","12","72","0","1400.57","12000","12000","0","0","0","","","0","1","4","","12000","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","","2025-05-26 18:51:42","2025-06-14 19:38:08");
INSERT INTO sales VALUES("172","300325000000172","32","","37","1","1","1","1","0","10.71","100","100","0","0","","","","","1","4","","100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","100 SHOP CASH","2025-05-27 14:36:49","2025-05-27 14:36:49");
INSERT INTO sales VALUES("173","300325000000173","32","","82","1","1","1","1","0","225","2100","2100","0","0","","","","","1","4","","2100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","2000 SHOP CASH
100 HDFC","2025-05-27 14:40:59","2025-05-29 16:59:34");
INSERT INTO sales VALUES("174","300325000000174","30","","50","1","1","5","26","0","708.41","6400","6400","0","0","","","","","1","4","","6400","1.⁠ ⁠Our responsibility ceases when the goods leave our Shop.
2.⁠ ⁠Goods once sold will not be taken back.
3.⁠ ⁠All disputes are subject to Bardoli jurisdiction only.","6400 HDFC","2025-05-28 18:16:00","2025-05-28 18:16:00");
INSERT INTO sales VALUES("175","300325000000175","32","","83","1","1","4","4","0","501.12","4550","4550","0","0","","","","","1","4","","4550","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","1000 HDFC ADVANCE","2025-05-28 19:55:55","2025-05-31 17:24:33");
INSERT INTO sales VALUES("176","300325000000176","30","","84","1","1","3","11","0","332.14","3100","3100","0","0","0","","","0","1","4","","3100","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","3100 SHOP CASH","2025-05-29 17:50:41","2025-05-30 10:49:15");
INSERT INTO sales VALUES("179","300325000000179","32","","25","1","1","1","1","0","32.14","300","300","0","0","","","","","1","4","","300","1. Our responsibility ceases when the goods leave our Shop.
2. Goods once sold will not be taken back.
3. All disputes are subject to Bardoli jurisdiction only.","300 HDFC","2025-05-30 13:35:58","2025-05-30 13:35:58");
INSERT INTO sales VALUES("181","300325000000181","32","","37","1","1","1","1","0","6.43","60","60","0","0","","","","","1","4","","60","","60 SHOP CASH","2025-05-31 10:26:02","2025-05-31 10:26:02");
INSERT INTO sales VALUES("182","300325000000182","32","","21","1","1","1","14","0","75","700","700","0","0","","","","","1","4","","700","","700 SHOP CASH","2025-05-31 10:37:39","2025-05-31 10:37:39");
INSERT INTO sales VALUES("183","300325000000183","32","","68","1","1","1","1","0","25.93","170","170","0","0","","","","","1","4","","170","","170 HDFC","2025-05-31 10:40:09","2025-05-31 10:40:09");
INSERT INTO sales VALUES("184","300325000000184","32","","3","1","1","2","2","0","50.36","470","470","0","0","","","","","1","4","","470","","470 HDFC","2025-05-31 10:45:10","2025-05-31 10:45:10");
INSERT INTO sales VALUES("185","300325000000185","32","","51","1","1","3","3","0","62.55","410","410","0","0","","","","","1","4","","410","","410 HDFC","2025-05-31 12:31:45","2025-05-31 12:31:45");
INSERT INTO sales VALUES("186","300325000000186","32","","85","1","1","1","1","0","37.5","350","350","0","0","0","","","0","1","4","","350","","350 SHOP CASH","2025-05-31 16:00:58","2025-05-31 16:16:15");
INSERT INTO sales VALUES("187","300325000000187","1","","86","1","1","10","33","0","666.29","5600","5600","0","0","","","","","1","4","","5600","","4600 CASH SHOP","2025-05-31 20:00:05","2025-05-31 20:00:42");
INSERT INTO sales VALUES("188","300325000000188","1","","87","1","1","5","5","0","324.32","2900","2900","0","0","","","","","1","2","","0","","","2025-05-31 20:34:46","2025-05-31 20:34:46");
INSERT INTO sales VALUES("189","300325000000189","1","","3","1","1","12","38","0","616.43","5300","5300","0","0","0","","","0","1","4","","5300","","","2025-05-31 20:44:55","2025-06-12 16:09:45");
INSERT INTO sales VALUES("190","300325000000190","32","","88","1","1","2","2","0","1017.86","9500","9500","0","0","","","","","1","4","","9500","","9500 HDFC","2025-06-03 19:28:09","2025-06-03 19:28:09");
INSERT INTO sales VALUES("191","300325000000191","1","","89","1","1","9","34","0","1307.14","12200","12200","0","0","","","","","1","4","","12200","","400 CASH
11800 HDFC","2025-06-04 19:07:55","2025-06-04 19:08:24");
INSERT INTO sales VALUES("192","300325000000192","1","","90","1","1","3","3","0","49.28","460","460","0","0","","","","","1","4","","460","","CASH","2025-06-04 19:11:51","2025-06-04 19:11:51");
INSERT INTO sales VALUES("193","300325000000193","1","","40","1","1","2","3","0","48.22","450","450","0","0","","","","","1","4","","450","","HDFC","2025-06-04 19:13:23","2025-06-04 19:13:23");
INSERT INTO sales VALUES("194","300325000000194","1","","91","1","1","5","5","0","594.92","3900","3900","0","0","","","","","1","4","","3900","","500 CASH","2025-06-04 19:21:11","2025-06-07 13:26:59");
INSERT INTO sales VALUES("195","300325000000195","1","","90","1","1","6","6","0","1003.05","9150","9150","0","0","0","","","0","1","4","","9150","","","2025-06-04 19:25:13","2025-06-06 13:13:43");
INSERT INTO sales VALUES("196","300325000000196","1","","77","1","1","5","5","0","123.04","1000","1000","0","0","","","","","1","4","","1000","","100 CASH ADVANCE","2025-06-04 19:31:10","2025-06-14 19:36:05");
INSERT INTO sales VALUES("197","300325000000197","1","","77","1","1","1","1","0","214.29","2000","2000","0","0","","","","","1","4","","2000","","1350 CASH
650 HDFC","2025-06-04 19:46:53","2025-06-06 12:36:54");
INSERT INTO sales VALUES("198","300325000000198","32","","27","1","1","2","2","0","58.93","550","550","","0","0","","","0","1","2","","0","","","2025-06-04 20:12:43","2025-06-04 20:12:43");
INSERT INTO sales VALUES("199","300325000000199","32","","81","1","1","7","30","0","1007.65","6820","6820","","0","0","","","0","1","4","","6820","","","2025-06-04 20:14:16","2025-06-04 20:14:16");
INSERT INTO sales VALUES("201","300325000000201","30","","21","1","1","3","3","0","428.57","4000","4000","0","0","","","","","1","4","","4000","","","2025-06-05 13:16:08","2025-06-10 18:41:50");
INSERT INTO sales VALUES("202","300325000000202","1","","92","1","1","8","33","0","951.94","8300","8300","0","0","","","","","1","4","","8300","","HDFC","2025-06-07 13:50:23","2025-06-07 13:50:23");
INSERT INTO sales VALUES("203","300325000000203","1","","1","1","1","2","6","0","58.93","550","550","0","0","0","","","0","1","4","","550","","","2025-06-07 14:23:17","2025-06-07 19:24:59");
INSERT INTO sales VALUES("204","300325000000204","1","","40","1","1","2","3","0","15.25","100","100","0","0","","","","","1","4","","100","","","2025-06-07 14:26:23","2025-06-07 14:26:23");
INSERT INTO sales VALUES("205","300325000000205","1","","93","1","1","2","2","0","58.93","550","550","0","0","","","","","1","4","","550","","","2025-06-07 14:28:02","2025-06-07 14:28:02");
INSERT INTO sales VALUES("206","300325000000206","1","","72","1","1","4","4","0","490.4","4450","4450","0","0","","","","","1","4","","4450","","","2025-06-07 14:31:55","2025-06-07 14:31:55");
INSERT INTO sales VALUES("207","300325000000207","1","","18","1","1","6","15","0","529.45","4200","4200","0","0","","","","","1","4","","4200","","","2025-06-07 14:40:12","2025-10-11 16:35:29");
INSERT INTO sales VALUES("208","300325000000208","32","","3","1","1","1","1","0","139.29","1300","1300","0","0","","","","","1","4","","1300","","1300 HDFC","2025-06-09 15:18:23","2025-06-09 15:18:23");
INSERT INTO sales VALUES("209","300325000000209","29","","1","1","1","1","1","0","187.5","1750","1750","0","0","0","","","0","1","2","","0","","","2025-06-09 20:17:54","2025-06-11 22:53:45");
INSERT INTO sales VALUES("210","300325000000210","32","","85","1","1","1","1","0","6.43","60","60","0","0","","","","","1","4","","60","","","2025-06-10 10:34:33","2025-06-10 10:34:33");
INSERT INTO sales VALUES("211","300325000000211","32","","83","1","1","9","9","0","686.81","4800","4800","0","0","0","","","0","1","4","","4800","","","2025-06-12 11:57:30","2025-06-14 19:23:59");
INSERT INTO sales VALUES("213","300325000000213","32","","3","1","1","5","5","0","616.35","4100","4100","0","0","0","","","0","1","4","","4100","","","2025-06-12 16:06:23","2025-06-12 16:10:06");
INSERT INTO sales VALUES("214","300325000000214","1","","96","1","1","2","2","0","696.43","6500","6500","0","0","","","","","1","4","","6500","","","2025-06-12 18:26:29","2025-06-12 18:26:29");
INSERT INTO sales VALUES("215","300325000000215","1","","97","1","1","3","9","0","198.31","1300","1300","0","0","0","","","0","1","4","","1300","","","2025-06-12 18:32:03","2025-06-12 18:43:24");
INSERT INTO sales VALUES("216","300325000000216","1","","98","1","1","4","4","0","276.94","2500","2500","0","0","","","","","1","4","","2500","","","2025-06-12 18:36:08","2025-06-12 18:36:08");
INSERT INTO sales VALUES("217","300325000000217","1","","95","1","1","2","9","0","267.86","2500","2500","0","0","","","","","1","4","","2500","","","2025-06-12 18:37:28","2025-06-12 18:37:28");
INSERT INTO sales VALUES("218","300325000000218","30","","99","1","1","1","1","0","208.93","1950","1950","0","0","","","","","1","4","","1950","","","2025-06-12 19:13:16","2025-06-12 19:13:16");
INSERT INTO sales VALUES("219","300325000000219","30","","100","1","1","1","1","0","910.71","8500","8500","0","0","","","","","1","4","","8500","","","2025-06-14 13:28:07","2025-12-04 18:20:51");
INSERT INTO sales VALUES("220","300325000000220","30","","101","1","1","9","54","0","924.8","8000","8000","0","0","","","","","1","4","","8000","","","2025-06-14 13:40:09","2025-06-14 13:40:09");
INSERT INTO sales VALUES("221","300325000000221","30","","102","1","1","5","5","0","457.62","3000","3000","0","0","","","","","1","4","","3000","","","2025-06-14 13:44:55","2025-06-14 18:53:15");
INSERT INTO sales VALUES("222","300325000000222","30","","75","1","1","2","2","0","305.09","2000","2000","0","0","0","","","0","1","4","","2000","","","2025-06-14 13:48:16","2025-08-08 18:23:27");
INSERT INTO sales VALUES("223","300325000000223","30","","103","1","1","1","1","0","310.71","2900","2900","0","0","","","","","1","4","","2900","","","2025-06-14 13:50:12","2025-06-14 13:51:51");
INSERT INTO sales VALUES("224","300325000000224","32","","3","1","1","1","1","0","37.5","350","350","0","0","0","","","0","1","4","","350","","","2025-06-17 16:22:46","2025-06-17 16:24:24");
INSERT INTO sales VALUES("227","300325000000227","32","","55","1","1","5","6","0","277.58","2400","2400","0","0","","","","","1","4","","2400","","","2025-06-21 12:43:15","2025-06-21 12:46:02");
INSERT INTO sales VALUES("228","300325000000228","32","","105","1","1","2","2","0","321.43","3000","3000","0","0","","","","","1","4","","3000","","","2025-06-21 16:33:10","2025-06-21 16:33:10");
INSERT INTO sales VALUES("229","300325000000229","30","","106","1","1","5","5","0","610.18","4000","4000","0","0","","","","","1","4","","4000","","","2025-06-21 18:15:02","2025-06-21 18:15:33");
INSERT INTO sales VALUES("230","300325000000230","30","","107","1","1","1","1","0","26.79","250","250","0","0","","","","","1","4","","250","","","2025-06-21 18:17:30","2025-06-21 18:18:21");
INSERT INTO sales VALUES("231","300325000000231","30","","108","1","1","5","5","0","590.37","3900","3900","0","0","0","","","0","1","4","","3900","","","2025-06-21 18:24:36","2025-06-23 16:01:30");
INSERT INTO sales VALUES("232","300325000000232","30","","109","1","1","4","4","0","493.5","4500","4500","0","0","","","","","1","4","","4500","","","2025-06-28 17:03:28","2025-06-28 17:03:28");
INSERT INTO sales VALUES("233","300325000000233","30","","110","1","1","7","7","0","618.33","5500","5500","0","0","","","","","1","4","","5500","","","2025-06-28 17:09:26","2025-06-28 17:10:09");
INSERT INTO sales VALUES("234","300325000000234","1","","41","1","1","1","1","0","214.29","2000","2000","0","0","","","","","1","4","","2000","","","2025-06-30 19:11:30","2025-06-30 19:11:30");
INSERT INTO sales VALUES("235","300325000000235","32","","75","1","1","2","2","0","139.29","1300","1300","0","0","","","","","1","4","","1300","","","2025-07-01 12:09:26","2025-07-01 12:09:26");
INSERT INTO sales VALUES("236","300325000000236","32","","60","1","1","1","1","0","9.64","90","90","0","0","","","","","1","4","","90","","","2025-07-01 13:51:55","2025-07-01 13:51:55");
INSERT INTO sales VALUES("237","300325000000237","32","","111","1","1","1","1","0","91.07","850","850","0","0","","","","","1","4","","850","","","2025-07-01 14:56:04","2025-07-01 14:56:04");
INSERT INTO sales VALUES("238","300325000000238","30","","112","1","1","7","38","0","1674.19","15130","15130","0","0","0","","","0","1","4","","15130","","","2025-07-04 21:58:05","2025-07-08 14:13:37");
INSERT INTO sales VALUES("239","300325000000239","32","","113","1","1","6","6","0","502.57","4500","4500","0","0","0","","","0","1","4","","4500","","","2025-07-05 18:44:32","2025-07-05 18:48:30");
INSERT INTO sales VALUES("240","300325000000240","32","","55","1","1","7","7","0","377.73","3250","3250","0","0","","","","","1","4","","3250","","","2025-07-05 18:51:30","2025-07-05 18:51:52");
INSERT INTO sales VALUES("241","300325000000241","32","","114","1","1","8","18","0","442.37","2900","2900","0","0","","","","","1","4","","2900","","","2025-07-05 18:54:19","2025-07-05 18:54:19");
INSERT INTO sales VALUES("242","300325000000242","30","","115","1","1","6","29","0","251.67","2315","2315","0","0","0","","","0","1","4","","2315","","","2025-07-05 19:38:24","2025-07-05 20:01:20");
INSERT INTO sales VALUES("243","300325000000243","32","","3","1","1","1","1","0","139.29","1300","1300","0","0","","","","","1","4","","1300","","","2025-07-09 17:24:45","2025-07-09 17:24:45");
INSERT INTO sales VALUES("244","300325000000244","30","","17","1","1","2","2","0","69.65","650","650","0","0","","","","","1","4","","650","","","2025-07-11 15:33:55","2025-07-11 15:33:55");
INSERT INTO sales VALUES("248","300325000000248","30","","116","1","1","6","6","0","369.01","3300","3300","0","0","0","","","0","1","4","","3300","","","2025-07-12 12:59:30","2025-07-12 13:01:58");
INSERT INTO sales VALUES("249","300325000000249","30","","117","1","1","2","2","0","152.54","1000","1000","0","0","","","","","1","4","","1000","","","2025-07-12 19:34:15","2025-07-12 19:35:00");
INSERT INTO sales VALUES("250","300325000000250","30","","118","1","1","4","18","0","199.03","1400","1400","0","0","","","","","1","4","","1400","","","2025-07-12 20:25:16","2025-07-12 20:25:33");
INSERT INTO sales VALUES("251","300325000000251","30","","105","1","1","2","2","0","289.83","1900","1900","0","0","0","","","0","1","4","","1900","","","2025-07-13 12:36:01","2025-07-13 12:37:17");
INSERT INTO sales VALUES("252","300325000000252","32","","3","1","1","2","4","0","46.08","430","430","0","0","0","","","0","1","4","","430","","","2025-07-14 13:52:00","2025-07-14 14:02:55");
INSERT INTO sales VALUES("253","300325000000253","32","","3","1","1","1","1","0","64.29","600","600","0","0","","","","","1","4","","600","","","2025-07-15 11:23:56","2025-07-15 11:23:56");
INSERT INTO sales VALUES("254","300325000000254","30","","119","1","1","4","10","0","305.36","2100","2100","0","0","0","","","0","1","4","","2100","","","2025-07-19 16:22:43","2025-07-19 18:24:13");
INSERT INTO sales VALUES("255","300325000000255","30","","120","1","1","8","8","0","350.86","2300","2300","0","0","","","","","1","4","","2300","","","2025-07-19 18:09:59","2025-07-19 19:23:18");
INSERT INTO sales VALUES("256","300325000000256","30","","121","1","1","4","5","0","572.02","3750","3750","0","0","0","","","0","1","4","","3750","","","2025-07-19 18:21:45","2025-07-19 19:24:48");
INSERT INTO sales VALUES("257","300325000000257","30","","122","1","1","3","3","0","48.22","450","450","0","0","0","","","0","1","4","","450","","","2025-07-19 19:26:58","2025-07-19 19:30:09");
INSERT INTO sales VALUES("258","300325000000258","30","","35","1","1","1","38","0","223.93","2090","2090","0","0","0","","","0","1","4","","2090","","","2025-07-19 19:28:22","2025-07-21 14:11:56");
INSERT INTO sales VALUES("259","300325000000259","32","","3","1","1","1","1","0","6.43","60","60","0","0","","","","","1","4","","60","","","2025-07-26 15:46:43","2025-07-26 15:46:43");
INSERT INTO sales VALUES("260","300325000000260","1","","71","1","1","1","1","0","10.71","100","100","0","0","0","","","0","1","4","","100","","","2025-07-31 19:08:53","2025-07-31 19:09:17");
INSERT INTO sales VALUES("261","300325000000261","30","","109","1","1","4","4","0","747.46","4900","4900","0","0","0","","","0","1","4","","4900","","","2025-07-31 20:02:49","2025-08-06 13:54:45");
INSERT INTO sales VALUES("262","300325000000262","30","","114","1","1","5","5","0","440.82","4000","4000","0","0","","","","","1","4","","4000","","","2025-08-02 18:58:26","2025-08-02 19:04:19");
INSERT INTO sales VALUES("263","300325000000263","30","","21","1","1","1","40","0","85.71","800","800","0","0","","","","","1","4","","800","","","2025-08-02 18:59:06","2025-08-04 18:08:55");
INSERT INTO sales VALUES("264","300325000000264","30","","124","1","1","5","5","0","269.99","1770","1770","0","0","","","","","1","4","","1770","","","2025-08-02 19:02:10","2025-08-04 18:10:13");
INSERT INTO sales VALUES("265","300325000000265","30","","116","1","1","5","12","0","453.99","3000","3000","0","0","","","","","1","4","","3000","","","2025-08-02 19:10:21","2025-08-02 19:10:21");
INSERT INTO sales VALUES("266","300325000000266","30","","125","1","1","2","20","0","99.16","650","650","0","0","","","","","1","4","","650","","","2025-08-05 17:10:25","2025-08-05 17:10:25");
INSERT INTO sales VALUES("267","300325000000267","30","","126","1","1","17","32","0","1884.8","16600","16600","0","0","0","","","0","1","4","","16600","","","2025-08-05 17:37:18","2025-10-04 18:39:35");
INSERT INTO sales VALUES("268","300325000000268","29","","36","1","1","3","29","0","120","1120","1120","0","0","0","","","0","1","4","","1120","","sponsorship","2025-08-06 16:18:02","2025-08-06 16:35:50");
INSERT INTO sales VALUES("269","300325000000269","29","","1","1","1","1","1","0","19.29","180","180","0","0","","","","","1","4","","180","","DUMMY","2025-08-06 16:38:44","2025-08-06 16:38:44");
INSERT INTO sales VALUES("270","300325000000270","29","","111","1","1","3","5","0","82.5","770","770","0","0","0","","","0","1","4","","770","","","2025-08-06 16:44:02","2025-08-06 18:06:09");
INSERT INTO sales VALUES("271","300325000000271","29","","127","1","1","7","7","0","1148.06","10300","10300","0","0","","","","","1","4","","10300","","","2025-08-07 16:03:54","2025-08-08 14:42:14");
INSERT INTO sales VALUES("272","300325000000272","32","","128","1","1","2","7","0","26.88","200","200","0","0","","","","","1","4","","200","","","2025-08-08 16:34:24","2025-08-08 16:34:24");
INSERT INTO sales VALUES("273","300325000000273","30","","129","1","1","7","32","0","313.8","2200","2200","0","0","","","","","1","4","","2200","","","2025-08-15 15:26:43","2025-08-15 15:27:18");
INSERT INTO sales VALUES("274","300325000000274","30","","130","1","1","4","4","0","640.67","4200","4200","0","0","","","","","1","4","","4200","","","2025-08-15 15:31:27","2025-08-15 15:31:27");
INSERT INTO sales VALUES("275","300325000000275","30","","131","1","1","2","12","0","233.39","1530","1530","0","0","","","","","1","4","","1530","","","2025-08-18 12:25:58","2025-08-18 12:25:58");
INSERT INTO sales VALUES("276","300325000000276","32","","3","1","1","1","1","0","37.5","350","350","0","0","","","","","1","4","","350","","","2025-09-02 12:49:57","2025-09-02 12:49:57");
INSERT INTO sales VALUES("277","300325000000277","32","","3","1","1","5","15","0","305.09","2000","2000","0","0","","","","","1","4","","2000","","","2025-09-05 16:49:33","2025-09-05 16:49:33");
INSERT INTO sales VALUES("278","300325000000278","32","","132","1","1","4","18","0","720.72","4820","4820","0","0","","","","","1","4","","4820","","","2025-09-05 16:55:15","2025-09-08 16:28:17");
INSERT INTO sales VALUES("279","300325000000279","32","","92","1","1","2","20","0","122.03","800","800","0","0","0","","","0","1","4","","800","","","2025-09-08 16:37:45","2025-09-13 18:34:01");
INSERT INTO sales VALUES("280","300325000000280","30","","133","1","1","4","4","0","442.37","2900","2900","0","0","","","","","1","4","","2900","","","2025-09-13 18:38:03","2025-09-13 18:38:03");
INSERT INTO sales VALUES("281","300325000000281","29","","134","1","1","1","20","0","117.86","1100","1100","0","0","","","","","1","4","","1100","","","2025-09-15 14:38:29","2025-09-15 14:38:29");
INSERT INTO sales VALUES("282","300325000000282","32","","135","1","1","1","1","0","42.86","400","400","0","0","","","","","1","4","","400","","","2025-09-16 17:03:42","2025-09-16 17:03:42");
INSERT INTO sales VALUES("283","300325000000283","29","","136","1","1","2","8","0","305.09","2000","2000","0","0","","","","","1","4","","2000","","","2025-09-23 18:07:46","2025-09-23 19:02:41");
INSERT INTO sales VALUES("284","300325000000284","29","","137","1","1","5","6","0","564.42","3700","3700","0","0","","","","","1","4","","3700","","","2025-09-24 18:21:47","2025-09-24 17:15:11");
INSERT INTO sales VALUES("285","300325000000285","29","","138","1","1","7","12","0","411.87","2700","2700","0","0","","","","","1","4","","2700","","","2025-09-25 18:28:21","2025-09-25 18:28:21");
INSERT INTO sales VALUES("287","300325000000287","29","","139","1","1","5","5","0","251.71","1650","1650","0","0","","","","","1","4","","1650","","","2025-09-26 18:36:03","2025-09-26 18:36:03");
INSERT INTO sales VALUES("289","300325000000289","29","","21","1","1","3","3","0","78.57","1650","1650","0","0","0","","","0","1","4","","1650","","","2025-09-27 18:59:23","2025-11-04 16:49:04");
INSERT INTO sales VALUES("290","300325000000290","29","","140","1","1","4","94","0","1674.92","10980","10980","","0","0","","","0","1","4","","10980","","","2025-09-29 18:59:49","2025-10-09 17:51:36");
INSERT INTO sales VALUES("291","300325000000291","32","","36","1","1","1","1","0","57.97","380","380","0","0","","","","","1","4","","380","","","2025-10-06 14:35:43","2025-10-06 14:35:43");
INSERT INTO sales VALUES("292","300325000000292","32","","141","1","1","2","2","0","411.87","2700","2700","0","0","","","","","1","4","","2700","","","2025-10-07 14:20:44","2025-10-07 14:20:44");
INSERT INTO sales VALUES("293","300325000000293","32","","142","1","1","1","8","0","259.32","1700","1700","0","0","","","","","1","4","","1700","","","2025-10-07 14:24:20","2025-10-07 14:24:20");
INSERT INTO sales VALUES("294","300325000000294","32","","132","1","1","2","2","0","152.55","1000","1000","0","0","","","","","1","4","","1000","","","2025-10-09 14:52:36","2025-10-09 14:52:36");
INSERT INTO sales VALUES("295","300325000000295","32","","132","1","1","2","2","0","175.43","1150","1150","0","0","","","","","1","4","","1150","","","2025-10-09 14:55:24","2025-10-09 14:55:24");
INSERT INTO sales VALUES("296","300325000000296","32","","36","1","1","2","2","0","388.99","2550","2550","0","0","","","","","1","4","","2550","","","2025-10-09 17:15:34","2025-10-09 17:15:34");
INSERT INTO sales VALUES("297","300325000000297","32","","143","1","1","1","1","0","166.67","3500","3500","0","0","","","","","1","2","","0","","","2025-10-14 15:28:25","2025-10-14 15:28:25");
INSERT INTO sales VALUES("298","300325000000298","32","","143","1","1","1","1","0","138.1","2900","2900","0","0","","","","","1","4","","2900","","","2025-10-14 15:28:56","2025-11-21 19:06:36");
INSERT INTO sales VALUES("299","300325000000299","32","","3","1","1","1","1","0","4.76","100","100","0","0","0","","","0","1","4","","100","","","2025-10-14 18:23:03","2025-11-03 12:20:33");
INSERT INTO sales VALUES("300","300325000000300","32","","144","1","1","1","1","0","171.43","3600","3600","0","0","","","","","1","4","","3600","","","2025-10-16 16:46:50","2025-10-16 16:46:50");
INSERT INTO sales VALUES("301","300325000000301","32","","3","1","1","1","1","0","11.9","250","250","0","0","0","","","0","1","4","","250","","","2025-10-17 15:15:31","2025-11-03 12:19:52");
INSERT INTO sales VALUES("304","300325000000304","29","","35","1","1","1","7","0","50","1050","1050","","0","0","","","0","1","4","","1050","","","2025-10-18 14:17:54","2025-10-29 19:35:05");
INSERT INTO sales VALUES("305","300325000000305","29","","145","1","1","2","15","0","57.38","1205","1205","0","0","0","","","0","1","4","","1205","","","2025-10-18 14:18:10","2025-10-20 12:42:34");
INSERT INTO sales VALUES("306","300325000000306","30","","140","1","1","2","12","0","283.73","1860","1860","0","0","","","","","1","4","","1860","","","2025-10-18 17:15:20","2025-10-18 17:15:48");
INSERT INTO sales VALUES("307","300325000000307","32","","3","1","1","1","1","0","4.76","100","100","0","0","0","","","0","1","4","","100","","","2025-10-20 12:34:30","2025-11-03 12:18:18");
INSERT INTO sales VALUES("308","300325000000308","32","","148","1","1","1","1","0","166.67","3500","3500","0","0","0","","","0","1","4","","3500","","","2025-10-20 12:49:15","2025-11-03 12:17:40");
INSERT INTO sales VALUES("309","300325000000309","32","","146","1","1","1","1","0","107.14","2250","2250","0","0","0","","","0","1","4","","2250","","","2025-10-20 12:52:42","2025-11-03 12:16:42");
INSERT INTO sales VALUES("310","300325000000310","32","","149","1","1","4","4","0","217.83","1600","1600","0","0","0","","","0","1","4","","1600","","","2025-10-20 13:20:33","2025-11-03 12:15:59");
INSERT INTO sales VALUES("312","300325000000312","32","","1","1","1","2","2","0","9.53","200","200","0","0","0","","","0","1","4","","200","","","2025-10-22 11:43:59","2025-11-03 12:15:19");
INSERT INTO sales VALUES("313","300325000000313","32","","16","1","1","5","7","0","230.68","2200","2200","0","0","0","","","0","1","2","","0","","","2025-10-27 11:20:45","2025-12-20 19:43:35");
INSERT INTO sales VALUES("314","300325000000314","32","","151","1","1","5","6","0","242.85","5100","5100","0","0","0","","","0","1","4","","5100","","","2025-10-27 11:29:32","2025-10-31 19:22:31");
INSERT INTO sales VALUES("315","300325000000315","32","","152","1","1","9","36","0","424.06","3000","3000","0","0","0","","","0","1","4","","3000","","","2025-10-27 16:11:12","2025-11-03 12:13:41");
INSERT INTO sales VALUES("316","300325000000316","32","","153","1","1","2","6","0","152.54","1000","1000","0","0","","","","","1","4","","1000","","","2025-10-31 18:22:19","2025-10-31 18:22:19");
INSERT INTO sales VALUES("317","300325000000317","29","","79","1","1","1","1","0","71.43","1500","1500","0","0","","","","","1","4","","1500","","","2025-10-31 19:06:15","2025-10-31 19:06:15");
INSERT INTO sales VALUES("318","300325000000318","32","","95","1","1","1","1","0","15.25","100","100","0","0","","","","","1","4","","100","","","2025-11-01 12:21:01","2025-11-01 12:21:01");
INSERT INTO sales VALUES("319","300325000000319","32","","154","1","1","1","2","0","5.71","120","120","0","0","0","","","0","1","4","","120","","","2025-11-01 13:35:01","2025-11-01 13:35:58");
INSERT INTO sales VALUES("320","300325000000320","32","","155","1","1","4","4","0","427.12","2800","2800","0","0","","","","","1","4","","2800","","","2025-11-01 14:59:31","2025-11-01 14:59:31");
INSERT INTO sales VALUES("321","300325000000321","32","","3","1","1","1","1","0","2.86","60","60","0","0","0","","","0","1","4","","60","","","2025-11-01 17:43:13","2025-11-03 12:12:20");
INSERT INTO sales VALUES("322","300325000000322","32","","31","1","1","6","20","0","202.87","1550","1550","0","0","0","","","0","1","4","","1550","","","2025-11-01 19:21:54","2025-11-03 12:11:26");
INSERT INTO sales VALUES("323","300325000000323","32","","3","1","1","1","3","0","8.57","180","180","0","0","0","","","0","1","4","","180","","","2025-11-01 19:51:08","2025-11-03 12:10:33");
INSERT INTO sales VALUES("324","300325000000324","32","","156","1","1","4","5","0","167.79","1100","1100","0","0","","","","","1","4","","1100","","","2025-11-03 12:01:41","2025-11-03 12:01:41");
INSERT INTO sales VALUES("325","300325000000325","32","","3","1","1","1","1","0","2.86","60","60","0","0","","","","","1","4","","60","","","2025-11-06 17:12:22","2025-11-06 17:12:22");
INSERT INTO sales VALUES("326","300325000000326","32","","157","1","1","4","16","0","371.36","3480","3480","0","0","","","","","1","4","","3480","","","2025-11-06 17:58:04","2025-11-06 17:58:04");
INSERT INTO sales VALUES("328","300325000000328","1","","111","1","1","2","2","0","83.81","1760","1760","0","0","0","","","","1","4","","1760","","","2025-11-10 12:28:08","2025-11-10 12:28:08");
INSERT INTO sales VALUES("329","300325000000329","32","","137","1","1","2","2","0","213.56","1400","1400","","0","0","","","0","1","4","","1400","","","2025-11-10 13:26:50","2025-11-10 13:26:50");
INSERT INTO sales VALUES("330","300325000000330","32","","3","1","1","1","1","0","4.76","100","100","0","0","","","","","1","4","","100","","","2025-11-12 18:30:39","2025-11-12 18:30:39");
INSERT INTO sales VALUES("332","300325000000332","32","","14","1","1","8","18","0","288.37","2200","2200","0","0","","","","","1","4","","2200","","","2025-11-17 14:44:33","2025-11-17 14:44:33");
INSERT INTO sales VALUES("333","300325000000333","32","","111","1","1","1","1","0","85.71","1800","1800","0","0","","","","","1","4","","1800","","","2025-11-18 14:26:40","2025-11-18 14:26:40");
INSERT INTO sales VALUES("334","300325000000334","32","","158","1","1","1","4","0","10.48","220","220","0","0","","","","","1","4","","220","","","2025-11-18 14:37:31","2025-11-18 14:37:31");
INSERT INTO sales VALUES("335","300325000000335","32","","3","1","1","1","1","0","30.51","200","200","0","0","","","","","1","4","","200","","","2025-11-20 14:17:41","2025-11-20 14:17:41");
INSERT INTO sales VALUES("336","300325000000336","1","","159","1","1","4","25","0","251.7","1650","1650","0","0","","","","","1","4","","1650","","","2025-11-21 19:19:26","2025-11-21 19:21:03");
INSERT INTO sales VALUES("338","300325000000338","1","","62","1","1","1","1","0","30.51","200","200","0","0","","","","","1","4","","200","","","2025-11-22 13:59:40","2025-11-22 13:59:40");
INSERT INTO sales VALUES("339","300325000000339","1","","156","1","1","6","9","0","312.52","2200","2200","0","0","","","","","1","4","","2200","","","2025-11-22 17:54:21","2025-11-22 17:54:21");
INSERT INTO sales VALUES("340","300325000000340","1","","161","1","1","3","3","0","152.55","1000","1000","0","0","","","","","1","4","","1000","","","2025-11-22 17:57:07","2025-11-22 18:30:57");
INSERT INTO sales VALUES("341","300325000000341","1","","162","1","1","5","5","0","457.63","3000","3000","0","0","","","","","1","4","","3000","","","2025-11-22 18:02:20","2025-11-22 18:02:20");
INSERT INTO sales VALUES("342","300325000000342","1","","163","1","1","4","4","0","244.07","1600","1600","0","0","","","","","1","4","","1600","","","2025-11-22 18:04:57","2025-11-22 18:04:57");
INSERT INTO sales VALUES("343","300325000000343","1","","160","1","1","6","6","0","253.42","4000","4000","0","0","","","","","1","4","","4000","","","2025-11-22 19:14:58","2025-11-22 19:14:58");
INSERT INTO sales VALUES("344","300325000000344","1","","36","1","1","4","24","0","473.24","4650","4650","0","0","","","","","1","4","","4650","","","2025-11-22 19:19:46","2025-12-15 20:00:18");
INSERT INTO sales VALUES("345","300325000000345","1","","36","1","1","4","4","0","366.1","2400","2400","","0","0","","","0","1","2","","0","","","2025-11-22 20:02:20","2025-11-22 20:02:20");
INSERT INTO sales VALUES("346","300325000000346","29","","164","1","1","3","5","0","113.11","855","855","0","0","","","","0","1","4","","855","","","2025-11-23 12:20:09","2025-12-01 17:13:09");
INSERT INTO sales VALUES("347","300325000000347","32","","165","1","1","1","1","0","95.24","2000","2000","0","0","","","","","1","4","","2000","","","2025-11-24 14:09:14","2025-11-24 14:09:14");
INSERT INTO sales VALUES("348","300325000000348","32","","166","1","1","7","40","0","356.85","6800","6800","0","0","","","","","1","4","","6800","","","2025-11-26 19:05:57","2025-11-26 19:05:57");
INSERT INTO sales VALUES("349","300325000000349","30","","167","1","1","8","28","0","907.23","6250","6250","0","0","","","","","1","4","","6250","","","2025-11-27 14:57:43","2025-11-27 14:57:43");
INSERT INTO sales VALUES("351","300325000000351","29","","168","1","1","2","2","0","152.55","1000","1000","0","0","","","","","1","4","","1000","","","2025-11-28 13:58:15","2025-11-28 13:58:15");
INSERT INTO sales VALUES("352","300325000000352","32","","169","1","1","5","5","0","274.58","1800","1800","0","0","","","","","1","4","","1800","","","2025-11-28 18:09:21","2025-11-28 18:12:18");
INSERT INTO sales VALUES("353","300325000000353","32","","170","1","1","1","12","0","11.43","240","240","0","0","","","","","1","4","","240","","","2025-11-28 18:14:48","2025-11-28 18:14:48");
INSERT INTO sales VALUES("354","300325000000354","32","","3","1","1","1","2","0","5.71","120","120","0","0","","","","","1","4","","120","","","2025-11-28 18:17:38","2025-11-28 18:17:38");
INSERT INTO sales VALUES("355","300325000000355","29","","171","1","1","9","256","0","925.58","12100","12100","0","0","0","","","0","1","4","","12100","","","2025-11-28 21:09:56","2025-12-12 15:19:12");
INSERT INTO sales VALUES("356","300325000000356","29","","40","1","1","1","6","0","5.71","120","120","0","0","","","","","1","4","","120","","","2025-11-29 19:41:54","2025-11-29 19:41:54");
INSERT INTO sales VALUES("357","300325000000357","29","","37","1","1","1","1","0","4.76","100","100","0","0","","","","","1","4","","100","","","2025-11-29 20:05:06","2025-11-29 20:05:06");
INSERT INTO sales VALUES("358","300325000000358","29","","40","1","1","1","10","0","26.19","550","550","0","0","","","","","1","4","","550","","","2025-11-29 20:06:26","2025-11-29 20:06:26");
INSERT INTO sales VALUES("359","300325000000359","29","","160","1","1","7","7","0","504.19","5300","5300","0","0","","","","","1","4","","5300","","","2025-11-29 20:23:39","2025-11-29 20:23:39");
INSERT INTO sales VALUES("360","300325000000360","29","","40","1","1","1","1","0","43.81","920","920","0","0","","","","","1","4","","920","","","2025-11-29 20:26:39","2025-11-29 20:26:39");
INSERT INTO sales VALUES("361","300325000000361","29","","161","1","1","3","3","0","152.54","1000","1000","0","0","","","","","1","4","","1000","","","2025-11-29 20:29:48","2025-11-29 20:30:16");
INSERT INTO sales VALUES("362","300325000000362","29","","172","1","1","6","6","0","915.25","6000","6000","0","0","","","","","1","4","","6000","","","2025-11-29 20:35:48","2025-11-29 20:35:48");
INSERT INTO sales VALUES("363","300325000000363","29","","162","1","1","6","17","0","412.79","3160","3160","0","0","","","","","1","4","","3160","","","2025-11-29 20:39:38","2025-11-29 20:39:38");
INSERT INTO sales VALUES("364","300325000000364","29","","173","1","1","5","21","0","98.14","1400","1400","0","0","","","","","1","4","","1400","","","2025-11-29 20:47:07","2025-11-29 20:47:07");
INSERT INTO sales VALUES("365","300325000000365","32","","174","1","1","5","5","0","110.21","750","750","0","0","","","","","1","4","","750","","","2025-12-01 17:32:13","2025-12-01 17:32:13");
INSERT INTO sales VALUES("366","300325000000366","32","","175","1","1","3","10","0","160.16","1160","1160","0","0","","","","","1","4","","1160","","","2025-12-01 17:38:10","2025-12-01 17:43:40");
INSERT INTO sales VALUES("367","300325000000367","32","","176","1","1","6","6","0","224.46","3700","3700","0","0","","","","","1","4","","3700","","","2025-12-01 17:55:05","2025-12-01 17:55:05");
INSERT INTO sales VALUES("368","300325000000368","32","","177","1","1","2","2","0","533.9","3500","3500","0","0","","","","","1","4","","3500","","","2025-12-01 19:02:58","2025-12-01 19:02:58");
INSERT INTO sales VALUES("369","300325000000369","32","","178","1","1","4","4","0","273.61","2000","2000","0","0","","","","","1","4","","2000","","","2025-12-02 14:24:02","2025-12-02 14:24:02");
INSERT INTO sales VALUES("370","300325000000370","32","","179","1","1","3","3","0","63.33","1330","1330","0","0","","","","","1","4","","1330","","","2025-12-02 18:54:02","2025-12-02 18:54:02");
INSERT INTO sales VALUES("371","300325000000371","32","","180","1","1","7","25","0","1129.22","11000","11000","0","0","0","","","0","1","4","","11000","","","2025-12-03 12:18:54","2025-12-04 19:03:29");
INSERT INTO sales VALUES("372","300325000000372","32","","14","1","1","5","15","0","382.73","7200","7200","0","0","","","","","1","4","","7200","","","2025-12-03 16:46:44","2025-12-06 23:16:38");
INSERT INTO sales VALUES("373","300325000000373","32","","181","1","1","7","18","0","784.99","5600","5600","0","0","","","","","1","4","","5600","","","2025-12-03 16:56:43","2025-12-15 19:59:19");
INSERT INTO sales VALUES("374","300325000000374","32","","182","1","1","5","5","0","770.35","5050","5050","0","0","","","","","1","4","","5050","","","2025-12-03 17:08:23","2025-12-07 12:49:31");
INSERT INTO sales VALUES("376","300325000000376","29","","95","1","1","9","19","0","795.16","10000","10000","0","0","0","","","0","1","4","","10000","","","2025-12-04 18:54:13","2025-12-08 11:56:36");
INSERT INTO sales VALUES("377","300325000000377","29","","100","1","1","1","1","0","571.43","12000","12000","0","0","","","","","1","2","","3500","","","2025-12-04 19:08:11","2025-12-07 15:21:47");
INSERT INTO sales VALUES("378","300325000000378","29","","183","1","1","9","131","0","1762.86","16000","16000","0","0","0","","","0","1","4","","16000","","","2025-12-04 19:15:29","2025-12-18 19:23:47");
INSERT INTO sales VALUES("379","300325000000379","29","","184","1","1","6","22","0","206.3","1600","1600","0","0","","","","","1","4","","1600","","","2025-12-04 19:18:59","2025-12-04 19:18:59");
INSERT INTO sales VALUES("380","300325000000380","32","","161","1","1","1","1","0","38.14","250","250","0","0","","","","","1","4","","250","","","2025-12-05 20:03:21","2025-12-05 20:03:21");
INSERT INTO sales VALUES("381","300325000000381","32","","185","1","1","3","3","0","411.86","2700","2700","0","0","","","","","1","4","","2700","","","2025-12-05 20:08:57","2025-12-05 20:08:57");
INSERT INTO sales VALUES("382","300325000000382","29","","186","1","1","1","1","0","85.71","1800","1800","0","0","","","","","1","4","","1800","","","2025-12-06 17:27:15","2025-12-06 17:27:15");
INSERT INTO sales VALUES("383","300325000000383","29","","179","1","1","2","2","0","10.68","70","70","0","0","","","","","1","4","","70","","","2025-12-06 17:31:41","2025-12-06 17:31:41");
INSERT INTO sales VALUES("384","300325000000384","29","","187","1","1","4","24","0","106.38","1000","1000","0","0","","","","","1","4","","1000","","","2025-12-06 17:38:36","2025-12-06 17:38:36");
INSERT INTO sales VALUES("385","300325000000385","29","","188","1","1","8","21","0","388.09","6200","6200","0","0","0","","","0","1","4","","6200","","","2025-12-06 18:11:12","2025-12-08 12:07:18");
INSERT INTO sales VALUES("388","300325000000388","29","","189","1","1","6","29","0","261.91","5500","5500","0","0","0","","","0","1","2","","2500","","","2025-12-06 18:29:43","2026-01-12 18:13:46");
INSERT INTO sales VALUES("389","300325000000389","29","","127","1","1","6","12","0","356.21","2600","2600","0","0","","","","","1","4","","2600","","","2025-12-06 21:36:58","2025-12-06 21:36:58");
INSERT INTO sales VALUES("390","300325000000390","29","","162","1","1","3","5","0","76.27","500","500","0","0","","","","","1","4","","500","","","2025-12-06 21:39:29","2025-12-06 21:39:29");
INSERT INTO sales VALUES("391","300325000000391","30","","190","1","1","2","11","0","48.14","350","350","0","0","0","","","0","1","4","","350","","","2025-12-07 15:13:19","2025-12-07 15:14:40");
INSERT INTO sales VALUES("393","300325000000393","30","","191","1","1","1","8","0","7.62","160","160","0","0","","","","","1","4","","160","","","2025-12-07 15:37:35","2025-12-08 11:39:35");
INSERT INTO sales VALUES("394","300325000000394","29","","192","1","1","4","4","0","305.09","2000","2000","0","0","","","","","1","4","","2000","","","2025-12-08 15:37:06","2025-12-31 13:39:26");
INSERT INTO sales VALUES("395","300325000000395","32","","193","1","1","7","56","0","554.6","4750","4750","0","0","0","","","0","1","4","","4750","","","2025-12-10 11:54:25","2025-12-18 14:06:06");
INSERT INTO sales VALUES("396","300325000000396","32","","179","1","1","2","2","0","16.78","110","110","0","0","","","","","1","4","","110","","","2025-12-10 11:56:17","2025-12-10 11:56:17");
INSERT INTO sales VALUES("397","300325000000397","32","","195","1","1","8","27","0","281.75","4650","4650","0","0","","","","","1","4","","4650","","","2025-12-12 15:11:29","2025-12-12 15:12:56");
INSERT INTO sales VALUES("398","300325000000398","32","","194","1","1","3","21","0","167.79","1100","1100","0","0","0","","","0","1","4","","1100","","","2025-12-15 20:08:23","2025-12-18 13:54:04");
INSERT INTO sales VALUES("399","300325000000399","32","","196","1","1","1","24","0","21.43","450","450","0","0","","","","","1","4","","450","","","2025-12-15 20:13:35","2025-12-15 20:13:35");
INSERT INTO sales VALUES("400","300325000000400","32","","95","1","1","2","2","0","142.85","3000","3000","0","0","","","","","1","4","","3000","","","2025-12-15 20:21:31","2025-12-15 20:21:31");
INSERT INTO sales VALUES("401","300325000000401","32","","197","1","1","8","8","0","207.25","1400","1400","0","0","","","","","1","4","","1400","","","2025-12-15 20:29:03","2025-12-15 20:29:03");
INSERT INTO sales VALUES("402","300325000000402","32","","198","1","1","1","1","0","142.86","3000","3000","0","0","","","","","1","4","","3000","","","2025-12-18 11:22:32","2025-12-18 11:22:32");
INSERT INTO sales VALUES("403","300325000000403","32","","199","1","1","2","2","0","122.04","800","800","0","0","","","","","1","4","","800","","","2025-12-18 11:39:23","2025-12-18 11:39:23");
INSERT INTO sales VALUES("404","300325000000404","32","","200","1","1","3","3","0","160.17","1050","1050","0","0","0","","","0","1","4","","1050","","","2025-12-18 11:42:34","2025-12-20 15:10:49");
INSERT INTO sales VALUES("405","300325000000405","32","","201","1","1","6","11","0","336.04","2430","2430","0","0","0","","","0","1","2","","2000","","","2025-12-18 11:49:34","2025-12-31 13:33:57");
INSERT INTO sales VALUES("406","300325000000406","32","","202","1","1","1","1","0","119.05","2500","2500","0","0","","","","","1","4","","2500","","","2025-12-18 11:56:34","2025-12-18 11:56:34");
INSERT INTO sales VALUES("407","300325000000407","32","","203","1","1","9","35","0","513.53","8250","8250","0","0","","","","","1","4","","8250","","","2025-12-18 12:24:04","2025-12-18 12:24:04");
INSERT INTO sales VALUES("408","300325000000408","32","","204","1","1","3","4","0","37.27","320","320","0","0","","","","","1","4","","320","","","2025-12-18 12:27:48","2025-12-18 12:27:48");
INSERT INTO sales VALUES("409","300325000000409","32","","205","1","1","3","3","0","42.85","900","900","0","0","","","","","1","4","","900","","","2025-12-18 12:33:53","2025-12-18 12:33:53");
INSERT INTO sales VALUES("411","300325000000411","32","","3","1","1","2","2","0","7.62","160","160","0","0","","","","","1","4","","160","","","2025-12-18 12:39:46","2025-12-18 12:39:46");
INSERT INTO sales VALUES("412","300325000000412","32","","75","1","1","5","15","0","366.66","7700","7700","0","0","","","","","1","4","","7700","","","2025-12-18 12:47:35","2025-12-18 12:47:35");
INSERT INTO sales VALUES("413","300325000000413","32","","3","1","1","2","2","0","175.42","1150","1150","0","0","","","","","1","4","","1150","","","2025-12-18 12:51:14","2025-12-18 12:51:14");
INSERT INTO sales VALUES("414","300325000000414","32","","14","1","1","7","32","0","427.69","8100","8100","0","0","","","","","1","4","","8100","","","2025-12-18 12:59:37","2025-12-18 12:59:37");
INSERT INTO sales VALUES("415","300325000000415","32","","206","1","1","6","6","0","239.1","1595","1595","0","0","","","","","1","4","","1595","","","2025-12-18 13:21:35","2025-12-18 13:21:35");
INSERT INTO sales VALUES("418","300325000000418","32","","162","1","1","5","11","0","262.83","1950","1950","0","0","","","","","1","4","","1950","","","2025-12-18 13:49:39","2025-12-18 13:49:39");
INSERT INTO sales VALUES("419","300325000000419","32","","179","1","1","2","2","0","18.31","120","120","0","0","","","","","1","4","","120","","","2025-12-18 14:10:48","2025-12-18 14:10:48");
INSERT INTO sales VALUES("420","300325000000420","30","","207","1","1","5","5","0","235.79","3850","3850","0","0","","","","","1","4","","3850","","","2025-12-18 14:33:16","2025-12-18 14:33:16");
INSERT INTO sales VALUES("421","300325000000421","32","","162","1","1","5","12","0","262.83","1950","1950","0","0","","","","","1","4","","1950","","","2025-12-19 20:32:07","2025-12-20 15:09:58");
INSERT INTO sales VALUES("423","300325000000423","29","","209","1","1","7","7","0","286.44","3900","3900","0","0","","","","","1","4","","3900","","","2025-12-20 15:29:35","2025-12-20 15:29:35");
INSERT INTO sales VALUES("424","300325000000424","30","","210","1","1","7","36","0","609.44","11490","11490","0","0","0","","","0","1","4","","11490","","","2025-12-20 19:37:19","2026-01-01 19:50:28");
INSERT INTO sales VALUES("425","300325000000425","30","","211","1","1","3","3","0","129.66","850","850","0","0","","","","","1","4","","850","","","2025-12-20 19:41:14","2025-12-20 19:41:14");
INSERT INTO sales VALUES("426","300325000000426","30","","212","1","1","6","6","0","260.69","3800","3800","0","0","0","","","0","1","4","","3800","","","2025-12-20 20:00:00","2025-12-23 18:54:50");
INSERT INTO sales VALUES("427","300325000000427","30","","213","1","1","1","1","0","30.95","650","650","0","0","","","","","1","4","","650","","","2025-12-20 20:00:56","2025-12-20 20:00:56");
INSERT INTO sales VALUES("428","300325000000428","30","","214","1","1","8","8","0","342.63","5300","5300","0","0","","","","","1","4","","5300","","","2025-12-22 18:21:51","2025-12-22 18:21:51");
INSERT INTO sales VALUES("429","300325000000429","30","","32","1","1","3","48","0","1677.95","10999.92","10999.92","0","0","0","","","0","1","4","","10999.92","","","2025-12-22 18:31:23","2025-12-30 19:32:55");
INSERT INTO sales VALUES("430","300325000000430","30","","215","1","1","4","5","0","128.56","2700","2700","0","0","0","","","0","1","4","","2700","","","2025-12-22 20:19:40","2026-01-11 16:40:42");
INSERT INTO sales VALUES("431","300325000000431","30","","216","1","1","4","204","0","283.33","5950","5950","0","0","0","","","0","1","4","","5950","","","2025-12-22 20:22:14","2025-12-23 18:46:37");
INSERT INTO sales VALUES("432","300325000000432","30","","217","1","1","7","47","0","165.71","1400","1400","0","0","0","","","0","1","4","","1400","","","2025-12-23 14:32:56","2025-12-25 18:29:47");
INSERT INTO sales VALUES("433","300325000000433","30","","218","1","1","3","18","0","777.96","5100","5100","0","0","","","","","1","4","","5100","","","2025-12-23 15:30:35","2025-12-23 18:16:04");
INSERT INTO sales VALUES("434","300325000000434","30","","219","1","1","10","18","0","547.43","6340","6340","0","0","","","","","1","4","","6340","","","2025-12-23 18:22:25","2025-12-23 18:22:26");
INSERT INTO sales VALUES("435","300325000000435","30","","220","1","1","5","6","0","321.43","6750","6750","0","0","","","","","1","4","","6750","","","2025-12-23 20:28:31","2025-12-23 20:36:30");
INSERT INTO sales VALUES("436","300325000000436","30","","221","1","1","3","3","0","71.51","510","510","0","0","","","","","1","4","","510","","","2025-12-25 11:59:45","2025-12-25 11:59:45");
INSERT INTO sales VALUES("437","300325000000437","30","","184","1","1","7","27","0","243.68","1900","1900","0","0","0","","","0","1","4","","1900","","","2025-12-25 12:04:18","2025-12-25 12:05:38");
INSERT INTO sales VALUES("438","300325000000438","30","","222","1","1","4","7","0","185.29","2040","2040","0","0","","","","","1","4","","2040","","","2025-12-25 18:53:44","2026-01-01 11:17:06");
INSERT INTO sales VALUES("439","300325000000439","30","","3","1","1","5","5","0","465.25","3050","3050","0","0","0","","","0","1","4","","3050","","","2025-12-25 19:20:25","2025-12-31 13:18:20");
INSERT INTO sales VALUES("440","300325000000440","29","","40","1","1","1","1","0","4.76","100","100","0","0","","","","","1","4","","100","","","2025-12-25 19:47:02","2025-12-25 19:47:02");
INSERT INTO sales VALUES("441","300325000000441","29","","41","1","1","1","1","0","2.38","50","50","0","0","","","","","1","4","","50","","","2025-12-25 19:49:40","2025-12-25 19:49:40");
INSERT INTO sales VALUES("442","300325000000442","30","","95","1","1","6","6","0","208.48","3100","3100","0","0","","","","","1","4","","3100","","","2025-12-27 17:17:04","2025-12-31 13:35:40");
INSERT INTO sales VALUES("443","300325000000443","30","","196","1","1","2","42","0","280","5880","5880","0","0","","","","","1","4","","5880","","","2025-12-27 17:20:54","2026-01-05 13:53:55");
INSERT INTO sales VALUES("444","300325000000444","32","","3","1","1","1","1","0","2.86","60","60","0","0","","","","","1","4","","60","","","2025-12-29 18:27:01","2025-12-29 18:27:01");
INSERT INTO sales VALUES("445","300325000000445","32","","170","1","1","2","16","0","91.43","1920","1920","0","0","","","","","1","2","","1000","","","2025-12-31 12:52:09","2026-01-05 19:16:20");
INSERT INTO sales VALUES("446","300325000000446","32","","223","1","1","2","2","0","144.92","950","950","0","0","","","","","1","4","","950","","","2025-12-31 15:27:44","2025-12-31 15:27:44");
INSERT INTO sales VALUES("447","300325000000447","32","","3","1","1","10","40","0","428.53","6950","6950","0","0","0","","","0","1","2","","0","","","2025-12-31 16:15:45","2026-01-12 18:42:49");
INSERT INTO sales VALUES("448","300325000000448","32","","225","1","1","6","7","0","200.5","2450","2450","0","0","","","","","1","4","","2450","","","2025-12-31 16:25:38","2025-12-31 16:25:38");
INSERT INTO sales VALUES("449","300325000000449","32","","226","1","1","7","31","0","449.71","8100","8100","0","0","","","","","1","2","","500","","","2026-01-02 19:06:37","2026-01-02 19:06:37");
INSERT INTO sales VALUES("450","300325000000450","32","","115","1","1","3","4","0","160.17","1050","1050","0","0","","","","","1","4","","1050","","","2026-01-02 19:09:55","2026-01-02 19:09:55");
INSERT INTO sales VALUES("452","300325000000452","30","","228","1","1","2","2","0","454.58","2980","2980","0","0","","","","","1","4","","2980","","","2026-01-03 19:06:59","2026-01-03 19:07:37");
INSERT INTO sales VALUES("453","300325000000453","30","","229","1","1","5","5","0","439.33","2880","2880","0","0","","","","","1","4","","2880","","","2026-01-03 19:10:30","2026-01-03 19:10:30");
INSERT INTO sales VALUES("454","300325000000454","32","","3","1","1","2","2","0","6.48","70","70","0","0","","","","","1","4","","70","","","2026-01-05 13:57:52","2026-01-05 13:57:52");
INSERT INTO sales VALUES("455","300325000000455","32","","231","1","1","13","65","0","1229.38","14800","14800","0","0","0","","","0","1","2","","0","","","2026-01-06 14:57:49","2026-01-09 16:01:58");
INSERT INTO sales VALUES("456","300325000000456","32","","232","1","1","2","2","0","119.05","2500","2500","0","0","","","","","1","4","","2500","","","2026-01-06 16:07:29","2026-01-06 16:07:29");
INSERT INTO sales VALUES("457","300325000000457","32","","233","1","1","4","12","0","303.47","4500","4500","0","0","","","","","1","4","","4500","","","2026-01-07 14:22:06","2026-01-07 14:22:06");
INSERT INTO sales VALUES("458","300325000000458","30","","234","1","1","7","15","0","454.4","8000","8000","0","0","0","","","0","1","4","","8000","","","2026-01-09 12:50:48","2026-01-09 13:11:28");
INSERT INTO sales VALUES("459","300325000000459","30","","235","1","1","7","29","0","728.83","5390","5390","0","0","0","","","0","1","4","","5390","","","2026-01-10 13:14:01","2026-01-11 16:12:28");
INSERT INTO sales VALUES("460","300325000000460","30","","230","1","1","4","14","0","211.26","1550","1550","0","0","","","","","1","4","","1550","","","2026-01-03 00:00:00","2026-01-11 13:44:59");
INSERT INTO sales VALUES("462","300325000000462","30","","3","1","1","2","2","0","6.48","70","70","0","0","","","","","1","4","","70","","","2026-01-03 00:00:00","2026-01-11 13:46:28");
INSERT INTO sales VALUES("463","300325000000463","30","","236","1","1","6","15","0","189.47","3440","3440","0","0","","","","","1","4","","3440","","","2026-01-11 14:11:25","2026-01-11 14:12:22");
INSERT INTO sales VALUES("464","300325000000464","30","","237","1","1","12","50","0","826.72","13700","13700","0","0","0","","","0","1","4","","13700","","","2026-01-07 00:00:00","2026-01-12 17:53:41");
INSERT INTO sales VALUES("466","300325000000466","30","","238","1","1","1","1","0","95.24","2000","2000","0","0","","","","","1","4","","2000","","","2026-01-08 00:00:00","2026-01-11 14:37:21");
INSERT INTO sales VALUES("467","300325000000467","30","","1","1","1","1","1","0","95.24","2000","2000","0","0","","","","","1","4","","2000","","LALITBHAI A6","2026-01-06 00:00:00","2026-01-11 14:39:44");
INSERT INTO sales VALUES("468","300325000000468","30","","1","1","1","1","1","0","95.24","2000","2000","0","0","","","","","1","4","","2000","","LALITBHAI A6","2026-01-06 00:00:00","2026-01-11 14:40:10");
INSERT INTO sales VALUES("469","300325000000469","30","","1","1","1","1","1","0","95.24","2000","2000","0","0","","","","","1","4","","2000","","LALITBHAI A6","2026-01-06 00:00:00","2026-01-11 14:40:13");
INSERT INTO sales VALUES("470","300325000000470","30","","239","1","1","9","51","0","525.95","10185","10185","0","0","","","","","1","4","","10185","","","2026-01-11 14:47:46","2026-01-11 14:50:07");
INSERT INTO sales VALUES("471","300325000000471","30","","240","1","1","2","2","0","198.31","1300","1300","0","0","","","","","1","4","","1300","","","2026-01-11 14:52:23","2026-01-11 14:52:23");
INSERT INTO sales VALUES("472","300325000000472","30","","241","1","1","5","5","0","208.63","3500","3500","0","0","","","","","1","4","","3500","","","2026-01-11 14:55:36","2026-01-11 14:55:36");
INSERT INTO sales VALUES("473","300325000000473","30","","242","1","1","1","1","0","213.56","1400","1400","0","0","","","","","1","4","","1400","","","2026-01-11 14:56:57","2026-01-11 14:56:57");
INSERT INTO sales VALUES("474","300325000000474","30","","244","1","1","5","5","0","285.72","6000","6000","0","0","","","","","1","2","","5000","","","2026-01-09 00:00:00","2026-01-11 15:07:54");
INSERT INTO sales VALUES("475","300325000000475","30","","245","1","1","5","7","0","367.71","5100","5100","0","0","","","","","1","1","","","","","2026-01-11 15:12:54","2026-01-11 15:12:54");
INSERT INTO sales VALUES("476","300325000000476","30","","246","1","1","2","2","0","144.92","950","950","0","0","","","","","1","4","","950","","","2026-01-09 00:00:00","2026-01-11 15:15:22");
INSERT INTO sales VALUES("477","300325000000477","30","","247","1","1","6","42","0","740.47","15550","15550","0","0","0","","","0","1","2","","5000","","","2026-01-09 00:00:00","2026-01-12 18:21:42");
INSERT INTO sales VALUES("478","300325000000478","30","","27","1","1","1","1","0","14.29","300","300","0","0","","","","","1","4","","300","","","2026-01-09 00:00:00","2026-01-11 15:40:14");
INSERT INTO sales VALUES("479","300325000000479","30","","248","1","1","4","6","0","309.53","6500","6500","0","0","","","","","1","4","","6500","","","2026-01-09 00:00:00","2026-01-11 15:43:37");
INSERT INTO sales VALUES("480","300325000000480","30","","34","1","1","6","6","0","397.26","6800","6800","0","0","","","","","1","4","","6800","","","2026-01-09 00:00:00","2026-01-11 15:46:40");
INSERT INTO sales VALUES("481","300325000000481","30","","249","1","1","8","16","0","371.51","6700","6700","0","0","","","","","1","4","","6700","","","2026-01-10 00:00:00","2026-01-11 15:54:19");
INSERT INTO sales VALUES("482","300325000000482","30","","250","1","1","9","40","0","828.3","15940","15940","0","0","0","","","0","1","2","","1000","","","2026-01-11 16:00:11","2026-01-11 16:08:20");
INSERT INTO sales VALUES("483","300325000000483","30","","251","1","1","7","39","0","313.41","5700","5700","0","0","","","","","1","4","","5700","","","2026-01-10 00:00:00","2026-01-11 16:21:44");
INSERT INTO sales VALUES("484","300325000000484","30","","252","1","1","3","3","0","74.75","490","490","0","0","","","","","1","4","","490","","","2026-01-10 00:00:00","2026-01-11 16:24:12");
INSERT INTO sales VALUES("486","300325000000486","30","","253","1","1","1","1","0","166.67","3500","3500","0","0","","","","","1","4","","3500","","","2026-01-10 00:00:00","2026-01-11 16:27:58");
INSERT INTO sales VALUES("487","300325000000487","30","","254","1","1","4","4","0","256.26","4500","4500","0","0","","","","","1","4","","4500","","","2026-01-10 00:00:00","2026-01-11 16:31:14");
INSERT INTO sales VALUES("488","300325000000488","30","","233","1","1","6","27","0","274.33","2500","2500","0","0","","","","","1","4","","2500","","","2026-01-11 16:36:08","2026-01-11 16:37:15");
INSERT INTO sales VALUES("489","300325000000489","30","","236","1","1","2","2","0","57.14","1200","1200","0","0","","","","","1","4","","1200","","","2026-01-12 15:20:18","2026-01-12 15:20:18");
INSERT INTO sales VALUES("490","300325000000490","30","","255","1","1","1","1","0","157.14","3300","3300","0","0","","","","","1","4","","3300","","","2026-01-12 15:21:43","2026-01-12 15:21:43");
INSERT INTO sales VALUES("491","300325000000491","30","","256","1","1","3","13","0","137.29","900","900","0","0","","","","","1","2","","","","","2026-01-12 00:00:00","2026-01-13 16:09:38");
INSERT INTO sales VALUES("492","300325000000492","30","","257","1","1","1","2","0","9.52","200","200","0","0","","","","","1","2","","","","","2026-01-12 00:00:00","2026-01-13 16:13:17");
INSERT INTO sales VALUES("493","300325000000493","30","","258","1","1","1","1","0","23.81","500","500","0","0","","","","","1","2","","","","","2026-01-12 00:00:00","2026-01-13 16:14:17");
INSERT INTO sales VALUES("494","300325000000494","30","","259","1","1","6","18","0","297.82","2200","2200","0","0","","","","","1","2","","","","","2026-01-12 00:00:00","2026-01-13 16:18:37");
INSERT INTO sales VALUES("495","300325000000495","30","","260","1","1","9","37","0","409.54","8600","8600","0","0","","","","","1","2","","","","","2026-01-13 16:21:35","2026-01-13 16:21:35");



CREATE TABLE `stock_counts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `warehouse_id` int(11) NOT NULL,
  `category_id` varchar(191) DEFAULT NULL,
  `brand_id` varchar(191) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(191) NOT NULL,
  `initial_file` varchar(191) DEFAULT NULL,
  `final_file` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `is_adjusted` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO stock_counts VALUES("1","scr-20250419-052544","1","","","1","full","20250419-052544.csv","","","0","2025-04-19 17:25:44","2025-04-19 17:25:44");
INSERT INTO stock_counts VALUES("2","scr-20250419-053002","1","3","10","1","partial","20250419-053002.csv","","","0","2025-04-19 17:30:02","2025-04-19 17:30:02");



CREATE TABLE `suppliers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `company_name` varchar(191) NOT NULL,
  `vat_number` varchar(191) DEFAULT NULL,
  `email` varchar(191) NOT NULL,
  `phone_number` varchar(191) NOT NULL,
  `address` varchar(191) NOT NULL,
  `city` varchar(191) NOT NULL,
  `state` varchar(191) DEFAULT NULL,
  `postal_code` varchar(191) DEFAULT NULL,
  `country` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO suppliers VALUES("1","M/S GREENLAND ENTERPRISES","","M/S GREENLAND ENTERPRISES","","greenlandentp@yahoo.com","09319367260,07417034518","Works-72, RAJVANSH VIHAR, GARH ROAD MEERUT-250004 Off- 134/2, ARYA NAGAR S.K.ROAD MEERUT-250002","MEERUT","UP","250004","INDIA","1","2025-03-25 19:01:08","2025-03-25 19:01:08");
INSERT INTO suppliers VALUES("2","Gupta Creations","","Gupta Creations","","guptacreations2018@gmail.com","09837032903,09837088348","Near Kokarpur Puliya, Ladawali, Kanth Road Moradabad - 244504","Moradabad","UP","244504","INDIA","1","2025-03-26 11:12:07","2025-03-26 11:12:07");
INSERT INTO suppliers VALUES("3","KN TRADERS PVT. LTD.","","Kanhya Lal Nirmal Kumar T.Pvt.Ltd.","","kntrophies@gmail.com","9837093724,9927809385","Niryat Nagar, Delhi Road, Moradabad","Moradabad","UP","244504","INDIA","1","2025-03-29 15:46:17","2025-03-29 15:46:17");
INSERT INTO suppliers VALUES("4","YORK INTERNATIONAL","","YORK INTERNATIONAL","","DUMMY@GMAIL.COM","9419460786,7006847211,","C-5 OLD INDUSTRIAL ESTATE, HATLI MORH","KATHUA","JNK","","INDIA","1","2025-03-29 16:00:37","2025-03-29 16:00:37");
INSERT INTO suppliers VALUES("5","GRACIOUS SPORTS","","GRACIOUS SPORTS AGENCIES","","GRACIOUSSPORTSAGENCIES@GMAIL.COM","8868981111,9412782890","SURAJ KUND SPORTS COLONY, MEERUT","MEERUT","UP","250004","INDIA","1","2025-03-29 16:06:51","2025-03-29 16:06:51");
INSERT INTO suppliers VALUES("6","MAHAVIR SPORTS","","MAHAVIR SPORTS","","DUMMY@gmail.com","9872980384","JALANDHAR","JALANDHAR","PUNJAB","144021","INDIA","1","2025-04-05 15:31:45","2025-04-05 15:31:45");
INSERT INTO suppliers VALUES("7","AMBER METAL","","AMBER METAL","","DUMMY1@GMAIL.COM","9927046755","MORADABAD","MORADABAD","UP","244504","INDIA","1","2025-04-05 15:42:17","2025-04-05 15:42:17");
INSERT INTO suppliers VALUES("8","OTHERS","","OTHERS","","DUMMY2@GMAIL.COM","9000000001","BARDOLI","BARDOLI","GUJARAT","394601","INDIA","1","2025-04-10 12:26:11","2025-04-10 12:26:11");
INSERT INTO suppliers VALUES("9","BR EXPORT","","BR EXPORT","","DUMMY3@GMAIL.COM","9412406283","MEERUT","MEERUT","UP","","INDIA","1","2025-04-14 19:36:48","2025-04-14 19:36:48");
INSERT INTO suppliers VALUES("10","DELTA SOUVENIRS PVT. LTD.","","DELTA SOUVENIRS PVT. LTD.","","GSBEDI_99@YAHOO.COM","9815418114","GT ROAD","JALANDHAR","PUNJAB","144008","INDIA","1","2025-04-19 17:39:35","2025-04-19 17:39:35");
INSERT INTO suppliers VALUES("11","NIZAM METAL WORKS","","NIZAM METAL WORKS","","NIZAMMETALWORKS@GMAIL.COM","9837013994","SHOP NO. 3, BHATTI STREET, MORADABAD","MORADABAD","UP","244001","INDIA","1","2025-04-24 14:36:24","2025-04-24 14:36:24");
INSERT INTO suppliers VALUES("12","H B SPORTS AND FITNESS LLP","","H B SPORTS AND FITNESS LLP","","HARSHAD@HBSPORTS.IN","9152031209,9321797593","SHOP NO. 03, 467-B MANEKLAL MANSION,KING CIRCLE,MATUNGA","MUMBAI","MAHARASHTRA","400019","INDIA","1","2025-05-17 19:33:22","2025-05-17 19:33:22");
INSERT INTO suppliers VALUES("13","EVERWEAR INDUSTRIES","","EVERWEAR INDUSTRIES","","everwear.delhi@gmail.com","9911247047","61 RANI JHANSI ROAD, MM ROAD, JHANDEWALAN","NEW DELHI","NEW DELHI","110055","INDIA","1","2025-08-11 18:23:28","2025-08-11 18:23:28");
INSERT INTO suppliers VALUES("14","SHANTI AWARDS & NOVELTIES","","SHANTI AWARDS & NOVELTIES","","SHANTIAWARDS@GMAIL.COM","9909627712","KALBADEVI ROAD , OPP - EDWARD THEATER","MUMBAI","MAHARASHTRA","400002","INDIA","1","2025-10-03 17:27:39","2025-10-03 17:27:39");
INSERT INTO suppliers VALUES("15","MS THE TROPHY HOUSE","","MS THE TROPHY HOUSE","","mstrophyhouse2017@gmail.com","8306565252","F 12 NANDANI RESIDENCY SHOPPING CENTER, DHAMDOD ROAD","BARDOLI","GUJARAT","394601","INDIA","1","2025-10-18 11:11:36","2025-10-18 11:11:36");
INSERT INTO suppliers VALUES("16","TROPHY GALLERY","","TROPHY GALLERY","","DUMMY4@GMAIL.COM","8437511000","UDYOG NAGAR , GODAIPUR","JALANDHAR","GUJARAT","144012","INDIA","1","2025-10-29 19:21:10","2025-10-29 19:21:10");
INSERT INTO suppliers VALUES("17","M/S AQDAM BRASS COLLECTION","","M/S AQDAM BRASS COLLECTION","09ELPPA0216J1Z6","aqdambrass@gmail.com","+916399939045","HADDI GALI,OPP.PRABAH DEVI SCHOOL,MANDI BANS","MORADABAD","","","","1","2026-01-02 14:28:19","2026-01-02 14:28:19");



CREATE TABLE `taxes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `rate` double NOT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO taxes VALUES("1","5","5","1","2025-03-24 17:29:32","2025-03-24 17:29:32");
INSERT INTO taxes VALUES("2","12","12","1","2025-03-24 17:29:40","2025-03-24 17:29:40");
INSERT INTO taxes VALUES("3","18","18","1","2025-03-24 17:29:55","2025-03-24 17:29:55");
INSERT INTO taxes VALUES("4","28","28","1","2025-03-24 17:30:07","2025-03-24 17:30:07");



CREATE TABLE `transfers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(191) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `from_warehouse_id` int(11) NOT NULL,
  `to_warehouse_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `total_qty` double NOT NULL,
  `total_tax` double NOT NULL,
  `total_cost` double NOT NULL,
  `shipping_cost` double DEFAULT NULL,
  `grand_total` double NOT NULL,
  `document` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `units` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `unit_code` varchar(191) NOT NULL,
  `unit_name` varchar(191) NOT NULL,
  `base_unit` int(11) DEFAULT NULL,
  `operator` varchar(191) DEFAULT NULL,
  `operation_value` double DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO units VALUES("1","PCS","PIECE","","*","1","1","2025-03-24 17:25:34","2025-03-24 17:25:34");



CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `phone` varchar(191) NOT NULL,
  `company_name` varchar(191) DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `biller_id` int(11) DEFAULT NULL,
  `warehouse_id` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO users VALUES("1","admin@jkindia","Jkindiaenterprise@gmail.com","$2y$10$y6Gn.JDphRQ1FkrgteNLNelaaL1C07M0ghXAe3l3qKL8k7yuGC2p2","4IfxP2m6I3QwHlTI6wEtaJoT1vTJUXmmrQ4IG5P4a2pHzLGauQIUBuz5t3Qp","9909922555","JK INDIA ENTERPRISE","1","","","1","0","2018-06-02 03:24:15","2025-04-05 18:01:31");
INSERT INTO users VALUES("3","dhiman da","dhiman@gmail.com","$2y$10$Fef6vu5E67nm11hX7V5a2u1ThNCQ6n9DRCvRF9TD7stk.Pmt2R6O.","5ehQM6JIfiQfROgTbB5let0Z93vjLHS7rd9QD5RPNgOxli3xdo7fykU7vtTt","212","lioncoders","1","","","0","1","2018-06-13 22:00:31","2020-11-05 07:06:51");
INSERT INTO users VALUES("6","test","test@gmail.com","$2y$10$TDAeHcVqHyCmurki0wjLZeIl1SngKX3WLOhyTiCoZG3souQfqv.LS","KpW1gYYlOFacumklO2IcRfSsbC3KcWUZzOI37gqoqM388Xie6KdhaOHIFEYm","1234","212312","4","","","0","1","2018-06-23 03:05:33","2018-06-23 03:13:45");
INSERT INTO users VALUES("8","test","test@yahoo.com","$2y$10$hlMigidZV0j2/IPkgE/xsOSb8WM2IRlsMv.1hg1NM7kfyd6bGX3hC","","31231","","4","","","0","1","2018-06-24 22:35:49","2018-07-02 01:07:39");
INSERT INTO users VALUES("9","staff","anda@gmail.com","$2y$10$kxDbnynB6mB1e1w3pmtbSOlSxy/WwbLPY5TJpMi0Opao5ezfuQjQm","dLNcktdks0IxKepKusPC61sjhCPt6UXBhYwXwxbQe89o2ZOQBJo5YZ9oteEA","3123","","4","5","1","0","1","2018-07-02 01:08:08","2025-03-24 16:49:46");
INSERT INTO users VALUES("10","abul","abul@alpha.com","$2y$10$5zgB2OOMyNBNVAd.QOQIju5a9fhNnTqPx5H6s4oFlXhNiF6kXEsPq","x7HlttI5bM0vSKViqATaowHFJkLS3PHwfvl7iJdFl5Z1SsyUgWCVbLSgAoi0","1234","anda","1","","","0","1","2018-09-07 23:44:48","2025-03-24 16:49:46");
INSERT INTO users VALUES("11","teststaff","a@a.com","$2y$10$5KNBIIhZzvvZEQEhkHaZGu.Q8bbQNfqYvYgL5N55B8Pb4P5P/b/Li","DkHDEcCA0QLfsKPkUK0ckL0CPM6dPiJytNa0k952gyTbeAyMthW3vi7IRitp","111","aa","4","5","1","0","1","2018-10-22 02:47:56","2018-10-23 02:10:56");
INSERT INTO users VALUES("12","john","john@gmail.com","$2y$10$P/pN2J/uyTYNzQy2kRqWwuSv7P2f6GE/ykBwtHdda7yci3XsfOKWe","O0f1WJBVjT5eKYl3Js5l1ixMMtoU6kqrH7hbHDx9I1UCcD9CmiSmCBzHbQZg","10001","","4","2","2","0","1","2018-12-30 00:48:37","2019-03-06 04:59:49");
INSERT INTO users VALUES("13","jjj","test@test.com","$2y$10$/Qx3gHWYWUhlF1aPfzXaCeZA7fRzfSEyCIOnk/dcC4ejO8PsoaalG","","1213","","1","","","0","1","2019-01-03 00:08:31","2019-03-03 04:02:29");
INSERT INTO users VALUES("19","shakalaka","shakalaka@gmail.com","$2y$10$ketLWT0Ib/JXpo00eJlxoeSw.7leS8V1CUGInfbyOWT4F5.Xuo7S2","","1212","Digital image","5","","","0","1","2020-11-09 00:07:16","2025-03-24 16:49:46");
INSERT INTO users VALUES("21","modon","modon@gmail.com","$2y$10$7VpoeGMkP8QCvL5zLwFW..6MYJ5MRumDLDoX.TTQtClS561rpFHY.","","2222","modon company","5","","","0","1","2020-11-13 07:12:08","2025-03-24 16:49:46");
INSERT INTO users VALUES("22","dhiman","dhiman@gmail.com","$2y$10$3mPygsC6wwnDtw/Sg85IpuExtUhgaHx52Lwp7Rz0.FNfuFdfKVpRq","","+8801111111101","lioncoders","5","","","0","1","2020-11-15 06:14:58","2025-03-24 16:49:46");
INSERT INTO users VALUES("29","kishan@jkindia","kishan21790@gmail.com","$2y$10$4xnP.vidh/sRU2XIJkKNb.iNpjK0171pDe2cpubNNmqcHhAJ4EqV2","","9909594851","JK INDIA ENTERPRICE","2","","","1","0","2025-03-24 16:51:46","2025-03-24 16:52:01");
INSERT INTO users VALUES("30","jaimin@jkindia","jaimindhimar29@gmail.com","$2y$10$aMVVhxge/Dr1J/IZLgibPOI7K8h8ajIog4QuWvowxKyjtBURRCK9u","","9909627712","JK INDIA ENTERPRICE","2","","","1","0","2025-03-24 16:53:01","2025-03-24 16:53:01");
INSERT INTO users VALUES("31","dhaval@jkindia","patel.dhaval005066@gmail.com","$2y$10$TNjuTVwsg1MHIIipVRA/A.2Z4TxrtOUkw6YEbeiz2pXhRl3l.FBii","","9909922555","JK INDIA ENTERPRICE","2","","","1","0","2025-03-24 16:53:52","2025-03-24 16:53:52");
INSERT INTO users VALUES("32","dip@jkindia","dhimmardip30@gmail.com","$2y$10$M5sv0oyKBxitmqcNaDiA/ONobUVENJXQjCg.lv95I5MpX7g6MSip.","","6352788086","JK INDIA ENTERPRISE","4","1","1","1","0","2025-03-24 17:02:14","2025-04-18 16:02:17");
INSERT INTO users VALUES("33","ca@jkindia","cashahbafna@hotmail.com","$2y$10$O3hk6mMIdFfw6w73E5HYR.F.l9AhAqGM1fuDHF.TMBFuqn7EXu4Fq","","9033763820","","6","1","1","1","0","2025-04-19 16:21:32","2025-04-19 16:22:34");



CREATE TABLE `variants` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO variants VALUES("1","S","2025-03-26 15:26:18","2025-03-26 15:26:18");
INSERT INTO variants VALUES("2","M","2025-03-26 15:26:18","2025-03-26 15:26:18");
INSERT INTO variants VALUES("3","L","2025-03-26 15:26:18","2025-03-26 15:26:18");



CREATE TABLE `warehouses` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `address` text NOT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO warehouses VALUES("1","BARDOLI","8799066088","Jkindiaenterprise@gmail.com","A-126,127,128 , Seven Leaf Arcade, Dhamdod Road, Bardoli, Surat - 394601","1","2025-03-24 16:57:36","2025-10-20 16:22:07");
INSERT INTO warehouses VALUES("2","MADHI","9909594851","Jkindiaenterprise@gmail.com","HATFALIYA , SURALI , OP - GANESH MANDIR , TA - BARDOLI , DI - SURAT , GUJARAT 394340","1","2025-10-20 16:21:34","2025-10-20 16:21:53");

