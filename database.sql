-- =============================================
-- JAL JEEWAN MISSION - Water Management System
-- Database: jaljeewan_db
-- =============================================

CREATE DATABASE IF NOT EXISTS jaljeewan_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jaljeewan_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    password VARCHAR(255) NOT NULL,
    area VARCHAR(100) NOT NULL,
    address TEXT,
    role ENUM('user','admin') DEFAULT 'user',
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Complaints (Leakage Reports) Table
CREATE TABLE IF NOT EXISTS complaints (
    id INT AUTO_INCREMENT PRIMARY KEY,
    complaint_id VARCHAR(20) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    photo VARCHAR(255),
    status ENUM('pending','in_progress','resolved','rejected') DEFAULT 'pending',
    priority ENUM('low','medium','high','critical') DEFAULT 'medium',
    assigned_to VARCHAR(100),
    admin_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Tanker Requests Table
CREATE TABLE IF NOT EXISTS tanker_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_id VARCHAR(20) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    area VARCHAR(100) NOT NULL,
    address TEXT NOT NULL,
    phone VARCHAR(15) NOT NULL,
    reason TEXT NOT NULL,
    urgency ENUM('normal','urgent','emergency') DEFAULT 'normal',
    requested_date DATE NOT NULL,
    status ENUM('pending','approved','rejected','delivered') DEFAULT 'pending',
    admin_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Water Schedule Table
CREATE TABLE IF NOT EXISTS water_schedule (
    id INT AUTO_INCREMENT PRIMARY KEY,
    area VARCHAR(100) NOT NULL,
    monday VARCHAR(100),
    tuesday VARCHAR(100),
    wednesday VARCHAR(100),
    thursday VARCHAR(100),
    friday VARCHAR(100),
    saturday VARCHAR(100),
    sunday VARCHAR(100),
    duration_hours DECIMAL(4,1),
    notes TEXT,
    status ENUM('active','inactive') DEFAULT 'active',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Water Usage Table
CREATE TABLE IF NOT EXISTS water_usage (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    usage_date DATE NOT NULL,
    liters_used DECIMAL(8,2) NOT NULL,
    household_members INT DEFAULT 1,
    notes VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Notifications Table
CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    type ENUM('alert','info','warning','success') DEFAULT 'info',
    target ENUM('all','area','user') DEFAULT 'all',
    target_area VARCHAR(100),
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- =============================================
-- SAMPLE DATA
-- =============================================

-- Admin User (password: admin123)
INSERT INTO users (name, email, phone, password, area, role) VALUES
('Admin Jal Board', 'admin@jaljeewan.gov.in', '9999999999', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'All Areas', 'admin');

-- Sample Users (password: user123)
INSERT INTO users (name, email, phone, password, area, address) VALUES
('Ramesh Kumar', 'ramesh@email.com', '9876543210', '$2y$10$TKh8H1.PVCXuGkOgEDlnpuTBmFyRWjf8FGHcH1gONFGVXJVQxLrAW', 'Sector A', 'House No 12, Sector A'),
('Priya Singh', 'priya@email.com', '9876543211', '$2y$10$TKh8H1.PVCXuGkOgEDlnpuTBmFyRWjf8FGHcH1gONFGVXJVQxLrAW', 'Sector B', 'Flat 5, Block C, Sector B'),
('Amit Sharma', 'amit@email.com', '9876543212', '$2y$10$TKh8H1.PVCXuGkOgEDlnpuTBmFyRWjf8FGHcH1gONFGVXJVQxLrAW', 'Sector C', 'Plot 89, Sector C');

-- Water Schedule
INSERT INTO water_schedule (area, monday, tuesday, wednesday, thursday, friday, saturday, sunday, duration_hours, notes) VALUES
('Sector A', '6:00 AM - 8:00 AM', '6:00 AM - 8:00 AM', '6:00 AM - 8:00 AM', '6:00 AM - 8:00 AM', '6:00 AM - 8:00 AM', '6:00 AM - 9:00 AM', '7:00 AM - 9:00 AM', 2, 'Morning supply only'),
('Sector B', '5:00 AM - 7:00 AM', '5:00 AM - 7:00 AM', '5:00 AM - 7:00 AM', '5:00 AM - 7:00 AM', '5:00 AM - 7:00 AM', '5:00 AM - 8:00 AM', '6:00 AM - 8:00 AM', 2, 'Early morning supply'),
('Sector C', '7:00 AM - 9:00 AM', '7:00 AM - 9:00 AM', '7:00 AM - 9:00 AM', '7:00 AM - 9:00 AM', '7:00 AM - 9:00 AM', '7:00 AM - 10:00 AM', '8:00 AM - 10:00 AM', 2, 'Normal schedule'),
('Sector D', '4:00 PM - 6:00 PM', '4:00 PM - 6:00 PM', '4:00 PM - 6:00 PM', '4:00 PM - 6:00 PM', '4:00 PM - 6:00 PM', '4:00 PM - 7:00 PM', '5:00 PM - 7:00 PM', 2, 'Evening supply'),
('Old City', '6:00 AM - 8:00 AM', 'No Supply', '6:00 AM - 8:00 AM', 'No Supply', '6:00 AM - 8:00 AM', '6:00 AM - 9:00 AM', 'No Supply', 2, 'Alternate days'),
('New Colony', '6:00 AM - 9:00 AM', '6:00 AM - 9:00 AM', '6:00 AM - 9:00 AM', '6:00 AM - 9:00 AM', '6:00 AM - 9:00 AM', '6:00 AM - 10:00 AM', '7:00 AM - 10:00 AM', 3, 'Extended supply');

-- Sample Complaints
INSERT INTO complaints (complaint_id, user_id, title, description, location, status, priority) VALUES
('CMP-2024-0001', 2, 'Major pipe leakage on main road', 'Large water leakage near the main road junction. Water is flowing continuously for 2 days.', 'Sector A, Near Junction Road', 'in_progress', 'high'),
('CMP-2024-0002', 3, 'No water supply for 3 days', 'Our area has not received any water supply for 3 consecutive days.', 'Sector B, Block C', 'pending', 'critical'),
('CMP-2024-0003', 4, 'Low water pressure', 'Water pressure is very low in our locality. Only trickle of water comes.', 'Sector C, Plot 89', 'resolved', 'medium');

-- Sample Tanker Requests
INSERT INTO tanker_requests (request_id, user_id, area, address, phone, reason, urgency, requested_date, status) VALUES
('TNK-2024-0001', 2, 'Sector A', 'House No 12, Sector A', '9876543210', 'No water supply for 5 days', 'urgent', CURDATE(), 'pending'),
('TNK-2024-0002', 3, 'Sector B', 'Flat 5, Block C', '9876543211', 'Wedding function tomorrow', 'emergency', CURDATE(), 'approved');

-- Sample Notifications
INSERT INTO notifications (title, message, type, target) VALUES
('Maintenance Alert', 'Water supply will be interrupted on 26th March from 10 AM to 2 PM for pipeline maintenance in all sectors.', 'warning', 'all'),
('New Online Services', 'You can now file leakage complaints and request tankers online through our portal.', 'info', 'all'),
('Water Conservation', 'Please save water. Summer season is approaching. Avoid wastage.', 'alert', 'all');

-- =============================================
-- NEW TABLES: Billing, Resource Planning, Daily Usage Log
-- =============================================

-- Bills Table
CREATE TABLE IF NOT EXISTS bills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    bill_number VARCHAR(30) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    bill_month VARCHAR(20) NOT NULL,
    bill_year INT NOT NULL,
    units_consumed DECIMAL(8,2) DEFAULT 0,
    base_amount DECIMAL(10,2) NOT NULL,
    late_fee DECIMAL(10,2) DEFAULT 0,
    discount DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2) NOT NULL,
    paid_amount DECIMAL(10,2) DEFAULT 0,
    payment_mode ENUM('cash','upi','netbanking','cheque','card') DEFAULT 'cash',
    payment_date DATETIME,
    status ENUM('unpaid','paid','partial','overdue') DEFAULT 'unpaid',
    due_date DATE NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Resource Planning Table
CREATE TABLE IF NOT EXISTS resources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    resource_name VARCHAR(100) NOT NULL,
    resource_type ENUM('pump','pipe','tank','vehicle','chemical','tool','other') NOT NULL,
    area VARCHAR(100),
    quantity INT DEFAULT 1,
    unit VARCHAR(20) DEFAULT 'unit',
    condition_status ENUM('good','fair','poor','under_repair','retired') DEFAULT 'good',
    assigned_to VARCHAR(100),
    purchase_date DATE,
    next_maintenance DATE,
    cost DECIMAL(10,2),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Daily Usage Log Table (admin logs daily supply)
CREATE TABLE IF NOT EXISTS daily_usage_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    log_date DATE NOT NULL,
    area VARCHAR(100) NOT NULL,
    supply_hours DECIMAL(4,1) DEFAULT 0,
    total_liters DECIMAL(12,2) DEFAULT 0,
    households_served INT DEFAULT 0,
    pump_status ENUM('operational','partial','down') DEFAULT 'operational',
    issues TEXT,
    logged_by VARCHAR(100) DEFAULT 'Admin',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Staff Table
CREATE TABLE IF NOT EXISTS staff (
    id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15) NOT NULL,
    role ENUM('engineer','plumber','driver','supervisor','clerk','other') DEFAULT 'other',
    area VARCHAR(100),
    salary DECIMAL(10,2),
    join_date DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample Bills
INSERT INTO bills (bill_number, user_id, bill_month, bill_year, units_consumed, base_amount, late_fee, total_amount, status, due_date) VALUES
('BILL-2025-0001', 2, 'February', 2025, 12.5, 250.00, 0, 250.00, 'paid', '2025-03-10'),
('BILL-2025-0002', 3, 'February', 2025, 15.0, 300.00, 50, 350.00, 'overdue', '2025-03-10'),
('BILL-2025-0003', 4, 'February', 2025, 10.0, 200.00, 0, 200.00, 'unpaid', '2025-03-10'),
('BILL-2025-0004', 2, 'March', 2025, 13.0, 260.00, 0, 260.00, 'unpaid', '2025-04-10');

-- Sample Resources
INSERT INTO resources (resource_name, resource_type, area, quantity, unit, condition_status, assigned_to, cost) VALUES
('Main Supply Pump A', 'pump', 'Sector A', 1, 'unit', 'good', 'Ramesh Engineer', 45000.00),
('Main Supply Pump B', 'pump', 'Sector B', 1, 'unit', 'fair', 'Suresh Engineer', 45000.00),
('Water Tanker No. 1', 'vehicle', 'All Areas', 1, 'unit', 'good', 'Rakesh Driver', 800000.00),
('Water Tanker No. 2', 'vehicle', 'All Areas', 1, 'unit', 'under_repair', 'Workshop', 800000.00),
('Chlorine Stock', 'chemical', 'All Areas', 500, 'kg', 'good', 'Store', 25000.00),
('16mm PVC Pipe', 'pipe', 'Sector C', 200, 'meter', 'good', 'Store', 12000.00);

-- Sample Daily Log
INSERT INTO daily_usage_log (log_date, area, supply_hours, total_liters, households_served, pump_status, logged_by) VALUES
(CURDATE(), 'Sector A', 2.0, 45000, 150, 'operational', 'Admin'),
(CURDATE(), 'Sector B', 2.0, 38000, 120, 'operational', 'Admin'),
(CURDATE(), 'Sector C', 1.5, 30000, 100, 'partial', 'Admin'),
(DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Sector A', 2.0, 46000, 150, 'operational', 'Admin'),
(DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Sector B', 2.0, 37000, 120, 'operational', 'Admin');

-- Sample Staff
INSERT INTO staff (staff_id, name, phone, role, area, salary, join_date) VALUES
('STF-001', 'Ramesh Engineer', '9812345001', 'engineer', 'Sector A', 35000, '2020-06-01'),
('STF-002', 'Suresh Plumber', '9812345002', 'plumber', 'Sector B', 22000, '2021-03-15'),
('STF-003', 'Rakesh Driver', '9812345003', 'driver', 'All Areas', 18000, '2019-08-10');
