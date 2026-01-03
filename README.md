# 🚗 Vehicle Rental Database System

A complete PostgreSQL database implementation for a vehicle rental management system with users, vehicles, and bookings.

---

## 📋 Project Overview

This project demonstrates a relational database design for managing vehicle rentals. The system tracks:

- **Users** - Admin and regular users with contact information
- **Vehicles** - Cars, bikes, and trucks with availability status
- **Bookings** - Rental transactions linking users to vehicles

The database uses PostgreSQL's ENUM types for constrained values, foreign keys for referential integrity, and demonstrates various SQL operations including JOINs, filtering, and aggregation.

---

## 🗂️ Database Schema

### Tables Structure

**users**
- `user_id` (Primary Key) - Auto-incrementing unique identifier
- `name` - User's full name
- `email` - Unique email address
- `phone` - Contact number
- `role` - ENUM: 'admin' or 'user' (default: 'user')

**vehicles**
- `vehicle_id` (Primary Key) - Auto-incrementing unique identifier
- `vehicle_name` - Name/model of the vehicle
- `type` - ENUM: 'car', 'bike', or 'truck' (default: 'car')
- `model` - Manufacturing year
- `registration_number` - Unique registration plate
- `rental_price` - Daily rental price
- `status` - ENUM: 'available', 'maintenance', or 'rented' (default: 'available')

**bookings**
- `booking_id` (Primary Key) - Auto-incrementing unique identifier
- `user_id` (Foreign Key) - References users(user_id)
- `vehicle_id` (Foreign Key) - References vehicles(vehicle_id)
- `start_date` - Rental start date
- `end_date` - Rental end date
- `booking_status` - ENUM: 'completed', 'confirmed', or 'pending' (default: 'completed')
- `total_cost` - Total rental cost

---

## 🔗 Entity Relationships

- **Users → Bookings**: One-to-Many (one user can make multiple bookings)
- **Vehicles → Bookings**: One-to-Many (one vehicle can have multiple bookings over time)
- **Bookings**: Junction table linking users and vehicles

---

## 📊 Sample Data

### Users (10 records)
- 3 Admins: John Doe, David Brown, Anna Taylor
- 7 Regular Users: Jane Smith, Mike Johnson, Sarah Williams, Emily Davis, Chris Wilson, Lisa Anderson, Tom Martinez

### Vehicles (10 records)
- 4 Toyota Corollas (various years)
- 3 Yamaha R15 bikes
- 2 Ford Ranger trucks
- 1 Honda Civic

### Bookings (10 records)
- 4 Completed bookings
- 3 Confirmed bookings
- 3 Pending bookings

---

## 🔍 Query Explanations

### Query 1: Get All Booking Details with User and Vehicle Information

**Purpose:** Display comprehensive booking information by joining all three tables.

**Query:**
```sql
SELECT
  booking_id,
  name,
  vehicle_name,
  start_date,
  end_date,
  booking_status
FROM
  bookings
  JOIN users ON bookings.user_id = users.user_id
  JOIN vehicles ON bookings.vehicle_id = vehicles.vehicle_id;
```

**Explanation:**
- Uses **INNER JOIN** to combine data from three tables
- Returns only bookings that have valid users and vehicles
- Shows customer name, vehicle details, and booking dates in one result set

**Use Case:** Generate a complete booking report for management

---

### Query 2: Find All Available Cars

**Purpose:** Filter vehicles to show only available cars for rental.

**Query:**
```sql
SELECT
  *
FROM
  vehicles
WHERE
  status = 'available'
  AND type = 'car';
```

**Explanation:**
- Uses **WHERE** clause with multiple conditions
- **AND** operator ensures both conditions must be true
- Filters by status (available) and type (car)

**Use Case:** Customer wants to see which cars are ready to rent

---

### Query 3: Get All Vehicles Not Currently Rented

**Purpose:** Find vehicles that are either available or under maintenance (not rented).

**Query:**
```sql
SELECT
  *
FROM
  vehicles
WHERE
  status <> 'rented';
```

**Explanation:**
- Uses **not equal operator** (`<>`)
- Returns vehicles with status 'available' or 'maintenance'
- Excludes only vehicles currently rented

**Use Case:** Check which vehicles are in the garage/available for service

---

### Query 4: Find Popular Vehicles (Booked More Than 3 Times)

