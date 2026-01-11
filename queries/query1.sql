SELECT
  b.booking_id,
  u.name AS customer_name,
  v.name AS vehicle_name,
  b.start_date,
  b.end_date,
  b.status
FROM
  users u
  INNER JOIN bookings b ON u.user_id = b.user_id
  INNER JOIN vehicles v ON b.vehicle_id = v.vehicle_id