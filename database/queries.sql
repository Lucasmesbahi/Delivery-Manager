SELECT * FROM deliveries;

SELECT * FROM couriers;

SELECT * FROM deliveries
WHERE order_reference = 'ORD-001';

SELECT * FROM deliveries
WHERE status = 'pending';

SELECT * FROM deliveries
WHERE status = 'delivered';

SELECT * FROM deliveries
WHERE amount > 100;

SELECT * FROM deliveries
WHERE delivery_date BETWEEN '2026-09-01' AND '2026-10-31';

SELECT * FROM couriers
WHERE name = 'Ahmed';

SELECT d.*, c.name AS courier_name
FROM deliveries d
JOIN couriers c ON d.courier_id = c.id
WHERE c.name = 'Youssef';

SELECT * FROM deliveries
ORDER BY amount DESC;

SELECT COUNT(*) AS total_deliveries
FROM deliveries;

SELECT COUNT(*) AS total_couriers
FROM couriers;

SELECT COUNT(*) AS pending_deliveries
FROM deliveries
WHERE status = 'pending';

SELECT COUNT(*) AS delivered_deliveries
FROM deliveries
WHERE status = 'delivered';

SELECT SUM(amount) AS total_amount
FROM deliveries;

SELECT AVG(amount) AS average_amount
FROM deliveries;

SELECT MAX(amount) AS highest_amount
FROM deliveries;

SELECT MIN(amount) AS lowest_amount
FROM deliveries;

SELECT c.name, COUNT(d.id) AS total_deliveries
FROM couriers c
LEFT JOIN deliveries d ON c.id = d.courier_id
GROUP BY c.id, c.name;