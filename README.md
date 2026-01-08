# Vehicle Rental System (SQL)

A simple relational database project for a vehicle rental system.  
It demonstrates core SQL concepts using three tables: `users`, `vehicles`, and `bookings`, along with common query patterns (JOIN, EXISTS, GROUP BY/HAVING, etc.).

---

## Database Schema Overview

### 1) users
Stores system users (Admins and Customers).

**Key rules**
- `email` must be unique
- `role` must be either `Admin` or `Customer`

---

### 2) vehicles
Stores vehicles available for rent.

**Key rules**
- `registration_number` must be unique
- `status` indicates availability state

---

### 3) bookings
Stores booking transactions.

**Key rules**
- Links to `users` via `user_id`
- Links to `vehicles` via `vehicle_id`
- Stores rental period (`start_date` → `end_date`)
- Stores booking lifecycle status (`pending`, `confirmed`, `completed`, `cancelled`)
- Stores total booking cost

---

## Files Included

### `queries.sql`
Contains:
- Table creation SQL (optional if already created elsewhere)
- Sample insert data (optional)
- Required queries with correct solutions:
  - Query 1: INNER JOIN (booking + customer + vehicle)
  - Query 2: NOT EXISTS (vehicles never booked)
  - Query 4: GROUP BY + HAVING + COUNT (vehicles with more than 2 bookings)

---

## How to Run (PostgreSQL)

1. Create the tables (if not already created).
2. Insert sample data.
3. Run the queries from `queries.sql` using any PostgreSQL client (psql, pgAdmin, DBeaver, etc.).

---

## Query Explanations (Concept Summary)

### Query 1 (INNER JOIN)
Combines rows across `bookings`, `users`, and `vehicles` to show booking details plus the customer and vehicle names.

### Query 2 (NOT EXISTS)
Returns vehicles that do not have any matching row in `bookings`.

### Query 4 (GROUP BY + HAVING + COUNT)
Groups bookings by vehicle and filters to only vehicles having more than 2 bookings.

---

## Notes
- Password values in sample data are placeholders. In real systems, store hashed passwords (e.g., bcrypt/argon2).
- This project focuses on SQL learning objectives and relational integrity.
