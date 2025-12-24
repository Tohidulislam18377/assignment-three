-- create database

CREATE DATABASE assignment_users;

-- User table

CREATE TABLE Users(
  user_id serial primary key,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NUll,
  password text NOT NULL,
  phone VARCHAR(20) NOT NULL,
  role VARCHAR(50) NOT NULL CHECK (role IN ('Admin', 'Customer'))
);

  -- vehicles table
  
CREATE TABLE Vehicles (
  vehicle_id serial primary key,
  name VARCHAR(120) NOT NULL,
  type VARCHAR(50) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
  model VARCHAR(40) NOT NULL,
  registration_number VARCHAR(50) UNIQUE NOT NULL,
  rental_price INT,
  status VARCHAR(50) NOT NULL CHECK (status IN ('available', 'rented', 'maintenance'))
);

-- Bookings table

CREATE TABLE Bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES Users(user_id),
  vehicle_id INT REFERENCES Vehicles(vehicle_id),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  status VARCHAR(80) NOT NULL CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled')),
  total_cost INT NOT NULL
);


SELECT * FROM 
CREATE OR REPLACE FUNCTION calculate_total_cost()
RETURNS TRIGGER AS $$
BEGIN
  NEW.total_cost := (NEW.end_date - NEW.start_date + 1) 
                    * (SELECT rental_price FROM Vehicles WHERE vehicle_id = NEW.vehicle_id);
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_calculate_total_cost
BEFORE INSERT OR UPDATE ON Bookings
FOR EACH ROW
EXECUTE FUNCTION calculate_total_cost();
  
-- Query 1: JOIN
SELECT 
    b.booking_id,
    u.name AS customer_name,
    v.name AS vehicle_name,
    b.start_date,
    b.end_date,
    b.status
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id;

-- Query 2: EXISTS

SELECT v.vehicle_id,
       v.name AS vehicle_name,
       v.type,
       v.model,
       v.registration_number,
       v.rental_price,
       v.status
FROM Vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings b
    WHERE b.vehicle_id = v.vehicle_id
);


-- Query 3: WHERE

SELECT 
    vehicle_id,
    name AS vehicle_name,
    type,
    model,
    registration_number,
    rental_price,
    status
FROM Vehicles
WHERE type = 'car'
  AND status = 'available';

-- Query 4: GROUP BY and HAVING

SELECT 
    v.vehicle_id,
    v.name AS vehicle_name,
    COUNT(b.booking_id) AS total_bookings
FROM Vehicles v
INNER JOIN Bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY v.vehicle_id, v.name
HAVING COUNT(b.booking_id) > 2;




