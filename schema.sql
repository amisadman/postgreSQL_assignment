CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  name varchar(100) NOT NULL,
  email varchar(100) UNIQUE NOT NULL,
  password varchar(255) NOT NULL,
  phone varchar(20),
  role varchar(20) CHECK (role IN ('Admin', 'Customer')) DEFAULT 'Customer'
);


CREATE TABLE vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  name varchar(100) NOT NULL,
  type varchar(20) CHECK (type IN ('car', 'bike', 'truck')) NOT NULL,
  model varchar(50),
  registration_number varchar(20) UNIQUE NOT NULL,
  rental_price decimal(10, 2) NOT NULL,
  status varchar(20) CHECK (status IN ('available', 'rented', 'maintenance')) DEFAULT 'available'
);


CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id integer NOT NULL REFERENCES users (user_id) ON DELETE CASCADE,
  vehicle_id integer NOT NULL REFERENCES vehicles (vehicle_id) ON DELETE CASCADE,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  status varchar(20) CHECK (
    status IN ('pending', 'confirmed', 'completed', 'cancelled')
  ) DEFAULT 'pending',
  total_cost decimal(10, 2) NOT NULL
);


INSERT INTO
  users (name, email, password, phone, role)
VALUES
  (
    'Alice',
    'alice@example.com',
    'password123',
    '1234567890',
    'Customer'
  ),
  (
    'Bob',
    'bob@example.com',
    'password456',
    '0987654321',
    'Admin'
  ),
  (
    'Charlie',
    'charlie@example.com',
    'password789',
    '1122334455',
    'Customer'
  );


INSERT INTO
  vehicles (
    name,
    type,
    model,
    registration_number,
    rental_price,
    status
  )
VALUES
  (
    'Toyota Corolla',
    'car',
    '2022',
    'ABC-123',
    50.00,
    'available'
  ),
  (
    'Honda Civic',
    'car',
    '2021',
    'DEF-456',
    60.00,
    'rented'
  ),
  (
    'Yamaha R15',
    'bike',
    '2023',
    'GHI-789',
    30.00,
    'available'
  ),
  (
    'Ford F-150',
    'truck',
    '2020',
    'JKL-012',
    100.00,
    'maintenance'
  );


INSERT INTO
  bookings (
    user_id,
    vehicle_id,
    start_date,
    end_date,
    status,
    total_cost
  )
VALUES
  (
    1,
    2,
    '2023-10-01',
    '2023-10-05',
    'completed',
    240.00
  ),
  (
    1,
    2,
    '2023-11-01',
    '2023-11-03',
    'completed',
    120.00
  ),
  (
    3,
    2,
    '2023-12-01',
    '2023-12-02',
    'confirmed',
    60.00
  ),
  (
    1,
    1,
    '2023-12-10',
    '2023-12-12',
    'pending',
    100.00
  );