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

