CREATE TABLE couriers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT
);

CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL DEFAULT 'pending',
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed', '0612345678', 'motorcycle', 'Fast city delivery'),
('Youssef', '0623456789', 'car', 'Large package delivery'),
('Hamza', '0634567890', 'motorcycle', 'Experienced courier'),
('Omar', '0645678901', 'car', 'Long distance delivery'),
('Mehdi', '0656789012', 'motorcycle', 'Express delivery'),
('Karim', '0667890123', 'car', 'Available for backup');

INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-001', 'Food delivery', 45.00, 'delivered', '2026-08-05', 1),
('ORD-002', 'Electronics package', 120.00, 'pending', '2026-08-08', 2),
('ORD-003', 'Clothing delivery', 65.50, 'delivered', '2026-08-12', 3),
('ORD-004', 'Document delivery', 25.00, 'delivered', '2026-08-15', 4),
('ORD-005', 'Grocery delivery', 80.00, 'pending', '2026-08-20', 5),
('ORD-006', 'Small package', 35.00, 'delivered', '2026-08-25', 1),

('ORD-007', 'Computer accessories', 250.00, 'pending', '2026-09-03', 2),
('ORD-008', 'Book delivery', 40.00, 'delivered', '2026-09-07', 3),
('ORD-009', 'Restaurant order', 55.00, 'delivered', '2026-09-11', 4),
('ORD-010', 'Phone delivery', 180.00, 'pending', '2026-09-16', 5),
('ORD-011', 'Office supplies', 95.00, 'delivered', '2026-09-21', 1),
('ORD-012', 'Clothing package', 110.00, 'pending', '2026-09-27', 2),

('ORD-013', 'Furniture accessories', 320.00, 'delivered', '2026-10-02', 3),
('ORD-014', 'Food delivery', 60.00, 'pending', '2026-10-06', 4),
('ORD-015', 'Laptop delivery', 450.00, 'delivered', '2026-10-10', 5),
('ORD-016', 'Documents package', 30.00, 'delivered', '2026-10-15', 1),
('ORD-017', 'Sports equipment', 210.00, 'pending', '2026-10-20', 2),
('ORD-018', 'Grocery package', 75.00, 'delivered', '2026-10-26', 3),

('ORD-019', 'Headphones delivery', 140.00, 'pending', '2026-11-04', 4),
('ORD-020', 'Kitchen equipment', 190.00, 'delivered', '2026-11-08', 5),
('ORD-021', 'Book package', 50.00, 'delivered', '2026-11-13', 1),
('ORD-022', 'Clothing delivery', 85.00, 'pending', '2026-11-18', 2),
('ORD-023', 'Smartwatch delivery', 220.00, 'delivered', '2026-11-23', 3),
('ORD-024', 'Food package', 42.00, 'pending', '2026-11-28', 4),

('ORD-025', 'Monitor delivery', 380.00, 'delivered', '2026-12-02', 5),
('ORD-026', 'Office chair', 275.00, 'pending', '2026-12-05', 1),
('ORD-027', 'Mobile accessories', 90.00, 'delivered', '2026-12-09', 2),
('ORD-028', 'Printer delivery', 310.00, 'pending', '2026-12-12', 3),
('ORD-029', 'Grocery delivery', 70.00, 'delivered', '2026-12-15', 4),
('ORD-030', 'Package delivery', 100.00, 'pending', '2026-12-17', 5);