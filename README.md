# Delivery Manager

A simple delivery management system built with **MySQL and Docker**. This project helps manage couriers, track deliveries, and analyze delivery activity using SQL queries.

## About the Project

Delivery Manager is a database project designed to organize a delivery service.

It manages two main elements:

- **Couriers:** Store information about delivery workers.
- **Deliveries:** Store information about orders, including their amount, status, date, and assigned courier.

The project uses a relational database to connect deliveries with couriers and retrieve useful information through SQL queries.

## Features

### 1. Courier Management

The database stores courier information:

- Courier ID
- Full name
- Phone number
- Vehicle type (motorcycle or car)
- Description

### 2. Delivery Management

Each delivery contains:

- Order reference
- Delivery description
- Amount
- Delivery status
- Delivery date
- Assigned courier

### 3. Delivery Tracking

Deliveries can have two statuses:

- `pending` – The delivery is waiting to be completed.
- `delivered` – The delivery has been completed.

### 4. Search and Filtering

The project includes SQL queries to:

- Display all deliveries.
- Display all couriers.
- Search for a delivery using its order reference.
- Find pending deliveries.
- Find completed deliveries.
- Find deliveries above a specific amount.
- Filter deliveries by date.
- Search for a courier by name.
- Display deliveries assigned to a specific courier.
- Sort deliveries by amount.

### 5. Statistics and Reports

The project also provides useful statistics:

- Total number of deliveries.
- Total number of couriers.
- Number of pending deliveries.
- Number of completed deliveries.
- Total delivery amount.
- Average delivery amount.
- Highest delivery amount.
- Lowest delivery amount.
- Number of deliveries assigned to each courier.

## Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.4 | Relational database |
| Docker | Run MySQL in a container |
| Docker Compose | Manage the database container |
| SQL | Create tables, insert data and retrieve information |
| Git & GitHub | Version control and project hosting |

## Project Structure

```text
Delivery-Manager/
│
├── database/
│   ├── init/
│   │   └── 01-schema.sql
│   ├── data.sql
│   └── queries.sql
│
├── docs/
│
├── .env
├── .gitignore
├── compose.yaml
└── README.md
```

### Files Description

- `01-schema.sql`: Creates the database tables and defines their relationships.
- `data.sql`: Inserts sample couriers and deliveries.
- `queries.sql`: Contains SQL queries for searching, filtering and generating statistics.
- `compose.yaml`: Configures the MySQL Docker container.
- `.env`: Stores database environment variables.
- `docs/`: Contains project documentation.

## Database Structure

The project contains two tables:

### Couriers

| Column | Type | Description |
|---|---|---|
| id | INT | Primary key |
| name | VARCHAR(100) | Courier name |
| phone | VARCHAR(20) | Phone number |
| vehicle_type | ENUM | Motorcycle or car |
| description | TEXT | Additional information |

### Deliveries

| Column | Type | Description |
|---|---|---|
| id | INT | Primary key |
| order_reference | VARCHAR(50) | Order reference |
| description | TEXT | Delivery description |
| amount | DECIMAL(10,2) | Delivery amount |
| status | ENUM | Pending or delivered |
| delivery_date | DATE | Delivery date |
| courier_id | INT | Foreign key referencing couriers |

### Relationship

One courier can have multiple deliveries, but each delivery is assigned to one courier.

```text
       COURIERS
    ┌──────────────┐
    │ id (PK)      │
    │ name         │
    │ phone        │
    │ vehicle_type │
    └──────┬───────┘
           │
           │ 1
           │
           │ N
    ┌──────┴───────┐
    │  DELIVERIES  │
    │ id (PK)      │
    │ order_ref    │
    │ amount       │
    │ status       │
    │ delivery_date│
    │ courier_id   │
    │ (FK)         │
    └──────────────┘
```

## Getting Started

Follow these steps to run the project locally.

### Requirements

Make sure you have installed:

- Docker
- Docker Compose
- Git

### 1. Clone the Repository

```bash
git clone YOUR_REPOSITORY_URL
cd Delivery-Manager
```

Replace `YOUR_REPOSITORY_URL` with your GitHub repository URL.

### 2. Configure Environment Variables

Create or check your `.env` file.

It should contain the database configuration expected by your `compose.yaml`.

**Important:** Never share or commit your real database passwords. Keep `.env` out of Git.

### 3. Start the Database

Run:

```bash
docker compose up -d
```

Check whether the container is running:

```bash
docker ps
```

### 4. Access MySQL

Connect to the MySQL container:

```bash
docker exec -it delivery-mysql mysql -u delivery_user -p delivery_service
```

Enter your database password when prompted.

### 5. Verify the Database

Inside MySQL, execute:

```sql
SHOW TABLES;
```

You should see:

```text
couriers
deliveries
```

Check the number of records:

```sql
SELECT COUNT(*) FROM couriers;

SELECT COUNT(*) FROM deliveries;
```

The sample dataset contains 6 couriers and 30 deliveries.

## Running SQL Queries

The SQL queries are available in:

```text
database/queries.sql
```

You can execute individual queries directly inside the MySQL terminal.

### Examples

**Display all deliveries:**

```sql
SELECT * FROM deliveries;
```

**Display pending deliveries:**

```sql
SELECT *
FROM deliveries
WHERE status = 'pending';
```

**Find deliveries above 100:**

```sql
SELECT *
FROM deliveries
WHERE amount > 100;
```

**Count deliveries for each courier:**

```sql
SELECT
    c.name,
    COUNT(d.id) AS total_deliveries
FROM couriers c
LEFT JOIN deliveries d
    ON c.id = d.courier_id
GROUP BY c.id, c.name;
```

## Project Objectives

Through this project, I practiced:

- Creating relational database tables.
- Understanding primary keys and foreign keys.
- Using SQL data types and constraints.
- Inserting and managing relational data.
- Filtering and sorting records.
- Using aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MIN()` and `MAX()`.
- Connecting tables using `JOIN`.
- Understanding and using Docker to run MySQL.

## Future Improvements

Possible improvements for future versions:

- Add a PHP interface to manage couriers and deliveries.
- Add, update and delete couriers.
- Add, update and delete deliveries.
- Build a dashboard with delivery statistics.
- Add more delivery statuses.
- Implement user authentication.

## Author

**Salaheddine Mesbahi**


---

*This project was developed as a practical exercise to learn SQL, relational databases and Docker.*