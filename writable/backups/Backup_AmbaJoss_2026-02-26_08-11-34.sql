-- Backup Database AmbaJoss POS
-- Waktu: 2026-02-26 08:11:34

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `activity_logs`;
CREATE TABLE `activity_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `created_at`, `ip_address`) VALUES ('3', '9', 'Login', 'Riko Fuasra Pramudika  berhasil login ke dalam sistem.', '2026-02-25 11:02:38', '127.0.0.1');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `created_at`, `ip_address`) VALUES ('4', '8', 'Login', 'Riko Fuasra Pramudika  berhasil login ke dalam sistem.', '2026-02-25 11:03:26', '127.0.0.1');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `created_at`, `ip_address`) VALUES ('5', '8', 'Login', 'Riko Fuasra Pramudika  berhasil login ke dalam sistem.', '2026-02-25 13:30:52', '127.0.0.1');

DROP TABLE IF EXISTS `cash_mutations`;
CREATE TABLE `cash_mutations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `type` enum('in','out') NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `description` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `cash_mutations` (`id`, `user_id`, `type`, `amount`, `description`, `created_at`) VALUES ('1', '8', 'in', '30000.00', 'buat modal beli ragi', '2026-02-24 01:45:34');
INSERT INTO `cash_mutations` (`id`, `user_id`, `type`, `amount`, `description`, `created_at`) VALUES ('2', '8', 'out', '20000.00', 'beli ragi', '2026-02-24 01:45:51');
INSERT INTO `cash_mutations` (`id`, `user_id`, `type`, `amount`, `description`, `created_at`) VALUES ('3', '8', 'out', '20000.00', 'beli ragi', '2026-02-24 01:46:14');
INSERT INTO `cash_mutations` (`id`, `user_id`, `type`, `amount`, `description`, `created_at`) VALUES ('4', '8', 'in', '500000.00', 'Dari Bos', '2026-02-24 03:07:48');

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `categories` (`id`, `category_name`, `description`, `created_at`, `updated_at`) VALUES ('1', 'Minuman Hangat', NULL, '2026-02-20 02:34:10', '2026-02-20 02:34:10');
INSERT INTO `categories` (`id`, `category_name`, `description`, `created_at`, `updated_at`) VALUES ('2', 'Minuman Dingin', NULL, '2026-02-20 02:34:10', '2026-02-20 02:34:10');
INSERT INTO `categories` (`id`, `category_name`, `description`, `created_at`, `updated_at`) VALUES ('3', 'Cemilan', NULL, '2026-02-20 02:34:10', '2026-02-20 02:34:10');
INSERT INTO `categories` (`id`, `category_name`, `description`, `created_at`, `updated_at`) VALUES ('5', 'Snack Ringan', 'snakcringan', NULL, NULL);

DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `customers` (`id`, `name`, `phone`, `email`, `address`, `created_at`, `updated_at`) VALUES ('3', 'Adit Darma Gaguna ', '08262637272', 'aditcoklat@gmail.com', 'Sindang Taman ', '2026-02-25 13:39:08', '2026-02-25 13:39:08');

DROP TABLE IF EXISTS `daily_cash`;
CREATE TABLE `daily_cash` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `starting_cash` decimal(15,2) DEFAULT 0.00,
  `expected_ending_cash` decimal(15,2) DEFAULT 0.00,
  `actual_ending_cash` decimal(15,2) DEFAULT 0.00,
  `difference` decimal(15,2) DEFAULT 0.00,
  `status` enum('open','closed') DEFAULT 'open',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `daily_cash` (`id`, `user_id`, `date`, `starting_cash`, `expected_ending_cash`, `actual_ending_cash`, `difference`, `status`, `created_at`, `updated_at`) VALUES ('1', '8', '2026-02-20', '200000.00', '200000.00', '1000000.00', '800000.00', 'closed', '2026-02-20 08:33:08', '2026-02-20 08:34:03');

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES ('1', '2026-02-19-234024', 'App\\Database\\Migrations\\Outlets', 'default', 'App', '1771544812', '1');
INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES ('2', '2026-02-19-234056', 'App\\Database\\Migrations\\Users', 'default', 'App', '1771544812', '1');
INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES ('3', '2026-02-20-022630', 'App\\Database\\Migrations\\Categories', 'default', 'App', '1771554700', '2');
INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES ('4', '2026-02-20-022631', 'App\\Database\\Migrations\\Products', 'default', 'App', '1771554700', '2');
INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES ('5', '2026-02-20-025402', 'App\\Database\\Migrations\\Transactions', 'default', 'App', '1771556195', '3');
INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES ('6', '2026-02-20-025403', 'App\\Database\\Migrations\\TransactionDetails', 'default', 'App', '1771556195', '3');