**Purpose:** Identify vehicles with high demand by counting bookings.

**Query:**
```sql
SELECT
  vehicle_name,
  COUNT(vehicle_name)
FROM
  bookings
  JOIN vehicles ON bookings.vehicle_id = vehicles.vehicle_id
GROUP BY
  vehicle_name
HAVING
  COUNT(vehicle_name) > 3;
```

**Explanation:**
- Uses **JOIN** to connect bookings with vehicle details
- **GROUP BY** aggregates data by vehicle name
- **COUNT()** function counts bookings per vehicle
- **HAVING** clause filters groups with more than 3 bookings
  - Note: **WHERE** filters rows before grouping
  - **HAVING** filters groups after aggregation

**Use Case:** Identify popular vehicles to purchase more similar models or adjust pricing

---

## 🚀 Setup Instructions

### Prerequisites
- PostgreSQL (v12 or higher)
- psql command line tool or pgAdmin

### Installation Steps

1. **Create Database**
```bash
createdb vehicle_rental_db
```

2. **Connect to Database**
```bash
psql -d vehicle_rental_db
```

3. **Run the SQL Script**
Execute the `queries.sql` file in order:
```bash
psql -d vehicle_rental_db -f queries.sql
```

Or copy-paste each section from the queries.sql file into psql.

---

## 📝 Key Concepts Demonstrated

### 1. **ENUM Types**
- Custom data types with predefined values
- Ensures data consistency (e.g., role can only be 'admin' or 'user')
- Better than VARCHAR with CHECK constraints

### 2. **Foreign Keys**
- Maintains referential integrity
- Prevents orphaned records
- Links tables together

### 3. **JOINs**
- **INNER JOIN**: Returns matching records from both tables
- Combines related data from multiple tables

### 4. **Filtering**
- **WHERE**: Filters individual rows
- **HAVING**: Filters grouped results
- Comparison operators: `=`, `<>`, `AND`, `OR`

### 5. **Aggregation**
- **COUNT()**: Counts records
- **GROUP BY**: Groups rows with same values
- Used for statistics and reporting

---

## 🧪 Testing Queries

### Verify Data
```sql
-- Check all tables
SELECT COUNT(*) FROM users;      -- Should return 10
SELECT COUNT(*) FROM vehicles;   -- Should return 10
SELECT COUNT(*) FROM bookings;   -- Should return 10

-- Check relationships
SELECT * FROM bookings WHERE user_id = 2;    -- Jane's bookings
SELECT * FROM bookings WHERE vehicle_id = 3; -- Toyota Corolla (DHK-1003) bookings
```

### Additional Practice Queries
```sql
-- 1. Find all pending bookings
SELECT * FROM bookings WHERE booking_status = 'pending';

-- 2. Count bookings per user
SELECT user_id, COUNT(*) as total_bookings
FROM bookings
GROUP BY user_id
ORDER BY total_bookings DESC;

-- 3. Calculate total revenue
SELECT SUM(total_cost) as total_revenue FROM bookings;

-- 4. Find most expensive available vehicle
SELECT * FROM vehicles 
WHERE status = 'available' 
ORDER BY rental_price DESC 
LIMIT 1;

-- 5. Get admin users only
SELECT * FROM users WHERE role = 'admin';
```

---

## 📚 Learning Outcomes

After completing this project, you will understand:

✅ Database design with multiple related tables  
✅ Creating and using ENUM types  
✅ Implementing foreign key constraints  
✅ Writing JOIN queries to combine data  
✅ Using WHERE vs HAVING clauses  
✅ Performing aggregations with GROUP BY  
✅ Filtering data with multiple conditions  

---

## 🤝 Contributing

This is a learning project. Feel free to:
- Add more complex queries
- Implement additional features (payments, reviews)
- Add indexes for performance
- Create views for common queries

---

## 📄 Files Included

- `README.md` - This documentation file
- `queries.sql` - Complete SQL script with all queries and solutions

---

## 👤 Author

**Murad Ahmed**  
Database Learning Project

---

## 📖 Additional Resources

- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [SQL JOIN Explained](https://www.postgresql.org/docs/current/tutorial-join.html)
- [PostgreSQL ENUM Types](https://www.postgresql.org/docs/current/datatype-enum.html)

---

**Happy Learning! 🎓**