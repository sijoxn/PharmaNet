-- PharmaNet: Unified Sector Pharmacy Network
-- Sample Academic Database (No real medical availability data)

CREATE DATABASE IF NOT EXISTS pharmanet_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE pharmanet_db;

DROP TABLE IF EXISTS medicine_availability;
DROP TABLE IF EXISTS medicines;
DROP TABLE IF EXISTS pharmacies;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE medicines (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(150) NOT NULL,
    generic_name VARCHAR(150) DEFAULT NULL,
    category VARCHAR(80) DEFAULT NULL,
    form VARCHAR(60) DEFAULT NULL,
    strength VARCHAR(60) DEFAULT NULL
) ENGINE=InnoDB;

CREATE TABLE pharmacies (
    pharmacy_id INT AUTO_INCREMENT PRIMARY KEY,
    pharmacy_name VARCHAR(150) NOT NULL,
    area VARCHAR(80) NOT NULL,
    address VARCHAR(200) DEFAULT NULL,
    contact_phone VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE medicine_availability (
    availability_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_id INT NOT NULL,
    pharmacy_id INT NOT NULL,
    advertised_price DECIMAL(10,2) DEFAULT NULL,
    status ENUM('Available', 'Unavailable', 'Not Recently Confirmed') NOT NULL DEFAULT 'Not Recently Confirmed',
    last_updated DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (pharmacy_id) REFERENCES pharmacies(pharmacy_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Demo User Account
-- Email: saja@pharmanet.edu
-- Password: Password123!
INSERT INTO users (full_name, email, password_hash) VALUES
('Saja Al-Hashash', 'saja@pharmanet.edu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

-- Sample Medicines
INSERT INTO medicines (medicine_name, generic_name, category, form, strength) VALUES
('Paracetamol', 'Acetaminophen', 'Analgesic', 'Tablet', '500 mg'),
('Amoxicillin', 'Amoxicillin Trihydrate', 'Antibiotic', 'Capsule', '500 mg'),
('Ibuprofen', 'Ibuprofen', 'Anti-inflammatory', 'Tablet', '400 mg'),
('Omeprazole', 'Omeprazole', 'Gastrointestinal', 'Capsule', '20 mg'),
('Metformin', 'Metformin HCl', 'Antidiabetic', 'Tablet', '850 mg'),
('Insulin Glargine', 'Insulin Glargine', 'Antidiabetic', 'Injection Pen', '100 IU/mL'),
('Salbutamol Inhaler', 'Albuterol', 'Respiratory', 'Inhaler', '100 mcg'),
('Azithromycin', 'Azithromycin', 'Antibiotic', 'Tablet', '500 mg'),
('Loratadine', 'Loratadine', 'Antihistamine', 'Tablet', '10 mg'),
('Oral Rehydration Salts', 'ORS', 'Hydration', 'Sachet', '20.5 g');

-- Sample Pharmacies (Gaza Strip areas - Sample Data Only)
INSERT INTO pharmacies (pharmacy_name, area, address, contact_phone) VALUES
('Al-Shifa Community Pharmacy', 'Gaza City', 'Omar Al-Mukhtar St (Sample)', '059-000-1001'),
('Al-Rimal Care Pharmacy', 'Gaza City', 'Al-Wehda St (Sample)', '059-000-1002'),
('Nasser Health Pharmacy', 'Khan Yunis', 'Jamal Abdel Nasser St (Sample)', '059-000-2001'),
('Al-Amal Pharmacy', 'Khan Yunis', 'Al-Bahr St (Sample)', '059-000-2002'),
('Al-Aqsa Central Pharmacy', 'Deir al-Balah', 'Salah al-Din Rd (Sample)', '059-000-3001'),
('Al-Nuseirat Wellness Pharmacy', 'Nuseirat', 'Main Market St (Sample)', '059-000-4001'),
('Jabalia Medical Pharmacy', 'Jabalia', 'Al-Awda Square (Sample)', '059-000-5001'),
('Beit Lahia Care Pharmacy', 'Beit Lahia', 'Main Street (Sample)', '059-000-6001');

-- Sample Medicine Availability Records
INSERT INTO medicine_availability (medicine_id, pharmacy_id, advertised_price, status, last_updated) VALUES
(1, 1, 5.00, 'Available', '2026-12-20 10:30:00'),
(1, 3, 6.00, 'Available', '2026-12-21 14:15:00'),
(1, 5, 5.50, 'Not Recently Confirmed', '2026-12-10 09:00:00'),
(2, 1, 18.00, 'Available', '2026-12-22 11:20:00'),
(2, 4, NULL, 'Unavailable', '2026-12-21 16:40:00'),
(2, 7, 20.00, 'Not Recently Confirmed', '2026-12-08 13:10:00'),
(3, 2, 10.00, 'Available', '2026-12-23 09:45:00'),
(3, 6, 11.00, 'Available', '2026-12-22 18:00:00'),
(4, 3, 25.00, 'Available', '2026-12-23 12:00:00'),
(4, 8, 24.00, 'Not Recently Confirmed', '2026-12-05 15:30:00'),
(5, 1, 22.00, 'Available', '2026-12-24 10:00:00'),
(5, 5, NULL, 'Unavailable', '2026-12-20 17:20:00'),
(6, 2, 95.00, 'Not Recently Confirmed', '2026-12-02 11:00:00'),
(6, 3, NULL, 'Unavailable', '2026-12-24 08:30:00'),
(7, 4, 32.00, 'Available', '2026-12-23 13:45:00'),
(7, 7, 35.00, 'Available', '2026-12-21 10:15:00'),
(8, 2, 28.00, 'Available', '2026-12-22 16:10:00'),
(8, 6, NULL, 'Unavailable', '2026-12-19 14:00:00'),
(9, 5, 12.00, 'Available', '2026-12-23 11:50:00'),
(10, 1, 4.00, 'Available', '2026-12-24 09:20:00'),
(10, 8, 4.50, 'Available', '2026-12-22 15:40:00');
