SELECT
  v.name,
  count(b.booking_id) AS total_bookings
FROM
  vehicles v
  JOIN bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY
  v.name
HAVING
  count(b.booking_id) > 2;