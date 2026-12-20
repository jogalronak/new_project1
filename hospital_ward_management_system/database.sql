CREATE DATABASE IF NOT EXISTS student CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE student;

CREATE TABLE IF NOT EXISTS A_users (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(120) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 role ENUM('admin','nurse','doctor') NOT NULL,
 phone VARCHAR(25) NULL,
 is_active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS A_wards (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 code VARCHAR(12) NOT NULL UNIQUE,
 capacity INT UNSIGNED NOT NULL,
 daily_rate DECIMAL(10,2) NOT NULL DEFAULT 1500.00,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT chk_ward_capacity CHECK(capacity > 0),
 CONSTRAINT chk_ward_rate CHECK(daily_rate >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS A_beds (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 ward_id BIGINT UNSIGNED NOT NULL,
 bed_number VARCHAR(30) NOT NULL UNIQUE,
 status ENUM('available','occupied','maintenance') NOT NULL DEFAULT 'available',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_bed_ward FOREIGN KEY(ward_id) REFERENCES A_wards(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS A_patients (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 patient_code VARCHAR(30) NOT NULL UNIQUE,
 full_name VARCHAR(150) NOT NULL,
 dob DATE NOT NULL,
 gender ENUM('Male','Female','Other') NOT NULL,
 phone VARCHAR(25) NULL,
 created_by BIGINT UNSIGNED NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_patient_creator FOREIGN KEY(created_by) REFERENCES A_users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS A_admissions (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 patient_id BIGINT UNSIGNED NOT NULL,
 bed_id BIGINT UNSIGNED NOT NULL,
 doctor_id BIGINT UNSIGNED NOT NULL,
 admission_date DATE NOT NULL,
 discharge_date DATE NULL,
 reason VARCHAR(500) NULL,
 status ENUM('admitted','discharged') NOT NULL DEFAULT 'admitted',
 admitted_by BIGINT UNSIGNED NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_admission_patient FOREIGN KEY(patient_id) REFERENCES A_patients(id) ON DELETE RESTRICT,
 CONSTRAINT fk_admission_bed FOREIGN KEY(bed_id) REFERENCES A_beds(id) ON DELETE RESTRICT,
 CONSTRAINT fk_admission_doctor FOREIGN KEY(doctor_id) REFERENCES A_users(id) ON DELETE RESTRICT,
 CONSTRAINT fk_admission_user FOREIGN KEY(admitted_by) REFERENCES A_users(id) ON DELETE SET NULL,
 INDEX idx_admission_status(status),
 INDEX idx_admission_dates(admission_date,discharge_date)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS A_nurse_shifts (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nurse_id BIGINT UNSIGNED NOT NULL,
 ward_id BIGINT UNSIGNED NOT NULL,
 shift_date DATE NOT NULL,
 start_time TIME NOT NULL,
 end_time TIME NOT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_shift_nurse FOREIGN KEY(nurse_id) REFERENCES A_users(id) ON DELETE RESTRICT,
 CONSTRAINT fk_shift_ward FOREIGN KEY(ward_id) REFERENCES A_wards(id) ON DELETE RESTRICT,
 CONSTRAINT chk_shift_time CHECK(start_time < end_time),
 INDEX idx_nurse_shift(nurse_id,shift_date)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS A_bills (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 admission_id BIGINT UNSIGNED NOT NULL UNIQUE,
 nights INT UNSIGNED NOT NULL,
 rate_per_night DECIMAL(10,2) NOT NULL,
 total_amount DECIMAL(12,2) NOT NULL,
 generated_at DATETIME NOT NULL,
 CONSTRAINT fk_bill_admission FOREIGN KEY(admission_id) REFERENCES A_admissions(id) ON DELETE RESTRICT,
 CONSTRAINT chk_bill_values CHECK(nights > 0 AND rate_per_night >= 0 AND total_amount >= 0)
) ENGINE=InnoDB;

-- Demo accounts: password for all three users is "password".
INSERT IGNORE INTO A_users(name,email,password_hash,role) VALUES
('System Administrator','admin@carepoint.test','$2y$12$bZ1BMpoigRrsgtV0j7aYAeqyHV2naeaZcdGYvx.kCF2kEGpQqebKy','admin'),
('Nurse Priya','nurse@carepoint.test','$2y$12$bZ1BMpoigRrsgtV0j7aYAeqyHV2naeaZcdGYvx.kCF2kEGpQqebKy','nurse'),
('Dr. Arjun Shah','doctor@carepoint.test','$2y$12$bZ1BMpoigRrsgtV0j7aYAeqyHV2naeaZcdGYvx.kCF2kEGpQqebKy','doctor');

INSERT IGNORE INTO A_wards(name,code,capacity,daily_rate) VALUES
('General Ward','GEN',8,1500.00),('ICU','ICU',4,5000.00),('Private Ward','PVT',6,3500.00);
INSERT IGNORE INTO A_beds(ward_id,bed_number)
SELECT w.id,CONCAT(w.code,'-',LPAD(n.num,2,'0')) FROM A_wards w
JOIN (SELECT 1 num UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8) n
ON n.num<=w.capacity;
