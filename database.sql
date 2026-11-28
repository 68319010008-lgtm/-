CREATE DATABASE IF NOT EXISTS sawang_carwash CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sawang_carwash;

DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS packages;
DROP TABLE IF EXISTS bookings;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    fullname VARCHAR(100) NOT NULL,
    phone VARCHAR(20) DEFAULT '',
    role ENUM('customer', 'admin') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, password, fullname, phone, role) VALUES 
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ผู้ดูแลระบบ สว่างเทคนิค', '089-999-8888', 'admin'),
('user', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'สมชาย ใจดี', '081-234-5678', 'customer');

CREATE TABLE packages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title_th VARCHAR(150) NOT NULL,
    title_en VARCHAR(150) NOT NULL,
    title_zh VARCHAR(150) NOT NULL,
    desc_th TEXT NOT NULL,
    desc_en TEXT NOT NULL,
    desc_zh TEXT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

INSERT INTO packages (title_th, title_en, title_zh, desc_th, desc_en, desc_zh, price) VALUES
('ล้างสี + ดูดฝุ่น (Standard)', 'Wash + Vacuum (Standard)', '标准洗车 + 吸尘 (Standard)', 'ล้างภายนอกโฟมละเอียด, ดูดฝุ่นภายในห้องโดยสาร, เคลือบเงายางรถยนต์', 'Micro-foam exterior wash, Interior cabin vacuuming, Tire shine coating', '精细泡沫外部清洗, 车内驾驶室吸尘, 轮胎上光护理', 180.00),
('ล้างสี + เคลือบแก้ว (Premium)', 'Wash + Glass Coating (Premium)', '洗车 + 镀晶打蜡 (Premium)', 'ล้างสี ดูดฝุ่น อบโอโซนฆ่าเชื้อ, ลงน้ำยาเคลือบสีเงาฉ่ำ, บำรุงเบาะหนังและคอนโซล', 'Wash, vacuum & ozone disinfection, Deep gloss paint sealant, Leather & console conditioning', '洗车、吸尘及臭氧杀菌, 高光泽漆面封釉, 真皮座椅及中控台保养', 450.00),
('ซักเบาะพรม + ล้างห้องเครื่อง (VIP)', 'Interior Deep Clean + Engine (VIP)', '深度内饰清洗 + 发动机舱 (VIP)', 'ฟอกเบาะ ซักพรม ขจัดคราบฝังลึก, ล้างห้องเครื่องด้วยน้ำยาเฉพาะทาง, เคลือบสีเต็มระบบ', 'Seat & carpet shampoo extraction, Specialized engine bay detailing, Full exterior ceramic wax', '座椅地毯深度去污清洗, 专用药剂清洗发动机舱, 全车高级镀膜保护', 1200.00);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    queue_code VARCHAR(20) NOT NULL UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    car_plate VARCHAR(30) NOT NULL,
    car_type VARCHAR(50) NOT NULL,
    service_package VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    booking_date DATE NOT NULL,
    booking_time VARCHAR(20) NOT NULL,
    status ENUM('pending', 'washing', 'completed', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
