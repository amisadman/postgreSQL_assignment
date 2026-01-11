--using not exists
SELECT
  *
FROM
  vehicles v
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      bookings b
    WHERE
      v.vehicle_id = b.vehicle_id
  );


--using full join
SELECT
  v.vehicle_id,
  v.name,
  v.type,
  v.model,
  v.registration_number,
  v.rental_price,
  v.status
FROM
  vehicles v
  FULL JOIN bookings b ON v.vehicle_id = b.vehicle_id
WHERE
  b.booking_id IS NULL;