
-- ------ QUERY 1 ------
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

-- ------- QUERY 2 -------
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

-- ------- QUERY 3 -------
SELECT
  *
FROM
  vehicles
WHERE
  type = 'car';

-- ------- QUERY 4 -------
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