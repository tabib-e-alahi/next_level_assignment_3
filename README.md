# Vehicle Rental System

It is a simple RDBMS project for a vehicle rental system. It demonstrates core SQL concepts using three tables: `Users`, `Vehicles`, and `Bookings`, along with common query patterns (INNER JOIN, NOT EXISTS, GROUP BY, HAVING, WHERE).


## Database Tables Overview

### 1) Users
Stores system users (Admins and Customers).

**Key attributes:**
- `email` must be unique
- user `role` must be either `Admin` or `Customer`

**Other attributes:**
- `name` : name of users 
- `password`
- `phone` : user phone numbers


### 2) Vehicles
Stores vehicles informations.

**Key attributes:**
- `type` : vehcile **`(types must be between 'car', 'bike' and 'truck')`**
- `registration_number` : vehicle registration number **`(must be unique)`**
- `status` shows the availability state of a vehicle **`(available/rented/maintenance)`**

**Other attributes:**
- `name` : name of vehicles
- `model` : model of vehicles

### 3) Bookings
Stores booking informations.

**Key attributes:**
- `user_id` : Foreign key(FK) refer to Users **[Links to `Users` via `user_id`]**
- `vehicle_id` : Foreign key(FK) refer to Vehicles **[Links to `Vehicles` via `vehicle_id`]**
- `start_date`: stores rent starting date
- `end_date` : stores rend end date 
- `status` : stores booking  status (`pending`, `confirmed`, `completed`, `cancelled`)
- `total_cost` : stores total booking cost


## Query Solution Explanations

### Query 1: JOIN
> In the first query challenge I was asked to join (INNER JOIN) three tables such as `bookings`, `users`, and `vehicles` to show all booking details and the customer and vehicle names. 
>> For combining I have used INNER JOIN method, because the `customer name` is in `users` table and `vehicle name` is in `vehicles` table, So I need to joion them with condition b.user_id = u.user_id and b.vehicle_id = v.vehicle_id
```sql
        -- QUERY 1
        SELECT
            b.booking_id,
            u.name AS customer_name,
            v.name AS vehicle_name,
            b.start_date,
            b.end_date,
            b.status,
            b.total_cost
        FROM
            bookings AS b
        INNER JOIN vehicles AS v ON b.vehicle_id = v.vehicle_id
        INNER JOIN users AS u ON b.user_id = u.user_id; 
```
#### **Output:** 
| booking_id | customer_name | vehicle_name | start_date | end_date   | status    | total_cost |
| ---------- | ------------- | ------------ | ---------- | ---------- | --------- | ---------- |
| 1          | Rahim Ahmed   | Honda Civic  | 2023-10-01 | 2023-10-05 | completed | 240.00     |
| 2          | Rahim Ahmed   | Honda Civic  | 2023-11-01 | 2023-11-03 | completed | 120.00     |
| 3          | Nusrat Jahan  | Honda Civic  | 2023-12-01 | 2023-12-02 | confirmed | 60.00      |
| 4          | Rahim Ahmed   | Toyota Axio  | 2023-12-10 | 2023-12-12 | pending   | 100.00     |


### Query 2 (NOT EXISTS)
> In this query task, I need to find all the vehciles data that are never been booked using NOT EXISTS. `NOT EXISTS` returns `true` if it did not find any row in the bookings table whith vehicle_id.
```sql
        -- QUERY 2
        SELECT
        *
        FROM
            vehicles AS v
        WHERE
        NOT EXISTS (
            SELECT
            *
            FROM
            bookings AS b
            WHERE
            b.vehicle_id = v.vehicle_id
        );
```
#### **Output:**
| vehicle_id | name              | type  | model | registration_number | rental_price | status      |
| ---------- | ----------------- | ----- | ----- | ------------------- | ------------ | ----------- |
| 10         | Noah Hybrid       | truck | 2021  | DHAKA-PA-101112     | 6800.00      | available   |
| 5          | Mitsubishi Pajero | bike  | 2016  | DHAKA-BA-556677     | 6500.00      | available   |
| 8          | Toyota Corolla    | car   | 2021  | DHAKA-MA-889900     | 4800.00      | available   |
| 4          | Nissan X-Trail    | bike  | 2020  | DHAKA-TA-445566     | 7000.00      | maintenance |
| 3          | Toyota Hiace      | truck | 2017  | DHAKA-KHA-334455    | 6000.00      | available   |
| 7          | Hyundai H1        | truck | 2019  | DHAKA-NA-778899     | 6200.00      | available   |

### Query 3 (SELECT, WHERE)
> In this taks, I have retrieved all the vehciles data which are 'car' type. Thats means I have retrieved all the cars data. Here `SELECT` for data retrive and `WHERE` for the the type condition.
```sql
        -- QUERY 3
        SELECT
        *
        FROM
        vehicles
        WHERE
        type = 'car';
```
#### **Output:**
| vehicle_id | name           | type | model | registration_number | rental_price | status    |
| ---------- | -------------- | ---- | ----- | ------------------- | ------------ | --------- |
| 1          | Toyota Axio    | car  | 2018  | DHAKA-GA-112233     | 3500.00      | available |
| 2          | Honda Civic    | car  | 2019  | DHAKA-CHA-223344    | 5000.00      | rented    |
| 8          | Toyota Corolla | car  | 2021  | DHAKA-MA-889900     | 4800.00      | available |

### Query 4 (GROUP BY + HAVING + COUNT)
> Int his task, I displayed each vehicle total number of bookings which total number of bookings are greater than 2. here `GROUP BY` for group each vehicle, then `COUNT` for counting total number of bookings and `HAVING` for filtering count number > 2.
```sql
        -- QUERY 4
        SELECT
            v.name AS vehicle_name,
            COUNT(b.vehicle_id) AS total_bookings
        FROM
            vehicles AS v
        INNER JOIN bookings AS b ON v.vehicle_id = b.vehicle_id
        GROUP BY
            v.vehicle_id
        HAVING
            COUNT(b.vehicle_id) > 2;
```
#### **Output:**
| vehicle_name | total_bookings |
| ------------ | -------------- |
| Honda Civic  | 3              |


