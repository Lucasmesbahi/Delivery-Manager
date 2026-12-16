CREATE TABLE couriers(
	id INT AUTO_INCREMENT PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE,
	Phone VARCHAR(20) NOT NULL,
	vehicule ENUM('motor' , 'car') NOT NULL,
	description TEXT
);

