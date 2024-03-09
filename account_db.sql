CREATE DATABASE `biosecurity`;
USE `biosecurity`;

CREATE TABLE secureaccount (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255)  DEFAULT NULL,
    role ENUM('user', 'staff','admin') NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE agronomists (
    agronomist_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    address VARCHAR(255),
    email VARCHAR(255),
    phone_number VARCHAR(20),
    date_joined DATE DEFAULT (CURRENT_DATE),
    status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
    FOREIGN KEY (account_id) REFERENCES secureaccount(id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE staff_admin (
	staff_account_number INT AUTO_INCREMENT PRIMARY KEY,
	account_id INT,
    staff_number INT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20) ,
    hire_date DATE DEFAULT (CURRENT_DATE),
    position VARCHAR(100),
    department VARCHAR(100),
    status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
    FOREIGN KEY (account_id) REFERENCES secureaccount(id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE guide (
    agriculture_id INT AUTO_INCREMENT PRIMARY KEY,
    agriculture_item_type ENUM('pest', 'weed') NOT NULL,
    common_name VARCHAR(255),
    scientific_name VARCHAR(255),
    key_characteristics TEXT,
    biology TEXT,
    impacts TEXT,
    control TEXT,
    image VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;