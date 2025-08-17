-- Database: ultramega
CREATE TABLE `cart_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `TxnID` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  `Quantity` int NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `OriginalAmount` decimal(15,3) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36423 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `carts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `TxnID` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `WholesalerID` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalNoOfItems` int NOT NULL,
  `TotalBulkItems` int NOT NULL,
  `TotalNonBulkItems` int DEFAULT NULL,
  `TotalAmount` decimal(15,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `carts_txnid_unique` (`TxnID`)
) ENGINE=InnoDB AUTO_INCREMENT=2013 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `catclass_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Category` varchar(21) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CatClass` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `catclass_list_catclass_description_unique` (`CatClass`,`Description`),
  UNIQUE KEY `catclass_list_catclass_unique` (`CatClass`)
) ENGINE=InnoDB AUTO_INCREMENT=2067 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `category_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Category` varchar(21) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `category_list_category_unique` (`Category`),
  UNIQUE KEY `category_list_description_unique` (`Description`)
) ENGINE=InnoDB AUTO_INCREMENT=515 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_masterlist` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ItemCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemDescription` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackSize` varchar(34) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Category` varchar(21) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CatClass` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `SupplierID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PhotoPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_limited` tinyint(1) NOT NULL DEFAULT '0',
  `is_sold_out` tinyint(1) NOT NULL DEFAULT '0',
  `max_qty_per_transac` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `item_masterlist_itemcode_unique` (`ItemCode`),
  UNIQUE KEY `item_masterlist_itemdescription_packsize_unique` (`ItemDescription`,`PackSize`)
) ENGINE=InnoDB AUTO_INCREMENT=8945 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_photos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PhotoPath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4791 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_promo` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PromoID` int NOT NULL,
  `ItemCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3874 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_voucher` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `item_id` bigint unsigned NOT NULL,
  `voucher_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `item_voucher_voucher_id_foreign` (`voucher_id`),
  CONSTRAINT `item_voucher_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24573 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `itmpck_masterlist` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ItemCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Price` decimal(15,3) NOT NULL,
  `GrossPrice` decimal(15,3) NOT NULL,
  `isPromo` tinyint(1) NOT NULL,
  `PromoDetails` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PriceGroup` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MinimumOrderQTY` decimal(15,3) NOT NULL,
  `IncrementalOrderQTY` decimal(15,3) NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  `Barcode` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `has_allocation` tinyint(1) NOT NULL DEFAULT '0',
  `promo_shortcut` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `itmpck_masterlist_itemcode_packagecode_pricegroup_unique` (`ItemCode`,`PackageCode`,`PriceGroup`)
) ENGINE=InnoDB AUTO_INCREMENT=20953 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `client_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_access_tokens_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_auth_codes_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `oauth_clients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_clients_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `client_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime NOT NULL,
  `CompletedDateTime` datetime NOT NULL,
  `TxnID` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `WholesalerID` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalNoOfItems` int NOT NULL,
  `TotalBulkItems` int NOT NULL,
  `TotalNonBulkItems` int DEFAULT NULL,
  `TotalAmount` decimal(15,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_histories_txnid_unique` (`TxnID`)
) ENGINE=InnoDB AUTO_INCREMENT=771 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_history_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_history_id` bigint unsigned NOT NULL,
  `TxnID` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  `Quantity` int NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  `OriginalAmount` decimal(15,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15778 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_items_queue` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `TxnID` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  `Quantity` int NOT NULL,
  `QuantityServed` int NOT NULL,
  `Status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=15802 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_summary_dtl` (
  `CustOrdNo` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PromoName` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Coupons` int NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  UNIQUE KEY `order_summary_dti_custordno_promoname_unique` (`CustOrdNo`,`PromoName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_summary_hdr` (
  `CustOrdNo` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Customer` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CustOrdDt` date NOT NULL,
  `RefNo` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `OrigOrdAmt` decimal(15,3) NOT NULL,
  `NewOrdAmt` decimal(15,3) NOT NULL,
  `Status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Flag` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `orders_queue` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `CompletedDateTime` datetime DEFAULT NULL,
  `TxnID` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `WholesalerID` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalNoOfItems` int NOT NULL,
  `TotalBulkItems` int NOT NULL,
  `TotalNonBulkItems` int DEFAULT NULL,
  `TotalAmount` decimal(15,3) NOT NULL,
  `Status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Remarks` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ProcessingStatus` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalAmountServed` decimal(15,3) NOT NULL,
  `warehouse` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `orders_queue_txnid_unique` (`TxnID`)
) ENGINE=InnoDB AUTO_INCREMENT=776 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `package_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PackageCode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageDescription` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `package_list_packagecode_unique` (`PackageCode`),
  UNIQUE KEY `package_list_packagedescription_unique` (`PackageDescription`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=796 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `promo` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PromoID` int NOT NULL,
  `Name` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `PhotoPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `promo_promoid_unique` (`PromoID`),
  UNIQUE KEY `promo_name_unique` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `main_category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `supplier_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `SupplierID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `SupplierName` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Rank` tinyint DEFAULT NULL,
  `isSponsor` tinyint(1) NOT NULL,
  `PhotoPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BannerPhotoPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `supplier_list_supplierid_unique` (`SupplierID`),
  UNIQUE KEY `supplier_list_suppliername_unique` (`SupplierName`)
) ENGINE=InnoDB AUTO_INCREMENT=398 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `user_logins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_logins_user_id_foreign` (`user_id`),
  CONSTRAINT `user_logins_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1066 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `customer_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `vips` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_activated` tinyint(1) NOT NULL DEFAULT '0',
  `embed_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `vouchers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `period` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `wholesalers` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WholesalerID` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `LastName` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FirstName` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MiddleName` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Company` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Gender` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `BirthDate` date DEFAULT NULL,
  `MobileNo` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `EmailAddress` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `IMEI` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Address` varchar(105) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `City` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Province` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isCredit` tinyint(1) NOT NULL,
  `CreditLine` decimal(15,2) DEFAULT NULL,
  `PriceGroup` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isPartner` tinyint(1) NOT NULL,
  `PartnerID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DateTimePartnered` datetime DEFAULT NULL,
  `Status` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ProcessingStatus` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `wholesalers_wholesalerid_unique` (`WholesalerID`)
) ENGINE=InnoDB AUTO_INCREMENT=20809 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Database: ultramega_expo
CREATE TABLE `cart_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `TxnID` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  `Quantity` int NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `OriginalAmount` decimal(15,3) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13968 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `carts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `TxnID` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `WholesalerID` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalNoOfItems` int NOT NULL,
  `TotalBulkItems` int NOT NULL,
  `TotalNonBulkItems` int DEFAULT NULL,
  `TotalAmount` decimal(15,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `carts_txnid_unique` (`TxnID`)
) ENGINE=InnoDB AUTO_INCREMENT=687 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `catclass_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Category` varchar(21) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CatClass` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `catclass_list_catclass_description_unique` (`CatClass`,`Description`),
  UNIQUE KEY `catclass_list_catclass_unique` (`CatClass`)
) ENGINE=InnoDB AUTO_INCREMENT=782 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `category_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Category` varchar(21) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `category_list_category_unique` (`Category`),
  UNIQUE KEY `category_list_description_unique` (`Description`)
) ENGINE=InnoDB AUTO_INCREMENT=267 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_masterlist` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemDescription` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackSize` varchar(34) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Category` varchar(21) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CatClass` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `SupplierID` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PhotoPath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_limited` tinyint(1) NOT NULL DEFAULT '0',
  `is_sold_out` tinyint(1) NOT NULL DEFAULT '0',
  `max_qty_per_transac` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `item_masterlist_itemcode_unique` (`ItemCode`),
  UNIQUE KEY `item_masterlist_itemdescription_packsize_unique` (`ItemDescription`,`PackSize`)
) ENGINE=InnoDB AUTO_INCREMENT=2966 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_promo` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PromoID` int NOT NULL,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=24562 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `item_voucher` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `item_id` bigint unsigned NOT NULL,
  `voucher_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `item_voucher_voucher_id_foreign` (`voucher_id`),
  CONSTRAINT `item_voucher_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50820 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `itmpck_masterlist` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Price` decimal(15,3) NOT NULL,
  `GrossPrice` decimal(15,3) NOT NULL,
  `isPromo` tinyint(1) NOT NULL,
  `PromoDetails` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `PriceGroup` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `MinimumOrderQTY` decimal(15,3) NOT NULL,
  `IncrementalOrderQTY` decimal(15,3) NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  `Barcode` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `has_allocation` tinyint(1) NOT NULL DEFAULT '0',
  `promo_shortcut` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `itmpck_masterlist_itemcode_packagecode_pricegroup_unique` (`ItemCode`,`PackageCode`,`PriceGroup`)
) ENGINE=InnoDB AUTO_INCREMENT=3101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime NOT NULL,
  `CompletedDateTime` datetime NOT NULL,
  `TxnID` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `WholesalerID` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalNoOfItems` int NOT NULL,
  `TotalBulkItems` int NOT NULL,
  `TotalNonBulkItems` int DEFAULT NULL,
  `TotalAmount` decimal(15,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_histories_txnid_unique` (`TxnID`)
) ENGINE=InnoDB AUTO_INCREMENT=645 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_history_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_history_id` bigint unsigned NOT NULL,
  `TxnID` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  `Quantity` int NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  `OriginalAmount` decimal(15,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13188 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_items_queue` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `TxnID` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ItemCode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageCode` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  `Quantity` int NOT NULL,
  `QuantityServed` int NOT NULL,
  `Status` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isBulk` tinyint(1) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=13188 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_summary_dtl` (
  `CustOrdNo` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PromoName` varchar(55) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Coupons` int NOT NULL,
  `Amount` decimal(15,3) NOT NULL,
  UNIQUE KEY `order_summary_dti_custordno_promoname_unique` (`CustOrdNo`,`PromoName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_summary_hdr` (
  `CustOrdNo` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Customer` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CustOrdDt` date NOT NULL,
  `RefNo` varchar(35) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `OrigOrdAmt` decimal(15,3) NOT NULL,
  `NewOrdAmt` decimal(15,3) NOT NULL,
  `Status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Flag` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `orders_queue` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DateTimeIN` datetime DEFAULT NULL,
  `CompletedDateTime` datetime DEFAULT NULL,
  `TxnID` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `WholesalerID` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `TotalNoOfItems` int NOT NULL,
  `TotalBulkItems` int NOT NULL,
  `TotalNonBulkItems` int DEFAULT NULL,
  `TotalAmount` decimal(15,3) NOT NULL,
  `Status` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Remarks` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ProcessingStatus` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `orders_queue_txnid_unique` (`TxnID`)
) ENGINE=InnoDB AUTO_INCREMENT=655 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `package_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PackageCode` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PackageDescription` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `package_list_packagecode_unique` (`PackageCode`),
  UNIQUE KEY `package_list_packagedescription_unique` (`PackageDescription`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=775 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `promo` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PromoID` int NOT NULL,
  `Name` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PhotoPath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `promo_promoid_unique` (`PromoID`),
  UNIQUE KEY `promo_name_unique` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=243 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `main_category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `supplier_list` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `SupplierID` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `SupplierName` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Rank` tinyint DEFAULT NULL,
  `isSponsor` tinyint(1) NOT NULL,
  `PhotoPath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BannerPhotoPath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `supplier_list_supplierid_unique` (`SupplierID`),
  UNIQUE KEY `supplier_list_suppliername_unique` (`SupplierName`)
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `customer_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2358 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `vouchers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `period` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4003 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `wholesalers` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WholesalerID` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `BranchID` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `LastName` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `FirstName` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `MiddleName` varchar(35) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Company` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Gender` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `BirthDate` date DEFAULT NULL,
  `MobileNo` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `EmailAddress` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IMEI` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Address` varchar(105) COLLATE utf8mb4_unicode_ci NOT NULL,
  `City` varchar(35) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Province` varchar(35) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isCredit` tinyint(1) NOT NULL,
  `CreditLine` decimal(15,2) DEFAULT NULL,
  `PriceGroup` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isPartner` tinyint(1) NOT NULL,
  `PartnerID` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DateTimePartnered` datetime DEFAULT NULL,
  `Status` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ProcessingStatus` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `wholesalers_wholesalerid_unique` (`WholesalerID`)
) ENGINE=InnoDB AUTO_INCREMENT=10209 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

