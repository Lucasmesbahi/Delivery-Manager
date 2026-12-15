-- Active: 1796998694105@@127.0.0.1@3306@testdb
DROP DATABASE IF EXISTS delivery_service;

CREATE DATABASE delivery_service;

USE delivery_service;

CREATE TABLE couriers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    description TEXT
);

CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id)
);

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed', '+212600000001', 'motorcycle', 'Fast delivery'),
('Youssef', '+212600000002', 'car', 'City delivery'),
('Hamza', '+212600000003', 'motorcycle', NULL),
('Omar', '+212600000004', 'car', 'Long distance'),
('Mehdi', '+212600000005', 'motorcycle', NULL),
('Karim', '+212600000006', 'car', 'Experienced courier'),
('Said', '+212600000007', 'motorcycle', 'New courier');