DROP TABLE IF EXISTS `outlet_stock_movements`;
CREATE TABLE `outlet_stock_movements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `type` enum('in','out') NOT NULL,
  `qty` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `outlet_stock_movements` (`id`, `product_id`, `user_id`, `type`, `qty`, `description`, `created_at`) VALUES ('1', '8', '8', 'in', '93', 'Barang masuk ke outlet', '2026-02-24 06:40:20');
INSERT INTO `outlet_stock_movements` (`id`, `product_id`, `user_id`, `type`, `qty`, `description`, `created_at`) VALUES ('2', '3', '8', 'out', '70', 'Barang rusak / expired', '2026-02-24 06:40:44');
INSERT INTO `outlet_stock_movements` (`id`, `product_id`, `user_id`, `type`, `qty`, `description`, `created_at`) VALUES ('3', '7', '8', 'in', '10', 'Barang masuk ke outlet', '2026-02-24 06:48:31');
INSERT INTO `outlet_stock_movements` (`id`, `product_id`, `user_id`, `type`, `qty`, `description`, `created_at`) VALUES ('4', '2', '8', 'in', '16', 'Barang masuk ke outlet', '2026-02-24 06:48:59');
INSERT INTO `outlet_stock_movements` (`id`, `product_id`, `user_id`, `type`, `qty`, `description`, `created_at`) VALUES ('5', '1', '8', 'in', '55', 'Barang masuk ke outlet', '2026-02-24 06:53:59');
INSERT INTO `outlet_stock_movements` (`id`, `product_id`, `user_id`, `type`, `qty`, `description`, `created_at`) VALUES ('6', '8', '8', 'out', '50', 'Barang rusak / expired', '2026-02-24 13:58:06');

DROP TABLE IF EXISTS `outlets`;
CREATE TABLE `outlets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `address` text NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `outlets` (`id`, `name`, `address`, `phone`, `status`, `created_at`, `updated_at`) VALUES ('1', 'AmbaJoss Pusat', 'Jl. Raya Sumedang No. 1', '08123456789', 'active', '2026-02-25 09:36:41', '2026-02-25 09:36:41');
INSERT INTO `outlets` (`id`, `name`, `address`, `phone`, `status`, `created_at`, `updated_at`) VALUES ('2', 'Cabang Indofood', 'Jl. Raya Bogor, Kec. Bogor', '081234567893', 'active', '2026-02-25 10:10:09', '2026-02-25 10:10:09');

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(11) unsigned NOT NULL,
  `sku` varchar(50) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price_buy` int(11) NOT NULL,
  `price_sell` int(11) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `products` (`id`, `category_id`, `sku`, `product_name`, `price_buy`, `price_sell`, `stock`, `image`, `created_at`, `updated_at`) VALUES ('1', '1', 'AMB-WDG-001', 'Wedang Ronde Spesial', '5000', '12000', '94', NULL, '2026-02-20 02:34:10', '2026-02-20 02:34:10');
INSERT INTO `products` (`id`, `category_id`, `sku`, `product_name`, `price_buy`, `price_sell`, `stock`, `image`, `created_at`, `updated_at`) VALUES ('2', '2', 'AMB-ES-001', 'Es Teh Kampul', '2000', '5000', '94', NULL, '2026-02-20 02:34:10', '2026-02-20 02:34:10');
INSERT INTO `products` (`id`, `category_id`, `sku`, `product_name`, `price_buy`, `price_sell`, `stock`, `image`, `created_at`, `updated_at`) VALUES ('3', '3', 'AMB-SNK-001', 'Mendoan Anget', '1000', '2500', '94', NULL, '2026-02-20 02:34:10', '2026-02-20 02:34:10');
INSERT INTO `products` (`id`, `category_id`, `sku`, `product_name`, `price_buy`, `price_sell`, `stock`, `image`, `created_at`, `updated_at`) VALUES ('7', '5', 'AMB-SNK-004', 'Chitato', '10000', '13900', '90', NULL, NULL, NULL);
INSERT INTO `products` (`id`, `category_id`, `sku`, `product_name`, `price_buy`, `price_sell`, `stock`, `image`, `created_at`, `updated_at`) VALUES ('8', '5', 'AMB-SNK-005', 'Lays', '20000', '24300', '39', NULL, NULL, NULL);

DROP TABLE IF EXISTS `transaction_details`;
CREATE TABLE `transaction_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `transaction_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_id` (`transaction_id`),
  CONSTRAINT `1` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('1', '1', '7', 'Chitato', '13900.00', '5', '69500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('2', '2', '1', 'Wedang Ronde Spesial', '12000.00', '44', '528000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('3', '3', '7', 'Chitato', '13900.00', '1', '13900.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('4', '4', '7', 'Chitato', '13900.00', '1', '13900.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('5', '4', '2', 'Es Teh Kampul', '5000.00', '1', '5000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('6', '4', '3', 'Mendoan Anget', '2500.00', '1', '2500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('7', '4', '1', 'Wedang Ronde Spesial', '12000.00', '1', '12000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('8', '4', '8', 'Lays', '24300.00', '1', '24300.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('9', '5', '7', 'Chitato', '13900.00', '3', '41700.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('10', '6', '3', 'Mendoan Anget', '2500.00', '2', '5000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('11', '7', '1', 'Wedang Ronde Spesial', '12000.00', '4', '48000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('12', '7', '8', 'Lays', '24300.00', '2', '48600.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('13', '7', '2', 'Es Teh Kampul', '5000.00', '2', '10000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('14', '8', '3', 'Mendoan Anget', '2500.00', '5', '12500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('15', '9', '2', 'Es Teh Kampul', '5000.00', '3', '15000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('16', '10', '3', 'Mendoan Anget', '2500.00', '10', '25000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('17', '11', '8', 'Lays', '24300.00', '5', '121500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('18', '11', '7', 'Chitato', '13900.00', '5', '69500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('19', '11', '3', 'Mendoan Anget', '2500.00', '5', '12500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('20', '11', '2', 'Es Teh Kampul', '5000.00', '5', '25000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('21', '11', '1', 'Wedang Ronde Spesial', '12000.00', '5', '60000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('22', '12', '8', 'Lays', '24300.00', '5', '121500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('23', '13', '8', 'Lays', '24300.00', '1', '24300.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('24', '13', '7', 'Chitato', '13900.00', '1', '13900.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('25', '13', '3', 'Mendoan Anget', '2500.00', '1', '2500.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('26', '13', '2', 'Es Teh Kampul', '5000.00', '1', '5000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('27', '13', '1', 'Wedang Ronde Spesial', '12000.00', '1', '12000.00');
INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `product_name`, `price`, `qty`, `subtotal`) VALUES ('28', '14', '7', 'Chitato', '13900.00', '4', '55600.00');

DROP TABLE IF EXISTS `transactions`;
CREATE TABLE `transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `receipt_no` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  `discount` decimal(15,2) DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT 'Cash',
  `payment_amount` decimal(15,2) NOT NULL,
  `change_amount` decimal(15,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `receipt_no` (`receipt_no`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('1', 'INV-20260220-001', '8', NULL, '69500.00', '0.00', '69500.00', 'Cash', '100000.00', '30500.00', '2026-02-20 09:04:41');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('2', 'INV-20260220-002', '8', NULL, '528000.00', '28000.00', '500000.00', 'Cash', '500000.00', '0.00', '2026-02-20 09:05:33');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('3', 'INV-20260220-003', '8', NULL, '13900.00', '0.00', '13900.00', 'Cash', '20000.00', '6100.00', '2026-02-20 12:55:41');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('4', 'INV-20260220-004', '8', NULL, '57700.00', '0.00', '57700.00', 'Cash', '100000.00', '42300.00', '2026-02-20 13:02:46');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('5', 'INV-20260220-005', '8', NULL, '41700.00', '0.00', '41700.00', 'Cash', '50000.00', '8300.00', '2026-02-20 13:12:31');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('6', 'INV-20260220-006', '8', NULL, '5000.00', '0.00', '5000.00', 'Cash', '10000.00', '5000.00', '2026-02-20 13:23:57');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('7', 'INV-20260220-007', '8', NULL, '106600.00', '41574.00', '65026.00', 'Cash', '100000.00', '34974.00', '2026-02-20 13:58:11');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('8', 'INV-20260220-008', '8', NULL, '12500.00', '0.00', '12500.00', 'Transfer', '12500.00', '0.00', '2026-02-20 14:11:52');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('9', 'INV-20260220-009', '8', NULL, '15000.00', '7500.00', '7500.00', 'QRIS', '7500.00', '0.00', '2026-02-20 14:20:03');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('10', 'INV-20260224-001', '8', NULL, '25000.00', '0.00', '25000.00', 'Cash', '50000.00', '25000.00', '2026-02-24 01:15:08');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('11', 'INV-20260225-001', '8', NULL, '288500.00', '0.00', '288500.00', 'QRIS', '288500.00', '0.00', '2026-02-25 06:09:18');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('12', 'INV-20260225-002', '8', NULL, '121500.00', '24300.00', '97200.00', 'Cash', '100000.00', '2800.00', '2026-02-25 06:13:31');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('13', 'INV-20260225-003', '9', NULL, '57700.00', '11540.00', '46160.00', 'Cash', '50000.00', '3840.00', '2026-02-25 11:03:08');
INSERT INTO `transactions` (`id`, `receipt_no`, `user_id`, `customer_id`, `subtotal`, `discount`, `grand_total`, `payment_method`, `payment_amount`, `change_amount`, `created_at`) VALUES ('14', 'INV-20260226-001', '8', NULL, '55600.00', '11120.00', '44480.00', 'QRIS', '44480.00', '0.00', '2026-02-26 08:11:16');

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `outlet_id` int(11) unsigned DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','kasir') NOT NULL DEFAULT 'kasir',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  KEY `users_outlet_id_foreign` (`outlet_id`),
  CONSTRAINT `users_outlet_id_foreign` FOREIGN KEY (`outlet_id`) REFERENCES `outlets` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `users` (`id`, `outlet_id`, `name`, `username`, `password`, `role`, `created_at`, `updated_at`, `avatar`) VALUES ('8', '1', 'Riko Fuasra Pramudika ', 'riko', '112233', 'admin', NULL, NULL, 'uploads/avatars/avatar_8_1771929704.jpeg');
INSERT INTO `users` (`id`, `outlet_id`, `name`, `username`, `password`, `role`, `created_at`, `updated_at`, `avatar`) VALUES ('9', '1', 'Riko Fuasra Pramudika ', 'kasir', '112233', 'kasir', NULL, NULL, NULL);
INSERT INTO `users` (`id`, `outlet_id`, `name`, `username`, `password`, `role`, `created_at`, `updated_at`, `avatar`) VALUES ('10', NULL, 'Arito Fureda', 'arito', '$2y$12$ajsNggTX/jP7McvnD.ilXuJdd4gL.JTuG/jFNkpwMlF4s1DWmO6Ye', 'kasir', NULL, NULL, NULL);

DROP TABLE IF EXISTS `vouchers`;
CREATE TABLE `vouchers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `discount_type` enum('percent','nominal') DEFAULT 'nominal',
  `discount_value` decimal(15,2) NOT NULL,
  `min_purchase` decimal(15,2) DEFAULT 0.00,
  `valid_until` date NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

INSERT INTO `vouchers` (`id`, `code`, `discount_type`, `discount_value`, `min_purchase`, `valid_until`, `status`, `created_at`, `updated_at`) VALUES ('1', 'NGAWI2026', 'percent', '20.00', '0.00', '2026-02-22', 'active', '2026-02-20 20:46:39', '2026-02-20 20:46:39');
INSERT INTO `vouchers` (`id`, `code`, `discount_type`, `discount_value`, `min_purchase`, `valid_until`, `status`, `created_at`, `updated_at`) VALUES ('2', 'AMBAJOSS26', 'percent', '50.00', '0.00', '2026-02-21', 'active', '2026-02-20 20:47:19', '2026-02-20 20:47:31');
INSERT INTO `vouchers` (`id`, `code`, `discount_type`, `discount_value`, `min_purchase`, `valid_until`, `status`, `created_at`, `updated_at`) VALUES ('4', 'JUMATOBSIH', 'percent', '39.00', '100000.00', '2026-02-21', 'active', '2026-02-20 20:56:40', '2026-02-20 20:56:40');
INSERT INTO `vouchers` (`id`, `code`, `discount_type`, `discount_value`, `min_purchase`, `valid_until`, `status`, `created_at`, `updated_at`) VALUES ('5', 'COWBOY235', 'percent', '20.00', '0.00', '2026-02-26', 'active', '2026-02-25 06:12:51', '2026-02-25 06:12:51');

SET FOREIGN_KEY_CHECKS = 1;
