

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO accounts VALUES("1","11111","Sales Account","1000","1000","this is first account","1","1","2018-12-18 02:58:02","2019-01-20 09:59:06");
INSERT INTO accounts VALUES("3","21211","Sa","","0","","0","1","2018-12-18 02:58:56","2019-01-20 09:59:06");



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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO billers VALUES("1","Dip Dhimmar","","JK INDIA ENTERPRICE","","dhimmardip30@gmail.com","6352788086","Hatfaliya, Surali, Bardoli,","Surat","Gujarat","394340","India","1","2025-03-24 16:59:32","2025-03-24 16:59:32");



CREATE TABLE `brands` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO categories VALUES("1","CRICKET BAT","20250324050421.png","","1","2025-03-24 17:04:21","2025-03-24 17:13:41");
INSERT INTO categories VALUES("2","TROPHY","20250324050959.jpg","","1","2025-03-24 17:09:59","2025-03-24 17:09:59");
INSERT INTO categories VALUES("3","GRIP","","","1","2025-03-24 17:11:45","2025-03-24 17:11:45");
INSERT INTO categories VALUES("4","GLOVES","","","1","2025-03-24 17:11:54","2025-03-24 17:11:54");
INSERT INTO categories VALUES("5","STUMPS","","","1","2025-03-24 17:12:18","2025-03-24 17:12:18");
INSERT INTO categories VALUES("6","BELLS","","","1","2025-03-24 17:12:23","2025-03-24 17:12:23");
INSERT INTO categories VALUES("7","ABDOMINAL GUARDS","","","1","2025-03-24 17:12:57","2025-03-24 17:12:57");
INSERT INTO categories VALUES("8","CRICKET KIT","","","1","2025-03-24 17:13:05","2025-03-24 17:13:05");
INSERT INTO categories VALUES("9","CRICKET BALL","","","1","2025-03-24 17:13:11","2025-03-24 17:13:25");
INSERT INTO categories VALUES("10","MEDAL","","2","1","2025-03-24 17:14:04","2025-03-24 17:14:04");
INSERT INTO categories VALUES("11","CRICKET HELMET","","","1","2025-03-29 18:04:08","2025-03-29 18:04:08");
INSERT INTO categories VALUES("12","CRICKET KIT BAG","","","1","2025-03-29 18:04:32","2025-03-29 18:04:32");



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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO customers VALUES("1","6","","KISHAN","","","9909594851","","SURALI","SURAT","","","","","","","1","2025-03-31 14:08:59","2025-03-31 14:08:59");
INSERT INTO customers VALUES("2","1","","PRINCE","","","9313099434","","MADHI","SURAT","","","","14","","","1","2025-03-31 19:04:08","2025-03-31 19:05:53");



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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




CREATE TABLE `deposits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `amount` double NOT NULL,
  `customer_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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

INSERT INTO general_settings VALUES("1","BHARATH SPORTS CO.","20250324044655.jpg","0","1","own","d/m/Y","JK INDIA ENTERPRISE","standard","1","default.css","2018-07-06 06:13:11","2025-03-24 16:48:24","prefix");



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

INSERT INTO hrm_settings VALUES("1","10:00am","6:00pm","2019-01-02 02:20:08","2019-01-02 04:20:53");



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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

INSERT INTO pos_setting VALUES("1","11","2","1","4","0","pk_test_ITN7KOYiIsHSCQ0UMRcgaYUB","sk_test_TtQQaawhEYRwa3mU9CzttrEy","2018-09-02 03:17:04","2020-04-17 13:59:54");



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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=166 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO product_purchases VALUES("1","1","26","","","","24","24","1","23.75","0","12","68.4","638.4","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("2","1","25","","","","10","10","1","169.64","0","12","203.57","1900","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("3","1","24","","","","5","5","1","38.17","0","12","22.9","213.75","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("4","1","23","","","","20","20","1","46.65","0","12","111.96","1045","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("5","1","22","","","","50","50","1","24.6","0","12","147.59","1377.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("6","1","21","","","","20","20","1","6.79","0","12","16.29","152","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("7","1","20","","","","20","20","1","80.58","0","12","193.39","1805","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("8","1","19","","","","5","5","1","84.38","0","12","50.63","472.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("9","1","18","","","","5","5","1","140.63","0","12","84.38","787.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("10","1","17","","","","10","10","1","144.64","0","12","173.57","1620","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("11","1","16","","","","25","25","1","160.71","0","12","482.14","4500","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("12","1","15","","","","15","15","1","110.89","0","12","199.61","1863","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("13","1","14","","","","15","15","1","84.38","0","12","151.88","1417.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("14","1","13","","","","15","15","1","73.93","0","12","133.07","1242","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("15","1","12","","","","5","5","1","920.31","0","12","552.19","5153.75","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("16","1","11","","","","5","5","1","1238.39","0","12","743.04","6935","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("17","1","10","","","","5","5","1","296.88","0","12","178.13","1662.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("18","1","9","","","","5","5","1","288.39","0","12","173.04","1615","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("19","1","8","","","","5","5","1","279.91","0","12","167.95","1567.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("20","1","7","","","","5","5","1","271.43","0","12","162.86","1520","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("21","1","6","","","","20","20","1","364.73","0","12","875.36","8170","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("22","1","5","","","","20","20","1","436.83","0","12","1048.39","9785","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("23","1","4","","","","10","10","1","665.85","0","12","799.02","7457.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("24","1","3","","","","10","10","1","856.7","0","12","1028.04","9595","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("25","1","2","","","","5","5","1","1535.27","0","12","921.16","8597.5","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_purchases VALUES("26","2","75","","","","12","12","1","221.19","0","18","477.76","3132","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("27","2","74","","","","12","12","1","162.08","0","18","350.08","2295","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("28","2","110","","","","12","12","1","187.5","0","18","405","2655","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("29","2","109","","","","12","12","1","155.72","0","18","336.36","2205","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("30","2","108","","","","12","12","1","104.87","0","18","226.53","1485","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("31","2","107","","","","6","6","1","108.05","0","18","116.69","765","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("32","2","106","","","","6","6","1","79.45","0","18","85.81","562.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("33","2","105","","","","6","6","1","62.29","0","18","67.27","441","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("34","2","104","","","","12","12","1","92.16","0","18","199.07","1305","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("35","2","103","","","","12","12","1","77.54","0","18","167.49","1098","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("36","2","102","","","","12","12","1","60.38","0","18","130.42","855","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("37","2","101","","","","12","12","1","92.16","0","18","199.07","1305","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("38","2","100","","","","12","12","1","77.54","0","18","167.49","1098","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("39","2","99","","","","12","12","1","60.38","0","18","130.42","855","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("40","2","98","","","","24","24","1","73.09","0","18","315.76","2070","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("41","2","97","","","","24","24","1","55.93","0","18","241.63","1584","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("42","2","96","","","","12","12","1","88.98","0","18","192.2","1260","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("43","2","95","","","","12","12","1","76.27","0","18","164.75","1080","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("44","2","94","","","","12","12","1","57.2","0","18","123.56","810","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("45","2","93","","","","12","12","1","85.81","0","18","185.34","1215","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("46","2","92","","","","12","12","1","73.09","0","18","157.88","1035","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("47","2","91","","","","12","12","1","55.93","0","18","120.81","792","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("48","2","90","","","","12","12","1","104.87","0","18","226.53","1485","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("49","2","89","","","","12","12","1","85.81","0","18","185.34","1215","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("50","2","88","","","","12","12","1","69.92","0","18","151.02","990","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("51","2","87","","","","12","12","1","101.69","0","18","219.66","1440","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("52","2","86","","","","12","12","1","85.81","0","18","185.34","1215","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("53","2","85","","","","12","12","1","62.92","0","18","135.92","891","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("54","2","84","","","","60","60","1","34.32","0","18","370.68","2430","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("55","2","83","","","","60","60","1","36.86","0","18","398.14","2610","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("56","2","82","","","","12","12","1","75","0","18","162","1062","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("57","2","81","","","","12","12","1","62.29","0","18","134.54","882","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("58","2","80","","","","12","12","1","50.21","0","18","108.46","711","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("59","2","79","","","","6","6","1","184.32","0","18","199.07","1305","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("60","2","78","","","","6","6","1","123.94","0","18","133.86","877.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("61","2","77","","","","6","6","1","98.52","0","18","106.4","697.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("62","2","76","","","","6","6","1","181.14","0","18","195.64","1282.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("63","2","73","","","","6","6","1","123.94","0","18","133.86","877.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("64","2","71","","","","6","6","1","94.07","0","18","101.59","666","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("65","2","70","","","","12","12","1","123.94","0","18","267.71","1755","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("66","2","69","","","","12","12","1","79.45","0","18","171.61","1125","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("67","2","67","","","","12","12","1","66.74","0","18","144.15","945","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("68","2","66","","","","12","12","1","41.31","0","18","89.24","585","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("69","2","64","","","","12","12","1","120.13","0","18","259.47","1701","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("70","2","62","","","","12","12","1","85.81","0","18","185.34","1215","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("71","2","60","","","","12","12","1","62.92","0","18","135.92","891","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("72","2","58","","","","4","4","1","644.7","0","18","464.19","3043","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("73","2","56","","","","4","4","1","500.64","0","18","360.46","2363","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("74","2","54","","","","4","4","1","356.57","0","18","256.73","1683","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("75","2","52","","","","4","4","1","680.72","0","18","490.12","3213","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("76","2","51","","","","4","4","1","536.65","0","18","386.39","2533","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("77","2","50","","","","4","4","1","392.58","0","18","282.66","1853","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("78","2","49","","","","4","4","1","644.7","0","18","464.19","3043","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("79","2","48","","","","4","4","1","500.64","0","18","360.46","2363","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("80","2","47","","","","4","4","1","356.57","0","18","256.73","1683","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("81","2","46","","","","4","4","1","680.72","0","18","490.12","3213","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("82","2","45","","","","4","4","1","536.65","0","18","386.39","2533","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("83","2","44","","","","4","4","1","392.58","0","18","282.66","1853","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("84","2","43","","","","1","1","1","1235.49","0","12","148.26","1383.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("85","2","42","","","","1","1","1","967.63","0","12","116.12","1083.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("86","2","40","","","","1","1","1","796.88","0","12","95.63","892.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("87","2","39","","","","1","1","1","565.85","0","12","67.9","633.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("88","2","41","","","","1","1","1","1235.49","0","12","148.26","1383.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("89","2","38","","","","1","1","1","967.63","0","12","116.12","1083.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("90","2","37","","","","1","1","1","796.88","0","12","95.63","892.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("91","2","36","","","","1","1","1","565.85","0","12","67.9","633.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("92","2","35","","","","1","1","1","2671.88","0","12","320.63","2992.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("93","2","34","","","","1","1","1","2270.09","0","12","272.41","2542.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("94","2","33","","","","1","1","1","1731.03","0","12","207.72","1938.75","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("95","2","32","","","","1","1","1","2470.98","0","12","296.52","2767.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("96","2","31","","","","1","1","1","2129.46","0","12","255.54","2385","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("97","2","30","","","","1","1","1","1774.55","0","12","212.95","1987.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("98","2","29","","","","1","1","1","2470.98","0","12","296.52","2767.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("99","2","28","","","","1","1","1","2129.46","0","12","255.54","2385","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("100","2","27","","","","1","1","1","1774.55","0","12","212.95","1987.5","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_purchases VALUES("101","3","57","","","","2","2","1","867.19","0","12","208.13","1942.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("102","3","55","","","","2","2","1","719.87","0","12","172.77","1612.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("103","3","53","","","","2","2","1","532.37","0","12","127.77","1192.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("104","3","63","","","","1","1","1","1938.62","0","12","232.63","2171.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("105","3","61","","","","1","1","1","1536.83","0","12","184.42","1721.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("106","3","59","","","","1","1","1","1135.04","0","12","136.21","1271.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("107","3","113","","","","2","2","1","2946.43","0","12","707.14","6600","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("108","3","111","","","","2","2","1","2410.71","0","12","578.57","5400","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("109","3","68","","","","2","2","1","1975.45","0","12","474.11","4425","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("110","3","65","","","","2","2","1","1640.63","0","12","393.75","3675","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("111","3","117","","","","2","2","1","2946.43","0","12","707.14","6600","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("112","3","116","","","","2","2","1","2410.71","0","12","578.57","5400","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("113","3","115","","","","2","2","1","1975.45","0","12","474.11","4425","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("114","3","114","","","","2","2","1","1640.63","0","12","393.75","3675","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("115","3","121","","","","1","1","1","2946.43","0","12","353.57","3300","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("116","3","120","","","","1","1","1","2410.71","0","12","289.29","2700","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("117","3","119","","","","1","1","1","1975.45","0","12","237.05","2212.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("118","3","118","","","","1","1","1","1640.63","0","12","196.88","1837.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("119","3","124","","","","1","1","1","1643.97","0","12","197.28","1841.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("120","3","123","","","","1","1","1","1433.04","0","12","171.96","1605","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("121","3","122","","","","1","1","1","1245.54","0","12","149.46","1395","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("122","3","127","","","","1","1","1","2671.88","0","12","320.63","2992.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("123","3","126","","","","1","1","1","2270.09","0","12","272.41","2542.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("124","3","125","","","","1","1","1","1731.03","0","12","207.72","1938.75","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("125","3","130","","","","1","1","1","3606.03","0","12","432.72","4038.75","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("126","3","129","","","","1","1","1","2675.22","0","12","321.03","2996.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("127","3","128","","","","1","1","1","2206.47","0","12","264.78","2471.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("128","3","43","","","","3","3","1","1235.49","0","12","444.78","4151.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("129","3","42","","","","3","3","1","967.63","0","12","348.35","3251.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("130","3","40","","","","3","3","1","796.88","0","12","286.88","2677.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("131","3","39","","","","3","3","1","565.85","0","12","203.71","1901.25","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("132","3","132","","","","10","10","1","102.97","0","18","185.34","1215","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("133","3","131","","","","10","10","1","72.46","0","18","130.42","855","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("134","3","134","","","","30","30","1","60.38","0","18","326.06","2137.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("135","3","133","","","","30","30","1","47.67","0","18","257.42","1687.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("136","3","138","","","","5","5","1","432.2","0","18","388.98","2550","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("137","3","137","","","","6","6","1","355.93","0","18","384.41","2520","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("138","3","136","","","","6","6","1","276.48","0","18","298.6","1957.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("139","3","135","","","","6","6","1","193.86","0","18","209.36","1372.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("140","3","140","","","","6","6","1","565.85","0","12","407.41","3802.5","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("141","3","139","","","","6","6","1","401.79","0","12","289.29","2700","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("142","3","142","","","","10","10","1","102.97","0","18","185.34","1215","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("143","3","141","","","","10","10","1","72.46","0","18","130.42","855","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_purchases VALUES("144","4","186","","","","4","4","1","512.28","0","12","245.89","2295","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("145","4","185","","","","6","6","1","378.35","0","12","272.41","2542.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("146","4","184","","","","6","6","1","297.99","0","12","214.55","2002.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("147","4","183","","","","6","6","1","666.29","0","12","479.73","4477.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("148","4","182","","","","3","3","1","1235.49","0","12","444.78","4151.25","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("149","4","181","","","","3","3","1","967.63","0","12","348.35","3251.25","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("150","4","180","","","","3","3","1","796.88","0","12","286.88","2677.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("151","4","179","","","","3","3","1","565.85","0","12","203.71","1901.25","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("152","4","178","","","","2","2","1","2460.94","0","12","590.63","5512.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("153","4","177","","","","2","2","1","1938.62","0","12","465.27","4342.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("154","4","176","","","","2","2","1","1536.83","0","12","368.84","3442.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("155","4","175","","","","2","2","1","2460.94","0","12","590.63","5512.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("156","4","174","","","","2","2","1","1940.63","0","12","465.75","4347","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("157","4","173","","","","2","2","1","1536.83","0","12","368.84","3442.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("158","4","172","","","","2","2","1","2002.23","0","12","480.54","4485","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("159","4","171","","","","2","2","1","1570.31","0","12","376.88","3517.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("160","4","170","","","","2","2","1","1195.31","0","12","286.88","2677.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("161","4","169","","","","2","2","1","970.98","0","12","233.04","2175","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("162","4","168","","","","2","2","1","2002.23","0","12","480.54","4485","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("163","4","167","","","","2","2","1","1570.31","0","12","376.88","3517.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("164","4","166","","","","2","2","1","1195.31","0","12","286.88","2677.5","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_purchases VALUES("165","4","165","","","","2","2","1","970.98","0","12","233.04","2175","2025-03-31 19:01:29","2025-03-31 19:01:29");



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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=162 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO product_warehouse VALUES("1","26","","","","1","24","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("2","25","","","","1","10","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("3","24","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("4","23","","","","1","20","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("5","22","","","","1","50","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("6","21","","","","1","20","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("7","20","","","","1","20","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("8","19","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("9","18","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("10","17","","","","1","10","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("11","16","","","","1","25","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("12","15","","","","1","15","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("13","14","","","","1","15","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("14","13","","","","1","15","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("15","12","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("16","11","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("17","10","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("18","9","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("19","8","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("20","7","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("21","6","","","","1","20","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("22","5","","","","1","20","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("23","4","","","","1","10","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("24","3","","","","1","10","","2025-03-25 19:27:02","2025-03-31 19:10:47");
INSERT INTO product_warehouse VALUES("25","2","","","","1","5","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO product_warehouse VALUES("26","75","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("27","74","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("28","110","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("29","109","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("30","108","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("31","107","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("32","106","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("33","105","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("34","104","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("35","103","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("36","102","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("37","101","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("38","100","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("39","99","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("40","98","","","","1","24","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("41","97","","","","1","24","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("42","96","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("43","95","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("44","94","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("45","93","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("46","92","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("47","91","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("48","90","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("49","89","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("50","88","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("51","87","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("52","86","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("53","85","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("54","84","","","","1","60","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("55","83","","","","1","60","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("56","82","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("57","81","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("58","80","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("59","79","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("60","78","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("61","77","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("62","76","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("63","73","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("64","71","","","","1","6","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("65","70","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("66","69","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("67","67","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("68","66","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("69","64","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("70","62","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("71","60","","","","1","12","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("72","58","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("73","56","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("74","54","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("75","52","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("76","51","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("77","50","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("78","49","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("79","48","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("80","47","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("81","46","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("82","45","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("83","44","","","","1","4","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("84","43","","","","1","4","","2025-03-31 14:47:50","2025-03-31 19:10:47");
INSERT INTO product_warehouse VALUES("85","42","","","","1","4","","2025-03-31 14:47:50","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("86","40","","","","1","4","","2025-03-31 14:47:50","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("87","39","","","","1","4","","2025-03-31 14:47:50","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("88","41","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("89","38","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("90","37","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("91","36","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("92","35","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("93","34","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("94","33","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("95","32","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("96","31","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("97","30","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("98","29","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("99","28","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("100","27","","","","1","1","","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO product_warehouse VALUES("101","57","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("102","55","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("103","53","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("104","63","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("105","61","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("106","59","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("107","113","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("108","111","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("109","68","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("110","65","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("111","117","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("112","116","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("113","115","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("114","114","","","","1","2","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("115","121","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("116","120","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("117","119","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("118","118","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("119","124","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("120","123","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("121","122","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("122","127","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("123","126","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("124","125","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("125","130","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("126","129","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("127","128","","","","1","1","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("128","132","","","","1","10","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("129","131","","","","1","10","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("130","134","","","","1","30","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("131","133","","","","1","30","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("132","138","","","","1","5","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("133","137","","","","1","6","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("134","136","","","","1","6","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("135","135","","","","1","6","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("136","140","","","","1","6","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("137","139","","","","1","6","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("138","142","","","","1","10","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("139","141","","","","1","10","","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO product_warehouse VALUES("140","186","","","","1","4","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("141","185","","","","1","6","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("142","184","","","","1","6","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("143","183","","","","1","6","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("144","182","","","","1","3","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("145","181","","","","1","3","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("146","180","","","","1","3","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("147","179","","","","1","3","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("148","178","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("149","177","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("150","176","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("151","175","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("152","174","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("153","173","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("154","172","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("155","171","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("156","170","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("157","169","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("158","168","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("159","167","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("160","166","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");
INSERT INTO product_warehouse VALUES("161","165","","","","1","2","","2025-03-31 19:01:29","2025-03-31 19:01:29");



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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=281 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO products VALUES("1","586A","2000052102255861","standard","UPCE","5","2","1","1","1","2125","4250","0","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","0","2025-03-24 18:11:46","2025-03-25 17:16:27");
INSERT INTO products VALUES("2","CB03O K/W DESTROYER GOLDEN PU POLISH","100302250002","standard","UPCE","3","1","1","1","1","1719.50","4499","5","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:32:45","2025-03-29 19:01:20");
INSERT INTO products VALUES("3","CB03T K/W BULLET SCOOP","100302250003","standard","UPCE","3","1","1","1","1","959.50","2499","10","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:38:57","2025-03-31 19:10:47");
INSERT INTO products VALUES("4","CB12EA K/W COBRA SCOOP","100302250004","standard","UPCE","3","1","1","1","1","745.75","1495","10","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:42:41","2025-03-29 19:03:54");
INSERT INTO products VALUES("5","CB07F H/W DB SUPER VK-18XL","100302250005","standard","UPCE","3","1","1","1","1","489.25","998","20","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:44:52","2025-03-29 19:02:40");
INSERT INTO products VALUES("6","CB18 H/W SUPER PRACTICE AA","100302250006","standard","UPCE","3","1","1","1","1","408.50","898","20","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 17:46:21","2025-03-29 19:04:35");
INSERT INTO products VALUES("7","CBS-8A H/W C/BAT SUPER NX-250 NO.2","100302250007","standard","UPCE","3","1","1","1","1","304","600","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 17:49:17","2025-03-25 19:27:02");
INSERT INTO products VALUES("8","CBS-8A H/W C/BAT SUPER NX-250 NO.3","100302250008","standard","UPCE","3","1","1","1","1","313.50","650","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 17:50:37","2025-03-25 19:27:02");
INSERT INTO products VALUES("9","CBS-8A H/W C/BAT SUPER NX-250 NO.4","100302250009","standard","UPCE","3","1","1","1","1","323","700","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 17:52:15","2025-03-25 19:27:02");
INSERT INTO products VALUES("10","CBS-8A H/W C/BAT SUPER NX-250 NO.5","100302250010","standard","UPCE","3","1","1","1","1","332.50","750","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:01:28","2025-03-25 19:27:02");
INSERT INTO products VALUES("11","CB01C K/W C/BAT MAX POWER W.F.COVER","100302250011","standard","UPCE","3","1","1","1","1","1387","3000","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:08:55","2025-03-25 19:27:02");
INSERT INTO products VALUES("12","CB04 K/W C/BAT CT-100 W.F.COVER","100302250012","standard","UPCE","3","1","1","1","1","1030.75","2500","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:23:26","2025-03-25 19:27:02");
INSERT INTO products VALUES("13","PCB01 C/BAT PLASTIC NO.1","100302250013","standard","UPCE","3","1","1","1","1","82.80","150","15","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:25:06","2025-03-25 19:27:02");
INSERT INTO products VALUES("14","PCB01 C/BAT PLASTIC NO.3","100302250014","standard","UPCE","3","1","1","1","1","94.5","200","15","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:26:35","2025-03-25 19:27:02");
INSERT INTO products VALUES("15","PCB01 C/BAT PLASTIC NO.5","100302250015","standard","UPCE","3","1","1","1","1","124.20","250","15","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:28:29","2025-03-25 19:27:02");
INSERT INTO products VALUES("16","PCB01 C/BAT D/B PLASTIC BLACK NO.8","100302250016","standard","UPCE","3","1","1","1","1","180","400","25","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:32:03","2025-03-25 19:27:02");
INSERT INTO products VALUES("17","6 PCB01 C/BAT D/B PLASTIC BLACK NO.8","100302250017","standard","UPCE","3","1","1","1","1","162","400","10","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:33:10","2025-03-25 19:27:02");
INSERT INTO products VALUES("18","7 PCS01 PLASTIC CRICKET STUMP SET","100302250018","standard","UPCE","3","5","1","1","1","157.50","300","5","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-25 18:36:00","2025-03-25 19:27:02");
INSERT INTO products VALUES("19","PCS02 PLASTIC CRICKET STUMP SET JR.","500302250019","standard","UPCE","3","5","1","1","1","94.50","200","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:36:54","2025-03-25 19:27:02");
INSERT INTO products VALUES("20","CS03 C/STUMP SOLDIER S/W","500302250020","standard","UPCE","3","5","1","1","1","90.25","150","20","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:39:28","2025-03-25 19:27:02");
INSERT INTO products VALUES("21","WB02 W/BAILS NATURAL POLISH","600302250021","standard","UPCE","3","6","1","1","1","7.60","25","20","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:40:44","2025-03-25 19:27:02");
INSERT INTO products VALUES("22","IG04 I/GLOVES NX-100","400302250022","standard","UPCE","3","4","1","1","1","27.55","50","50","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:41:47","2025-03-25 19:27:02");
INSERT INTO products VALUES("23","AG06 A/GUARD ARMOUR","700302250023","standard","UPCE","3","7","1","1","1","52.25","150","20","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:44:30","2025-03-25 19:27:02");
INSERT INTO products VALUES("24","AG08 A/GUARD WOMEN FENDER","700302250024","standard","UPCE","3","7","1","1","1","42.75","100","5","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:45:23","2025-03-25 19:27:02");
INSERT INTO products VALUES("25","BG06 B/GLOVES PRACTICE","400302250025","standard","UPCE","3","4","1","1","1","190","300","10","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:46:32","2025-03-25 19:27:02");
INSERT INTO products VALUES("26","TB TENIS BALL LIGHT","900302250026","standard","UPCE","3","9","1","1","1","26.60","60","24","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-25 18:47:54","2025-03-25 19:27:02");
INSERT INTO products VALUES("27","TROPHY-GOLD-GT-109-A","200402250027","standard","UPCE","4","2","1","1","1","1987.50","4000","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 11:54:14","2025-03-31 14:47:50");
INSERT INTO products VALUES("28","TROPHY-GOLD-GT-109-B","200402250028","standard","UPCE","4","2","1","1","1","2385","4800","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 11:58:44","2025-03-31 14:47:50");
INSERT INTO products VALUES("29","TROPHY-GOLD-GT-109-C","200402250029","standard","UPCE","4","2","1","1","1","2767.50","5600","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 11:59:56","2025-03-31 14:47:50");
INSERT INTO products VALUES("30","TROPHY-SILVER-GT-110-A","200402250030","standard","UPCE","4","2","1","1","1","1987.50","4000","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:08:10","2025-03-31 14:47:50");
INSERT INTO products VALUES("31","TROPHY-SILVER-GT-110-B","200402250031","standard","UPCE","4","2","1","1","1","2385.00","4800","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:17:38","2025-03-31 14:47:50");
INSERT INTO products VALUES("32","TROPHY-SILVER-GT-110-C","200402250032","standard","UPCE","4","2","1","1","1","2767.50","5550","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:19:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("33","TROPHY-SILVER-384-A","200402250033","standard","UPCE","4","2","1","1","1","1938.75","3900","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:29:06","2025-03-31 14:47:50");
INSERT INTO products VALUES("34","TROPHY-SILVER-384-B","200402250034","standard","UPCE","4","2","1","1","1","2542.50","5100","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:36:12","2025-03-31 14:47:50");
INSERT INTO products VALUES("35","TROPHY-SILVER-384-C","200402250035","standard","UPCE","4","2","1","1","1","2992.50","6000","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 12:37:37","2025-03-31 14:47:50");
INSERT INTO products VALUES("36","TROPHY-GOLD-532-A","200402250036","standard","UPCE","4","2","1","1","1","633.75","1300","1","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 13:02:15","2025-03-31 14:47:50");
INSERT INTO products VALUES("37","TROPHY-GOLD-532-B","200402250037","standard","UPCE","4","2","1","1","1","892.5","1800","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 13:49:05","2025-03-31 14:47:50");
INSERT INTO products VALUES("38","TROPHY-GOLD-532-C","200402250038","standard","UPCE","4","2","1","1","1","1083.75","2200","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:32:23","2025-03-31 14:47:50");
INSERT INTO products VALUES("39","TROPHY-GOLD/SILVER-538-A","200402250039","standard","UPCE","4","2","1","1","1","633.75","1300","4","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:42:05","2025-03-31 18:51:18");
INSERT INTO products VALUES("40","TROPHY-GOLD/SILVER-538-B","200402250040","standard","UPCE","4","2","1","1","1","892.5","1800","4","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:43:29","2025-03-31 18:51:18");
INSERT INTO products VALUES("41","TROPHY-GOLD-532-D","200402250041","standard","UPCE","4","2","1","1","1","1383.75","2800","1","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:43:31","2025-03-31 14:47:50");
INSERT INTO products VALUES("42","TROPHY-GOLD/SILVER-538-C","200402250042","standard","UPCE","4","2","1","1","1","1083.75","2200","4","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:44:37","2025-03-31 18:51:18");
INSERT INTO products VALUES("43","TROPHY-GOLD/SILVER-538-D","200402250043","standard","UPCE","4","2","1","1","1","1383.75","2800","4","1","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:45:21","2025-03-31 19:10:47");
INSERT INTO products VALUES("44","PLATE-GOLD-WITH-VELVET-BOX-3824-8&amp;amp;quot;-A","200402250044","standard","UPCE","4","2","1","1","1","463.25","950","4","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 14:46:11","2025-03-31 14:47:50");
INSERT INTO products VALUES("45","PLATE-GOLD-WITH-VELVET-BOX-3824-10&quot;-B","200402250045","standard","UPCE","4","2","1","1","1","633.25","1300","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:47:14","2025-03-31 14:47:50");
INSERT INTO products VALUES("46","PLATE-GOLD-WITH-VELVET-BOX-3824-12&quot;-C","200402250046","standard","UPCE","4","2","1","1","1","803.25","1650","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:50:10","2025-03-31 14:47:50");
INSERT INTO products VALUES("47","PLATE-SILVER-WITH-VELVET-BOX-3825-8&quot;-A","200402250047","standard","UPCE","4","2","1","1","1","420.75","850","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:51:10","2025-03-31 14:47:50");
INSERT INTO products VALUES("48","PLATE-SILVER-WITH-VELVET-BOX-3825-10&quot;-B","200402250048","standard","UPCE","4","2","1","1","1","590.75","1200","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:53:00","2025-03-31 14:47:50");
INSERT INTO products VALUES("49","PLATE-SILVER-WITH-VELVET-BOX-3825-12&quot;-C","200402250049","standard","UPCE","4","2","1","1","1","760.75","1550","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:53:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("50","PLATE-GOLD-WITH-VELVET-BOX-3826-8&quot;-A","200402250050","standard","UPCE","4","2","1","1","1","463.25","950","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 14:56:35","2025-03-31 14:47:50");
INSERT INTO products VALUES("51","PLATE-GOLD-WITH-VELVET-BOX-3826-10&quot;-B","200402250051","standard","UPCE","4","2","1","1","1","633.25","1300","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:01:04","2025-03-31 14:47:50");
INSERT INTO products VALUES("52","PLATE-GOLD-WITH-VELVET-BOX-3826-12&quot;-C","200402250052","standard","UPCE","4","2","1","1","1","803.25","1650","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:17:05","2025-03-31 14:47:50");
INSERT INTO products VALUES("53","GOLD TROPHY MCG 209. A","200402250053","standard","UPCE","4","2","1","1","1","596.25","1200","2","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:17:40","2025-03-31 18:51:18");
INSERT INTO products VALUES("54","PLATE-GOLD-WITH-VELVET-BOX-3827-8&quot;-A","200402250054","standard","UPCE","4","2","1","1","1","420.75","850","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:18:11","2025-03-31 14:47:50");
INSERT INTO products VALUES("55","GOLD TROPHY MCG 209. B","200402250055","standard","UPCE","4","2","1","1","1","806.25","1650","2","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:18:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("56","PLATE-GOLD-WITH-VELVET-BOX-3827-10&quot;-B","200402250056","standard","UPCE","4","2","1","1","1","590.75","1200","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:18:51","2025-03-31 14:47:50");
INSERT INTO products VALUES("57","GOLD TROPHY MCG 209. C","200402250057","standard","UPCE","4","2","1","1","1","971.25","1950","2","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:19:33","2025-03-31 18:51:18");
INSERT INTO products VALUES("58","PLATE-GOLD-WITH-VELVET-BOX-3827-12&quot;-C","200402250058","standard","UPCE","4","2","1","1","1","760.75","1650","4","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:20:10","2025-03-31 14:47:50");
INSERT INTO products VALUES("59","TROPHY 262. A GOLD","200402250059","standard","UPCE","4","2","1","1","1","1271.25","2550","1","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:20:31","2025-03-31 18:51:18");
INSERT INTO products VALUES("60","TROPHY 6117. A GOLD","200402250060","standard","UPCE","4","2","1","1","1","74.25","150","12","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:21:03","2025-03-31 14:47:50");
INSERT INTO products VALUES("61","TROPHY 262. B GOLD","200402250061","standard","UPCE","4","2","1","1","1","1721.25","3450","1","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:21:18","2025-03-31 18:51:18");
INSERT INTO products VALUES("62","TROPHY 6117. B GOLD","200402250062","standard","UPCE","4","2","1","1","1","101.25","210","12","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:21:49","2025-03-31 14:47:50");
INSERT INTO products VALUES("63","TROPHY 262. C GOLD","200402250063","standard","UPCE","4","2","1","1","1","2171.25","4350","1","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:22:15","2025-03-31 18:51:18");
INSERT INTO products VALUES("64","TROPHY 6117. C GOLD","200402250064","standard","UPCE","4","2","1","1","1","141.75","300","12","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:22:35","2025-03-31 14:47:50");
INSERT INTO products VALUES("65","TROPHY 310. A","200402250065","standard","UPCE","4","2","1","1","1","1837.5","3700","2","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:22:57","2025-03-31 18:51:18");
INSERT INTO products VALUES("66","TROPHY 6123. A GOLD","200402250066","standard","UPCE","4","2","1","1","1","48.75","100","12","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:23:15","2025-03-31 14:47:50");
INSERT INTO products VALUES("67","TROPHY 6123. B GOLD","200402250067","standard","UPCE","4","2","1","1","1","78.75","160","12","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:24:08","2025-03-31 14:47:50");
INSERT INTO products VALUES("68","TROPHY 310. B","200402250068","standard","UPCE","4","2","1","1","1","2212.5","4450","2","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:24:18","2025-03-31 18:51:18");
INSERT INTO products VALUES("69","TROPHY 6123. C GOLD","200402250069","standard","UPCE","4","2","1","1","1","93.75","200","12","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:24:48","2025-03-31 14:47:50");
INSERT INTO products VALUES("70","TROPHY 6123. D GOLD","200402250070","standard","UPCE","4","2","1","1","1","146.25","300","12","1","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:25:28","2025-03-31 14:47:50");
INSERT INTO products VALUES("71","TROPHY 6132. B   GOLD","200402250071","standard","UPCE","4","2","1","1","1","111","230","6","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:26:07","2025-03-31 14:47:50");
INSERT INTO products VALUES("72","1901A","20113003250072","standard","UPCE","11","2","1","1","1","1000","2000","0","","","","","","1","1","zummXD2dvAtI.png","","1","","","","","","","","","this is test product with variant","0","2025-03-26 15:26:18","2025-03-26 15:26:44");
INSERT INTO products VALUES("73","TROPHY 6132. C GOLD","200402250073","standard","UPCE","4","2","1","1","1","146.25","300","6","1","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:26:59","2025-03-31 14:47:50");
INSERT INTO products VALUES("74","WINDOW-TROPHY-7311-A","200402250074","standard","UPCE","4","2","1","1","1","191.25","400","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:31:28","2025-03-31 14:47:50");
INSERT INTO products VALUES("75","WINDOW-TROPHY-7311-B","200402250075","standard","UPCE","4","2","1","1","1","261","550","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:31:30","2025-03-31 14:47:50");
INSERT INTO products VALUES("76","TROPHY 6132. D GOLD","200402250076","standard","UPCE","4","2","1","1","1","213.75","440","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("77","TROPHY 6133. B GOLD","200402250077","standard","UPCE","4","2","1","1","1","116.25","240","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("78","TROPHY 6133. C GOLD","200402250078","standard","UPCE","4","2","1","1","1","146.25","300","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("79","TROPHY 6133. D GOLD","200402250079","standard","UPCE","4","2","1","1","1","217.5","440","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("80","TROPHY 6215. A","200402250080","standard","UPCE","4","2","1","1","1","59.25","120","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("81","TROPHY 6215. B","200402250081","standard","UPCE","4","2","1","1","1","73.5","150","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("82","TROPHY 6215. C","200402250082","standard","UPCE","4","2","1","1","1","88.5","180","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("83","GOLD 6218. A","200402250083","standard","UPCE","4","2","1","1","1","43.5","90","60","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("84","TROPHY 6220. A","200402250084","standard","UPCE","4","2","1","1","1","40.5","90","60","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("85","TROPHY 6225. A","200402250085","standard","UPCE","4","2","1","1","1","74.25","150","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("86","TROPHY 6225. B","200402250086","standard","UPCE","4","2","1","1","1","101.25","200","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("87","TROPHY 6225. C","200402250087","standard","UPCE","4","2","1","1","1","120","250","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("88","TROPHY-GOLD-6326-A","200402250088","standard","UPCE","4","2","1","1","1","82.5","170","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("89","TROPHY-GOLD-6326-B","200402250089","standard","UPCE","4","2","1","1","1","101.25","210","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("90","TROPHY-GOLD-6326-C","200402250090","standard","UPCE","4","2","1","1","1","123.75","250","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("91","TROPHY-GOLD-6327-A","200402250091","standard","UPCE","4","2","1","1","1","66","150","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("92","TROPHY-GOLD-6327-B","200402250092","standard","UPCE","4","2","1","1","1","86.25","180","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("93","TROPHY-GOLD-6327-C","200402250093","standard","UPCE","4","2","1","1","1","101.25","210","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("94","TROPHY-GOLD-6328-A","200402250094","standard","UPCE","4","2","1","1","1","67.5","150","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("95","TROPHY-GOLD-6328-B","200402250095","standard","UPCE","4","2","1","1","1","90","180","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("96","TROPHY-GOLD-6328-C","200402250096","standard","UPCE","4","2","1","1","1","105","210","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("97","TROPHY-GOLD-6334-A","200402250097","standard","UPCE","4","2","1","1","1","66","140","24","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("98","TROPHY-GOLD-6334-B","200402250098","standard","UPCE","4","2","1","1","1","86.25","180","24","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("99","TROPHY-GOLD-6354-A","200402250099","standard","UPCE","4","2","1","1","1","71.25","150","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("100","TROPHY-GOLD-6354-B","200402250100","standard","UPCE","4","2","1","1","1","91.5","200","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("101","TROPHY-GOLD-6354-C","200402250101","standard","UPCE","4","2","1","1","1","108.75","250","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("102","TROPHY-GOLD-6357-A","200402250102","standard","UPCE","4","2","1","1","1","71.25","150","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("103","TROPHY-GOLD-6357-B","200402250103","standard","UPCE","4","2","1","1","1","91.5","200","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("104","TROPHY-GOLD-6357-C","200402250104","standard","UPCE","4","2","1","1","1","108.75","250","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("105","TROPHY-GOLD-6360-A","200402250105","standard","UPCE","4","2","1","1","1","73.5","150","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("106","TROPHY-GOLD-6360-B","200402250106","standard","UPCE","4","2","1","1","1","93.75","200","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("107","TROPHY-GOLD-6360-C","200402250107","standard","UPCE","4","2","1","1","1","127.5","250","6","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("108","WINDOW-TROPHY-7305-A","200402250108","standard","UPCE","4","2","1","1","1","123.75","250","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("109","WINDOW-TROPHY-7305-B","200402250109","standard","UPCE","4","2","1","1","1","183.75","400","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("110","WINDOW-TROPHY-7305-C","200402250110","standard","UPCE","4","2","1","1","1","221.25","450","12","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 15:38:53","2025-03-31 14:47:50");
INSERT INTO products VALUES("111","TROPHY 310. C","200402250111","standard","UPCE","4","2","1","1","1","2700","5400","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 15:54:51","2025-03-31 18:51:18");
INSERT INTO products VALUES("112","TROPHY 11111. D GOLD","200402250112","standard","UPCE","4","2","1","1","1","213.75","450","0","","","","","","1","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:44:30","2025-03-27 13:25:15");
INSERT INTO products VALUES("113","TROPHY 310. D","200402250113","standard","UPCE","4","2","1","1","1","3300","6600","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("114","TROPHY 311. A","200402250114","standard","UPCE","4","2","1","1","1","1837.5","3700","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("115","TROPHY 311. B","200402250115","standard","UPCE","4","2","1","1","1","2212.5","4450","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("116","TROPHY 311. C","200402250116","standard","UPCE","4","2","1","1","1","2700","5400","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("117","TROPHY 311. D","200402250117","standard","UPCE","4","2","1","1","1","3300","6600","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("118","TROPHY-GOLD/SILVER-313-A","200402250118","standard","UPCE","4","2","1","1","1","1837.5","3700","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("119","TROPHY-GOLD/SILVER-313-B","200402250119","standard","UPCE","4","2","1","1","1","2212.5","4450","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("120","TROPHY-GOLD/SILVER-313-C","200402250120","standard","UPCE","4","2","1","1","1","2700","5400","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("121","TROPHY-GOLD/SILVER-313-D","200402250121","standard","UPCE","4","2","1","1","1","3300","6600","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("122","TROPHY 353. A","200402250122","standard","UPCE","4","2","1","1","1","1395","2800","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("123","TROPHY 353. B","200402250123","standard","UPCE","4","2","1","1","1","1605","3250","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("124","TROPHY 353. C","200402250124","standard","UPCE","4","2","1","1","1","1841.25","3700","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("125","TROPHY-GOLD-383-A","200402250125","standard","UPCE","4","2","1","1","1","1938.75","3900","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("126","TROPHY-GOLD-383-B","200402250126","standard","UPCE","4","2","1","1","1","2542.5","5100","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("127","TROPHY-GOLD-383-C","200402250127","standard","UPCE","4","2","1","1","1","2992.5","6000","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("128","TROPHY-GOLD/SILVER-527-A","200402250128","standard","UPCE","4","2","1","1","1","2471.25","4950","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("129","TROPHY-GOLD/SILVER-527-B","200402250129","standard","UPCE","4","2","1","1","1","2996.25","6000","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("130","TROPHY-GOLD/SILVER-527-C","200402250130","standard","UPCE","4","2","1","1","1","4038.75","8100","1","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("131","Trophy 5527. A","200402250131","standard","UPCE","4","2","1","1","1","85.5","200","10","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("132","Trophy 5527. B","200402250132","standard","UPCE","4","2","1","1","1","121.5","250","10","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("133","TROPHY 6127. A GOLD","200402250133","standard","UPCE","4","2","1","1","1","56.25","120","30","","","","","","3","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("134","TROPHY 6127. B GOLD","200402250134","standard","UPCE","4","2","1","1","1","71.25","150","30","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("135","TROPHY 5573. A","200402250135","standard","UPCE","4","2","1","1","1","228.75","500","6","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("136","TROPHY 5573. B","200402250136","standard","UPCE","4","2","1","1","1","326.25","700","6","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("137","TROPHY 5573. C","200402250137","standard","UPCE","4","2","1","1","1","420","850","6","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("138","TROPHY 5573. D","200402250138","standard","UPCE","4","2","1","1","1","510","1050","5","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("139","TROPHY-GOLD-2154-A","200402250139","standard","UPCE","4","2","1","1","1","450","900","6","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("140","TROPHY-GOLD-2154-B","200402250140","standard","UPCE","4","2","1","1","1","633.75","1300","6","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("141","TROPHY-GOLD-2168-A","200402250141","standard","UPCE","4","2","1","1","1","85.5","200","10","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("142","TROPHY-GOLD-2168-B","200402250142","standard","UPCE","4","2","1","1","1","121.5","250","10","","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 16:49:32","2025-03-31 18:51:18");
INSERT INTO products VALUES("143","TROPHY-GOLD-SILVER-503-A","200402250143","standard","UPCE","4","2","1","1","1","1087.5","2200","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33");
INSERT INTO products VALUES("144","TROPHY-GOLD-SILVER-503-B","200402260144","standard","UPCE","4","2","1","1","1","1338.75","2700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33");
INSERT INTO products VALUES("145","TROPHY-GOLD-SILVER-503-C","200402270145","standard","UPCE","4","2","1","1","1","1758.75","3550","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33");
INSERT INTO products VALUES("146","TROPHY-GOLD-SILVER-503-D","200402280146","standard","UPCE","4","2","1","1","1","2242.5","4500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:33");
INSERT INTO products VALUES("147","TROPHY-ROSE-GOLD-SILVER-504-A","200402290147","standard","UPCE","4","2","1","1","1","1087.5","2200","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22");
INSERT INTO products VALUES("148","TROPHY-ROSE-GOLD-SILVER-504-B","200402300148","standard","UPCE","4","2","1","1","1","1338.75","2700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22");
INSERT INTO products VALUES("149","TROPHY-ROSE-GOLD-SILVER-504-C","200402310149","standard","UPCE","4","2","1","1","1","1758.75","3550","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22");
INSERT INTO products VALUES("150","TROPHY-ROSE-GOLD-SILVER-504-D","200402320150","standard","UPCE","4","2","1","1","1","2242.5","4500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:22");
INSERT INTO products VALUES("151","TROPHY-GOLD-510-A","200402330151","standard","UPCE","4","2","1","1","1","1721.25","3450","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:47");
INSERT INTO products VALUES("152","TROPHY-GOLD-510-B","200402340152","standard","UPCE","4","2","1","1","1","2173.5","4350","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:47");
INSERT INTO products VALUES("153","TROPHY-GOLD-510-C","200402350153","standard","UPCE","4","2","1","1","1","2756.25","5550","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:47");
INSERT INTO products VALUES("154","TROPHY-GOLD-SILVER-512-A","200402360154","standard","UPCE","4","2","1","1","1","1721.25","3450","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:54");
INSERT INTO products VALUES("155","TROPHY-GOLD-SILVER-512-B","200402370155","standard","UPCE","4","2","1","1","1","2171.25","4350","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:54");
INSERT INTO products VALUES("156","TROPHY-GOLD-SILVER-512-C","200402380156","standard","UPCE","4","2","1","1","1","2756.25","5550","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:54");
INSERT INTO products VALUES("157","TROPHY-ROSE/GOLD-SILVER-544-A","200402390157","standard","UPCE","4","2","1","1","1","633.75","1300","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11");
INSERT INTO products VALUES("158","TROPHY-ROSE/GOLD-SILVER-544-B","200402400158","standard","UPCE","4","2","1","1","1","892.5","1800","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11");
INSERT INTO products VALUES("159","TROPHY-ROSE/GOLD-SILVER-544-C","200402410159","standard","UPCE","4","2","1","1","1","1083.75","2200","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11");
INSERT INTO products VALUES("160","TROPHY-ROSE/GOLD-SILVER-544-D","200402420160","standard","UPCE","4","2","1","1","1","1383.75","2800","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:11");
INSERT INTO products VALUES("161","TROPHY-GOLD-2154-C","200402430161","standard","UPCE","4","2","1","1","1","746.25","1500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:06:35");
INSERT INTO products VALUES("162","TROPHY 5081 A","200402440162","standard","UPCE","4","2","1","1","1","333.75","700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:05:01");
INSERT INTO products VALUES("163","TROPHY 5081 B","200402450163","standard","UPCE","4","2","1","1","1","423.75","850","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:04:39");
INSERT INTO products VALUES("164","TROPHY 5081 C","200402460164","standard","UPCE","4","2","1","1","1","573.75","1150","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-26 17:01:32","2025-03-26 17:04:39");
INSERT INTO products VALUES("165","TROPHY-GOLD-SILVER-503-A","200402250165","standard","UPCE","4","2","1","1","1","1087.5","2200","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("166","TROPHY-GOLD-SILVER-503-B","200402250166","standard","UPCE","4","2","1","1","1","1338.75","2700","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("167","TROPHY-GOLD-SILVER-503-C","200402250167","standard","UPCE","4","2","1","1","1","1758.75","3550","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("168","TROPHY-GOLD-SILVER-503-D","200402250168","standard","UPCE","4","2","1","1","1","2242.5","4500","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("169","TROPHY-ROSE-GOLD-SILVER-504-A","200402250169","standard","UPCE","4","2","1","1","1","1087.5","2200","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("170","TROPHY-ROSE-GOLD-SILVER-504-B","200402250170","standard","UPCE","4","2","1","1","1","1338.75","2700","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("171","TROPHY-ROSE-GOLD-SILVER-504-C","200402250171","standard","UPCE","4","2","1","1","1","1758.75","3550","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("172","TROPHY-ROSE-GOLD-SILVER-504-D","200402250172","standard","UPCE","4","2","1","1","1","2242.5","4500","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("173","TROPHY-GOLD-510-A","200402250173","standard","UPCE","4","2","1","1","1","1721.25","3450","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("174","TROPHY-GOLD-510-B","200402250174","standard","UPCE","4","2","1","1","1","2173.5","4350","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("175","TROPHY-GOLD-510-C","200402250175","standard","UPCE","4","2","1","1","1","2756.25","5550","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("176","TROPHY-GOLD-SILVER-512-A","200402250176","standard","UPCE","4","2","1","1","1","1721.25","3450","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("177","TROPHY-GOLD-SILVER-512-B","200402250177","standard","UPCE","4","2","1","1","1","2171.25","4350","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("178","TROPHY-GOLD-SILVER-512-C","200402250178","standard","UPCE","4","2","1","1","1","2756.25","5550","2","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("179","TROPHY-ROSE/GOLD-SILVER-544-A","200402250179","standard","UPCE","4","2","1","1","1","633.75","1300","3","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("180","TROPHY-ROSE/GOLD-SILVER-544-B","200402250180","standard","UPCE","4","2","1","1","1","892.5","1800","3","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("181","TROPHY-ROSE/GOLD-SILVER-544-C","200402250181","standard","UPCE","4","2","1","1","1","1083.75","2200","3","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("182","TROPHY-ROSE/GOLD-SILVER-544-D","200402250182","standard","UPCE","4","2","1","1","1","1383.75","2800","3","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("183","TROPHY-GOLD-2154-C","200402430183","standard","UPCE","4","2","1","1","1","746.25","1500","6","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("184","TROPHY 5081 A","200402250184","standard","UPCE","4","2","1","1","1","333.75","700","6","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("185","TROPHY 5081 B","200402250185","standard","UPCE","4","2","1","1","1","423.75","850","6","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("186","TROPHY 5081 C","200402250186","standard","UPCE","4","2","1","1","1","573.75","1150","4","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:08:12","2025-03-31 19:01:29");
INSERT INTO products VALUES("187","3005 A TROPHY","200502250187","standard","UPCE","5","2","1","1","1","2250","4500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("188","3005 B TROPHY","200502250188","standard","UPCE","5","2","1","1","1","3000","6000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("189","3005 C TROPHY","200502250189","standard","UPCE","5","2","1","1","1","3938","7900","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("190","924   4&amp;quot; GOLD CUP","200502250190","standard","UPCE","5","2","1","1","1","60","100","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-03-29 21:01:13");
INSERT INTO products VALUES("191","IC CUP","200502250191","standard","UPCE","5","2","1","1","1","850","1700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("192","3043 A TROPHY","200502250192","standard","UPCE","5","2","1","1","1","1350","2700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("193","3043 B TROPHY","200502250193","standard","UPCE","5","2","1","1","1","1990","4000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("194","KHI 3021 G S B","200502250194","standard","UPCE","5","2","1","1","1","1890","3800","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("195","CUS TROPHY G S","200502250195","standard","UPCE","5","2","1","1","1","3200","6400","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("196","CUP CHITAI A","200502250196","standard","UPCE","5","2","1","1","1","850","1700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("197","CUP CHITAI B","200502250197","standard","UPCE","5","2","1","1","1","1950","3900","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("198","KHI CUP A","200502250198","standard","UPCE","5","2","1","1","1","2625","5250","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("199","KHI CUP B","200502250199","standard","UPCE","5","2","1","1","1","3375","6750","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("200","KHI CUP C","200502250200","standard","UPCE","5","2","1","1","1","5250","10500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("201","4002 TROPHY","200502250201","standard","UPCE","5","2","1","1","1","188","400","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("202","KHI LOTUS LEAF A","200502250202","standard","UPCE","5","2","1","1","1","3000","6000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("203","KHI LOTUS LEAF B","200502250203","standard","UPCE","5","2","1","1","1","3500","7000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("204","1966 A TROPHY","200502250204","standard","UPCE","5","2","1","1","1","575","1150","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("205","1788 A TROPHY","200502250205","standard","UPCE","5","2","1","1","1","475","950","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("206","1784 A TROPHY","200502250206","standard","UPCE","5","2","1","1","1","288","600","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("207","1784 B TROPHY","200502250207","standard","UPCE","5","2","1","1","1","350","700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("208","1784 C TROPHY","200502250208","standard","UPCE","5","2","1","1","1","438","900","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("209","1785 A TROPHY","200502250209","standard","UPCE","5","2","1","1","1","288","600","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("210","1785 B TROPHY","200502250210","standard","UPCE","5","2","1","1","1","350","700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("211","1785 C TROPHY","200502250211","standard","UPCE","5","2","1","1","1","438","900","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("212","22406 C TROPHY","200502250212","standard","UPCE","5","2","1","1","1","835","1700","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("213","22368 TROPHY","200502250213","standard","UPCE","5","2","1","1","1","220","450","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("214","3021 C TROPHY","200502250214","standard","UPCE","5","2","1","1","1","4000","8000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("215","3021 B TROPHY","200502250215","standard","UPCE","5","2","1","1","1","2250","4500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("216","3021 A TROPHY","200502250216","standard","UPCE","5","2","1","1","1","1750","3500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("217","22304 TROPHY","200502250217","standard","UPCE","5","2","1","1","1","750","1500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("218","22405 B TROPHY","200502250218","standard","UPCE","5","2","1","1","1","680","1400","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("219","22405 C TROPHY","200502250219","standard","UPCE","5","2","1","1","1","910","1850","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("220","22406 A TROPHY","200502250220","standard","UPCE","5","2","1","1","1","485","1000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("221","22406 B TROPHY","200502250221","standard","UPCE","5","2","1","1","1","635","1300","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("222","1865 TROPHY","200502250222","standard","UPCE","5","2","1","1","1","363","750","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("223","2685 A TROPHY","200502250223","standard","UPCE","5","2","1","1","1","1494","3000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("224","2685 B TROPHY","200502250224","standard","UPCE","5","2","1","1","1","1931","3900","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("225","2685 C TROPHY","200502250225","standard","UPCE","5","2","1","1","1","2313","4650","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("226","2685 D TROPHY","200502250226","standard","UPCE","5","2","1","1","1","2688","5400","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("227","2680 AA TROPHY","200502250227","standard","UPCE","5","2","1","1","1","400","800","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("228","2680 A TROPHY","200502250228","standard","UPCE","5","2","1","1","1","550","1100","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("229","22405 A TROPHY","200502250229","standard","UPCE","5","2","1","1","1","520","1050","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("230","3048 A TROPHY","200502250230","standard","UPCE","5","2","1","1","1","2800","5600","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("231","3048 B TROPHY","200502250231","standard","UPCE","5","2","1","1","1","3700","7400","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("232","3043 C TROPHY ","200502250232","standard","UPCE","5","2","1","1","1","2360","4750","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("233","568 A TROPHY","200502250233","standard","UPCE","5","2","1","1","1","2125","4250","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("234","568 B TROPHY","200502250234","standard","UPCE","5","2","1","1","1","2750","5500","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("235","568 C TROPHY","200502250235","standard","UPCE","5","2","1","1","1","3500","7000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("236","3005 AA TROPHY","200502250236","standard","UPCE","5","2","1","1","1","1719","3450","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("237","1872 TROPHY","200502250237","standard","UPCE","5","2","1","1","1","531","1100","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("238","3005 E TROPHY","200502250238","standard","UPCE","5","2","1","1","1","6650","13300","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("239","3005 F TROPHY","200502250239","standard","UPCE","5","2","1","1","1","9175","18350","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("240","JK CHAMPION TROPHY","200502250240","standard","UPCE","5","2","1","1","1","6000","12000","0","","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-26 17:55:10","2025-03-26 17:56:57");
INSERT INTO products VALUES("241","CUP-3&quot;","200502250241","standard","UPCE","5","2","1","1","1","40","80","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-26 17:55:10","2025-03-29 21:00:54");
INSERT INTO products VALUES("242","22303 TROPHY","200502250242","standard","UPCE","5","2","1","1","1","550","1100","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-27 17:56:21","2025-03-27 17:56:21");
INSERT INTO products VALUES("243","22303 TROPHY","200502250243","standard","UPCE","5","2","1","1","1","550","1100","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","0","2025-03-27 17:56:21","2025-03-27 17:56:39");
INSERT INTO products VALUES("244","SS MAGNUM","100103250244","standard","UPCE","1","1","1","1","1","3240","5400","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:14:56","2025-03-29 16:14:56");
INSERT INTO products VALUES("245","SS SUPER POWER","100103250245","standard","UPCE","1","1","1","1","1","5940","9900","0","0","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:16:39","2025-03-29 16:16:39");
INSERT INTO products VALUES("246","SS POWER PLAY","100103250246","standard","UPCE","1","1","1","1","1","4860","8100","0","-1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:18:18","2025-03-29 16:18:18");
INSERT INTO products VALUES("247","SS POWER KW","100103250247","standard","UPCE","1","1","1","1","1","1566","2610","0","-4","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:19:59","2025-03-29 16:19:59");
INSERT INTO products VALUES("248","SS SKY STUNNER KW","100103250248","standard","UPCE","1","1","1","1","1","1596","2660","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:25:19","2025-03-29 16:25:19");
INSERT INTO products VALUES("249","SS KLASSEN BLADE (SCOOP)","100103250249","standard","UPCE","1","1","1","1","1","1728","2880","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:31:10","2025-03-29 16:31:10");
INSERT INTO products VALUES("250","SS SOFT PRO PLAYERS SCOOP","100103250250","standard","UPCE","1","1","1","1","1","1560","3000","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:34:46","2025-03-29 16:34:46");
INSERT INTO products VALUES("251","SS PLAYERS JUMBO KW","100103250251","standard","UPCE","1","1","1","1","1","1716","3300","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:36:38","2025-03-29 16:36:38");
INSERT INTO products VALUES("252","SS SOFT PRO PLAYERS WITH FIBER SCOOP","100103250252","standard","UPCE","1","1","1","1","1","1300","2500","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:39:45","2025-03-29 16:39:45");
INSERT INTO products VALUES("253","BAT SS TILAK VERMA KW(NP)","100103250253","standard","UPCE","1","1","1","1","1","1596","2660","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:41:08","2025-03-29 16:41:08");
INSERT INTO products VALUES("254","BAT SS JADDU KW (NP)","100103250254","standard","UPCE","1","1","1","1","1","1596","2660","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:42:26","2025-03-29 16:42:26");
INSERT INTO products VALUES("255","SS KASHMIR WILLOW KIT FULL","800103250255","standard","UPCE","1","8","1","1","1","3819.20","6160","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 16:57:51","2025-03-29 16:57:51");
INSERT INTO products VALUES("256","SS PRINCE HELMET","110103250256","standard","UPCE","1","11","1","1","1","843.20","1360","0","0","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 18:07:05","2025-03-29 18:07:05");
INSERT INTO products VALUES("257","SS CLASSIC DUFFLE BAG","100103250257","standard","UPCE","1","1","1","1","1","589","950","0","-2","","","","","3","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 18:11:25","2025-03-29 18:11:25");
INSERT INTO products VALUES("258","K/W SPG LEATHER PREMIUM","100703250258","standard","UPCE","7","1","1","1","1","2000","4999","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-03-29 19:41:25");
INSERT INTO products VALUES("259","K/W SPG LEATHER SPECIAL","100703250259","standard","UPCE","7","1","1","1","1","1500","3999","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-03-29 19:46:21");
INSERT INTO products VALUES("260","K/W SPG KATHUA SPECIAL","100703250260","standard","UPCE","7","1","1","1","1","1050","2299","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-03-29 19:45:33");
INSERT INTO products VALUES("261","K/W SPG KATHUA BURNED","100703250261","standard","UPCE","7","1","1","1","1","800","1699","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:40:40","2025-03-29 20:27:50");
INSERT INTO products VALUES("262","K/W SPG KATHUA SPECIAL GRADE 2","100703250262","standard","UPCE","7","1","1","1","1","1050","1999","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 19:49:27","2025-03-29 20:28:21");
INSERT INTO products VALUES("263","MUMBAI","200502250263","standard","UPCE","5","2","1","1","1","850","3500","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 20:43:59","2025-03-29 20:43:59");
INSERT INTO products VALUES("264","CROWN","200502250264","standard","UPCE","5","2","1","1","1","1950","8000","0","1","","","","","2","2","zummXD2dvAtI.png","","","","","","","","","","","","1","2025-03-29 20:45:47","2025-03-29 20:45:47");
INSERT INTO products VALUES("265","3047 A TROPHY","200503250265","standard","UPCE","5","2","1","1","1","2540","5100","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:06:41","2025-03-29 21:14:07");
INSERT INTO products VALUES("266","3047 B TROPHY","200503250266","standard","UPCE","5","2","1","1","1","2815","5650","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:06:41","2025-03-29 21:15:49");
INSERT INTO products VALUES("267","3047 C TROPHY","200503250267","standard","UPCE","5","2","1","1","1","3575","7150","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:16:06");
INSERT INTO products VALUES("268","3031 A TROPHY","200503250268","standard","UPCE","5","2","1","1","1","4800","9600","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:16:40");
INSERT INTO products VALUES("269","3031 B TROPHY","200503250269","standard","UPCE","5","2","1","1","1","6200","12400","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:16:53");
INSERT INTO products VALUES("270","2292 A TROPHY","200503250270","standard","UPCE","5","2","1","1","1","1670","3350","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:18:52");
INSERT INTO products VALUES("271","2292 B TROPHY","200503250271","standard","UPCE","5","2","1","1","1","2190","4400","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:18:42");
INSERT INTO products VALUES("272","2292 C TROPHY","200503250272","standard","UPCE","5","2","1","1","1","2920","5850","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:18:31");
INSERT INTO products VALUES("273","2291 A TROPHY","200503250273","standard","UPCE","5","2","1","1","1","1620","3250","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:17:07");
INSERT INTO products VALUES("274","2291 B TROPHY","200503250274","standard","UPCE","5","2","1","1","1","2120","4250","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:17:55");
INSERT INTO products VALUES("275","2291 C TROPHY","200503250275","standard","UPCE","5","2","1","1","1","2820","5650","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:17:39");
INSERT INTO products VALUES("276","537 B TROPHY","200503250276","standard","UPCE","5","2","1","1","1","1188","2400","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:20:19");
INSERT INTO products VALUES("277","537 C TROPHY","200503250277","standard","UPCE","5","2","1","1","1","1419","2850","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:20:25");
INSERT INTO products VALUES("278","503 C TROPHY","200503250278","standard","UPCE","5","2","1","1","1","4875","9750","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:20:54");
INSERT INTO products VALUES("279","503 B TROPHY","200503250279","standard","UPCE","5","2","1","1","1","4150","8300","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:20:44");
INSERT INTO products VALUES("280","503 A TROPHY","200503250280","standard","UPCE","5","2","1","1","1","2894","5800","0","","","","","","2","2","zummXD2dvAtI.png","","","","0","","0","","","","","","1","2025-03-29 21:09:10","2025-03-29 21:20:36");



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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO purchases VALUES("1","pr-20250325-072702","1","1","1","25","334","0","8688.56","81092.9","12","9731.15","","1041.95","91866","0","1","1","","","2025-03-25 19:27:02","2025-03-25 19:27:02");
INSERT INTO purchases VALUES("2","pr-20250331-024750","1","1","2","75","683","0","16630.58","117873.75","18","21217.27","","8600","147691.02","0","1","1","","PACKAGE(shipping cost) = 8800,
Here, product are having 12 and 18 percent tax rate but selected 18 due to multiple option not available.","2025-03-31 14:47:50","2025-03-31 14:47:50");
INSERT INTO purchases VALUES("3","pr-20250331-065118","1","1","2","43","185","0","13260.62","116831.25","18","21029.63","","5005.13","142866.01","0","1","1","","PACKAGE(shipping cost) = 9350, Here, product are having 12 and 18 percent tax rate but selected 18 due to multiple option not available.","2025-03-31 18:51:18","2025-03-31 18:51:18");
INSERT INTO purchases VALUES("4","pr-20250331-070129","1","1","2","22","62","0","8100.94","75608.25","12","9072.99","","6490","91171.24","0","1","1","","","2025-03-31 19:01:29","2025-03-31 19:01:29");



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
INSERT INTO role_has_permissions VALUES("4","2");
INSERT INTO role_has_permissions VALUES("4","4");
INSERT INTO role_has_permissions VALUES("5","1");
INSERT INTO role_has_permissions VALUES("5","2");
INSERT INTO role_has_permissions VALUES("6","1");
INSERT INTO role_has_permissions VALUES("6","2");
INSERT INTO role_has_permissions VALUES("6","4");
INSERT INTO role_has_permissions VALUES("7","1");
INSERT INTO role_has_permissions VALUES("7","2");
INSERT INTO role_has_permissions VALUES("7","4");
INSERT INTO role_has_permissions VALUES("8","1");
INSERT INTO role_has_permissions VALUES("8","2");
INSERT INTO role_has_permissions VALUES("8","4");
INSERT INTO role_has_permissions VALUES("9","1");
INSERT INTO role_has_permissions VALUES("9","2");
INSERT INTO role_has_permissions VALUES("9","4");
INSERT INTO role_has_permissions VALUES("10","1");
INSERT INTO role_has_permissions VALUES("10","2");
INSERT INTO role_has_permissions VALUES("11","1");
INSERT INTO role_has_permissions VALUES("11","2");
INSERT INTO role_has_permissions VALUES("12","1");
INSERT INTO role_has_permissions VALUES("12","2");
INSERT INTO role_has_permissions VALUES("12","4");
INSERT INTO role_has_permissions VALUES("13","1");
INSERT INTO role_has_permissions VALUES("13","2");
INSERT INTO role_has_permissions VALUES("13","4");
INSERT INTO role_has_permissions VALUES("14","1");
INSERT INTO role_has_permissions VALUES("14","2");
INSERT INTO role_has_permissions VALUES("15","1");
INSERT INTO role_has_permissions VALUES("15","2");
INSERT INTO role_has_permissions VALUES("16","1");
INSERT INTO role_has_permissions VALUES("16","2");
INSERT INTO role_has_permissions VALUES("17","1");
INSERT INTO role_has_permissions VALUES("17","2");
INSERT INTO role_has_permissions VALUES("18","1");
INSERT INTO role_has_permissions VALUES("18","2");
INSERT INTO role_has_permissions VALUES("19","1");
INSERT INTO role_has_permissions VALUES("19","2");
INSERT INTO role_has_permissions VALUES("20","1");
INSERT INTO role_has_permissions VALUES("20","2");
INSERT INTO role_has_permissions VALUES("20","4");
INSERT INTO role_has_permissions VALUES("21","1");
INSERT INTO role_has_permissions VALUES("21","2");
INSERT INTO role_has_permissions VALUES("21","4");
INSERT INTO role_has_permissions VALUES("22","1");
INSERT INTO role_has_permissions VALUES("22","2");
INSERT INTO role_has_permissions VALUES("22","4");
INSERT INTO role_has_permissions VALUES("23","1");
INSERT INTO role_has_permissions VALUES("23","2");
INSERT INTO role_has_permissions VALUES("24","1");
INSERT INTO role_has_permissions VALUES("24","2");
INSERT INTO role_has_permissions VALUES("24","4");
INSERT INTO role_has_permissions VALUES("25","1");
INSERT INTO role_has_permissions VALUES("25","2");
INSERT INTO role_has_permissions VALUES("25","4");
INSERT INTO role_has_permissions VALUES("26","1");
INSERT INTO role_has_permissions VALUES("26","2");
INSERT INTO role_has_permissions VALUES("27","1");
INSERT INTO role_has_permissions VALUES("27","2");
INSERT INTO role_has_permissions VALUES("28","1");
INSERT INTO role_has_permissions VALUES("28","2");
INSERT INTO role_has_permissions VALUES("28","4");
INSERT INTO role_has_permissions VALUES("29","1");
INSERT INTO role_has_permissions VALUES("29","2");
INSERT INTO role_has_permissions VALUES("29","4");
INSERT INTO role_has_permissions VALUES("30","1");
INSERT INTO role_has_permissions VALUES("30","2");
INSERT INTO role_has_permissions VALUES("31","1");
INSERT INTO role_has_permissions VALUES("31","2");
INSERT INTO role_has_permissions VALUES("32","1");
INSERT INTO role_has_permissions VALUES("32","2");
INSERT INTO role_has_permissions VALUES("33","1");
INSERT INTO role_has_permissions VALUES("33","2");
INSERT INTO role_has_permissions VALUES("34","1");
INSERT INTO role_has_permissions VALUES("34","2");
INSERT INTO role_has_permissions VALUES("35","1");
INSERT INTO role_has_permissions VALUES("35","2");
INSERT INTO role_has_permissions VALUES("36","1");
INSERT INTO role_has_permissions VALUES("36","2");
INSERT INTO role_has_permissions VALUES("37","1");
INSERT INTO role_has_permissions VALUES("37","2");
INSERT INTO role_has_permissions VALUES("38","1");
INSERT INTO role_has_permissions VALUES("38","2");
INSERT INTO role_has_permissions VALUES("39","1");
INSERT INTO role_has_permissions VALUES("39","2");
INSERT INTO role_has_permissions VALUES("40","1");
INSERT INTO role_has_permissions VALUES("40","2");
INSERT INTO role_has_permissions VALUES("41","1");
INSERT INTO role_has_permissions VALUES("41","2");
INSERT INTO role_has_permissions VALUES("42","1");
INSERT INTO role_has_permissions VALUES("42","2");
INSERT INTO role_has_permissions VALUES("43","1");
INSERT INTO role_has_permissions VALUES("43","2");
INSERT INTO role_has_permissions VALUES("44","1");
INSERT INTO role_has_permissions VALUES("44","2");
INSERT INTO role_has_permissions VALUES("45","1");
INSERT INTO role_has_permissions VALUES("45","2");
INSERT INTO role_has_permissions VALUES("46","1");
INSERT INTO role_has_permissions VALUES("46","2");
INSERT INTO role_has_permissions VALUES("47","1");
INSERT INTO role_has_permissions VALUES("47","2");
INSERT INTO role_has_permissions VALUES("48","1");
INSERT INTO role_has_permissions VALUES("48","2");
INSERT INTO role_has_permissions VALUES("49","1");
INSERT INTO role_has_permissions VALUES("49","2");
INSERT INTO role_has_permissions VALUES("50","1");
INSERT INTO role_has_permissions VALUES("50","2");
INSERT INTO role_has_permissions VALUES("51","1");
INSERT INTO role_has_permissions VALUES("51","2");
INSERT INTO role_has_permissions VALUES("52","1");
INSERT INTO role_has_permissions VALUES("52","2");
INSERT INTO role_has_permissions VALUES("53","1");
INSERT INTO role_has_permissions VALUES("53","2");
INSERT INTO role_has_permissions VALUES("54","1");
INSERT INTO role_has_permissions VALUES("54","2");
INSERT INTO role_has_permissions VALUES("55","1");
INSERT INTO role_has_permissions VALUES("55","2");
INSERT INTO role_has_permissions VALUES("55","4");
INSERT INTO role_has_permissions VALUES("56","1");
INSERT INTO role_has_permissions VALUES("56","2");
INSERT INTO role_has_permissions VALUES("56","4");
INSERT INTO role_has_permissions VALUES("57","1");
INSERT INTO role_has_permissions VALUES("57","2");
INSERT INTO role_has_permissions VALUES("57","4");
INSERT INTO role_has_permissions VALUES("58","1");
INSERT INTO role_has_permissions VALUES("58","2");
INSERT INTO role_has_permissions VALUES("59","1");
INSERT INTO role_has_permissions VALUES("59","2");
INSERT INTO role_has_permissions VALUES("60","1");
INSERT INTO role_has_permissions VALUES("60","2");
INSERT INTO role_has_permissions VALUES("61","1");
INSERT INTO role_has_permissions VALUES("61","2");
INSERT INTO role_has_permissions VALUES("62","1");
INSERT INTO role_has_permissions VALUES("62","2");
INSERT INTO role_has_permissions VALUES("63","1");
INSERT INTO role_has_permissions VALUES("63","2");
INSERT INTO role_has_permissions VALUES("63","4");
INSERT INTO role_has_permissions VALUES("64","1");
INSERT INTO role_has_permissions VALUES("64","2");
INSERT INTO role_has_permissions VALUES("64","4");
INSERT INTO role_has_permissions VALUES("65","1");
INSERT INTO role_has_permissions VALUES("65","2");
INSERT INTO role_has_permissions VALUES("66","1");
INSERT INTO role_has_permissions VALUES("66","2");
INSERT INTO role_has_permissions VALUES("67","1");
INSERT INTO role_has_permissions VALUES("67","2");
INSERT INTO role_has_permissions VALUES("68","1");
INSERT INTO role_has_permissions VALUES("68","2");
INSERT INTO role_has_permissions VALUES("69","1");
INSERT INTO role_has_permissions VALUES("69","2");
INSERT INTO role_has_permissions VALUES("70","1");
INSERT INTO role_has_permissions VALUES("70","2");
INSERT INTO role_has_permissions VALUES("71","1");
INSERT INTO role_has_permissions VALUES("71","2");
INSERT INTO role_has_permissions VALUES("72","1");
INSERT INTO role_has_permissions VALUES("72","2");
INSERT INTO role_has_permissions VALUES("73","1");
INSERT INTO role_has_permissions VALUES("73","2");
INSERT INTO role_has_permissions VALUES("74","1");
INSERT INTO role_has_permissions VALUES("74","2");
INSERT INTO role_has_permissions VALUES("75","1");
INSERT INTO role_has_permissions VALUES("75","2");
INSERT INTO role_has_permissions VALUES("76","1");
INSERT INTO role_has_permissions VALUES("76","2");
INSERT INTO role_has_permissions VALUES("77","1");
INSERT INTO role_has_permissions VALUES("77","2");
INSERT INTO role_has_permissions VALUES("78","1");
INSERT INTO role_has_permissions VALUES("78","2");
INSERT INTO role_has_permissions VALUES("79","1");
INSERT INTO role_has_permissions VALUES("79","2");
INSERT INTO role_has_permissions VALUES("80","1");
INSERT INTO role_has_permissions VALUES("80","2");
INSERT INTO role_has_permissions VALUES("81","1");
INSERT INTO role_has_permissions VALUES("81","2");
INSERT INTO role_has_permissions VALUES("82","1");
INSERT INTO role_has_permissions VALUES("82","2");
INSERT INTO role_has_permissions VALUES("83","1");
INSERT INTO role_has_permissions VALUES("83","2");
INSERT INTO role_has_permissions VALUES("84","1");
INSERT INTO role_has_permissions VALUES("84","2");
INSERT INTO role_has_permissions VALUES("85","1");
INSERT INTO role_has_permissions VALUES("85","2");
INSERT INTO role_has_permissions VALUES("86","1");
INSERT INTO role_has_permissions VALUES("86","2");
INSERT INTO role_has_permissions VALUES("87","1");
INSERT INTO role_has_permissions VALUES("87","2");
INSERT INTO role_has_permissions VALUES("88","1");
INSERT INTO role_has_permissions VALUES("88","2");
INSERT INTO role_has_permissions VALUES("89","1");
INSERT INTO role_has_permissions VALUES("89","2");
INSERT INTO role_has_permissions VALUES("90","1");
INSERT INTO role_has_permissions VALUES("90","2");
INSERT INTO role_has_permissions VALUES("91","1");
INSERT INTO role_has_permissions VALUES("91","2");
INSERT INTO role_has_permissions VALUES("92","1");
INSERT INTO role_has_permissions VALUES("92","2");
INSERT INTO role_has_permissions VALUES("93","1");
INSERT INTO role_has_permissions VALUES("93","2");
INSERT INTO role_has_permissions VALUES("94","1");
INSERT INTO role_has_permissions VALUES("94","2");
INSERT INTO role_has_permissions VALUES("95","1");
INSERT INTO role_has_permissions VALUES("95","2");
INSERT INTO role_has_permissions VALUES("96","1");
INSERT INTO role_has_permissions VALUES("96","2");
INSERT INTO role_has_permissions VALUES("97","1");
INSERT INTO role_has_permissions VALUES("97","2");
INSERT INTO role_has_permissions VALUES("98","1");
INSERT INTO role_has_permissions VALUES("98","2");
INSERT INTO role_has_permissions VALUES("99","1");
INSERT INTO role_has_permissions VALUES("99","2");
INSERT INTO role_has_permissions VALUES("100","1");
INSERT INTO role_has_permissions VALUES("100","2");
INSERT INTO role_has_permissions VALUES("101","1");
INSERT INTO role_has_permissions VALUES("101","2");
INSERT INTO role_has_permissions VALUES("102","1");
INSERT INTO role_has_permissions VALUES("102","2");
INSERT INTO role_has_permissions VALUES("103","1");
INSERT INTO role_has_permissions VALUES("103","2");
INSERT INTO role_has_permissions VALUES("104","1");
INSERT INTO role_has_permissions VALUES("104","2");
INSERT INTO role_has_permissions VALUES("105","1");
INSERT INTO role_has_permissions VALUES("105","2");



CREATE TABLE `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `guard_name` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO roles VALUES("1","Admin","admin can access all data...","web","1","2018-06-01 23:46:44","2018-06-02 23:13:05");
INSERT INTO roles VALUES("2","Owner","Owner of shop...","web","1","2018-10-22 02:38:13","2018-10-22 02:38:13");
INSERT INTO roles VALUES("4","staff","staff has specific acess...","web","1","2018-06-02 00:05:27","2018-06-02 00:05:27");
INSERT INTO roles VALUES("5","Customer","","web","1","2020-11-05 06:43:16","2020-11-15 00:24:15");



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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO suppliers VALUES("1","M/S GREENLAND ENTERPRISES","","M/S GREENLAND ENTERPRISES","","greenlandentp@yahoo.com","09319367260,07417034518","Works-72, RAJVANSH VIHAR, GARH ROAD MEERUT-250004 Off- 134/2, ARYA NAGAR S.K.ROAD MEERUT-250002","MEERUT","UP","250004","INDIA","1","2025-03-25 19:01:08","2025-03-25 19:01:08");
INSERT INTO suppliers VALUES("2","Gupta Creations","","Gupta Creations","","guptacreations2018@gmail.com","09837032903,09837088348","Near Kokarpur Puliya, Ladawali, Kanth Road Moradabad - 244504","Moradabad","UP","244504","INDIA","1","2025-03-26 11:12:07","2025-03-26 11:12:07");
INSERT INTO suppliers VALUES("3","KN TRADERS PVT. LTD.","","Kanhya Lal Nirmal Kumar T.Pvt.Ltd.","","kntrophies@gmail.com","9837093724,9927809385","Niryat Nagar, Delhi Road, Moradabad","Moradabad","UP","244504","INDIA","1","2025-03-29 15:46:17","2025-03-29 15:46:17");
INSERT INTO suppliers VALUES("4","YORK INTERNATIONAL","","YORK INTERNATIONAL","","DUMMY@GMAIL.COM","9419460786,7006847211,","C-5 OLD INDUSTRIAL ESTATE, HATLI MORH","KATHUA","JNK","","INDIA","1","2025-03-29 16:00:37","2025-03-29 16:00:37");
INSERT INTO suppliers VALUES("5","GRACIOUS SPORTS","","GRACIOUS SPORTS AGENCIES","","GRACIOUSSPORTSAGENCIES@GMAIL.COM","8868981111,9412782890","SURAJ KUND SPORTS COLONY, MEERUT","MEERUT","UP","250004","INDIA","1","2025-03-29 16:06:51","2025-03-29 16:06:51");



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
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO users VALUES("1","admin@jkindia","Jkindiaenterprise@gmail.com","$2y$10$y6Gn.JDphRQ1FkrgteNLNelaaL1C07M0ghXAe3l3qKL8k7yuGC2p2","b84vqRAaxc3Fna0c7VqqKDPhw9uSFWW1XVbVcYNX2FKVMWzeoy1FWBmaa3jF","9909922555","JK INDIA ENTERPRICE","1","","","1","0","2018-06-02 03:24:15","2025-03-24 16:42:06");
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
INSERT INTO users VALUES("32","dip@jkindia","dhimmardip30@gmail.com","$2y$10$M5sv0oyKBxitmqcNaDiA/ONobUVENJXQjCg.lv95I5MpX7g6MSip.","","6352788086","","4","1","1","1","0","2025-03-24 17:02:14","2025-03-24 17:02:14");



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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO warehouses VALUES("1","Bardoli","8799066088","Jkindiaenterprise@gmail.com","A-126,127,128 , Seven Leaf Arcade, Dhamdod Road, Bardoli, Surat - 394601","1","2025-03-24 16:57:36","2025-03-24 16:57:36");

