CREATE TYPE user_role AS ENUM ('ADMIN', 'DRIVER', 'CUSTOMER');
CREATE TYPE ride_status AS ENUM ('CREATED','ASSIGNED','ARRIVED','STARTED','COMPLETED','CANCELLED');
CREATE TYPE payment_type AS ENUM ('CASH','ONLINE');

CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(20),
  role user_role NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE drivers (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT UNIQUE REFERENCES users(id),
  approved BOOLEAN DEFAULT FALSE,
  online BOOLEAN DEFAULT FALSE,
  commission_rate NUMERIC(5,2) DEFAULT 20.00
);

CREATE TABLE vehicles (
  id BIGSERIAL PRIMARY KEY,
  driver_id BIGINT REFERENCES drivers(id),
  plate_number VARCHAR(32) UNIQUE,
  make VARCHAR(64),
  model VARCHAR(64),
  color VARCHAR(64)
);

CREATE TABLE driver_documents (
  id BIGSERIAL PRIMARY KEY,
  driver_id BIGINT REFERENCES drivers(id),
  doc_type VARCHAR(64),
  doc_url TEXT,
  verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE rides (
  id BIGSERIAL PRIMARY KEY,
  customer_id BIGINT REFERENCES users(id),
  driver_id BIGINT REFERENCES users(id),
  pickup_lat NUMERIC(10,7),
  pickup_lng NUMERIC(10,7),
  dropoff_lat NUMERIC(10,7),
  dropoff_lng NUMERIC(10,7),
  fare NUMERIC(10,2),
  commission NUMERIC(10,2),
  status ride_status NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE ride_locations (
  id BIGSERIAL PRIMARY KEY,
  ride_id BIGINT REFERENCES rides(id),
  lat NUMERIC(10,7),
  lng NUMERIC(10,7),
  captured_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE payments (
  id BIGSERIAL PRIMARY KEY,
  ride_id BIGINT REFERENCES rides(id),
  method payment_type,
  amount NUMERIC(10,2),
  provider_ref VARCHAR(128),
  paid BOOLEAN DEFAULT FALSE
);

CREATE TABLE ratings (
  id BIGSERIAL PRIMARY KEY,
  ride_id BIGINT UNIQUE REFERENCES rides(id),
  customer_id BIGINT REFERENCES users(id),
  driver_id BIGINT REFERENCES users(id),
  score INT CHECK (score BETWEEN 1 AND 5),
  review TEXT
);

CREATE TABLE pricing_rules (
  id BIGSERIAL PRIMARY KEY,
  city VARCHAR(64),
  base_fare NUMERIC(10,2),
  per_km NUMERIC(10,2),
  surge_multiplier NUMERIC(5,2)
);

CREATE TABLE admin_users (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT UNIQUE REFERENCES users(id)
);

CREATE INDEX idx_rides_customer ON rides(customer_id);
CREATE INDEX idx_rides_driver ON rides(driver_id);
CREATE INDEX idx_rides_status ON rides(status);
CREATE INDEX idx_driver_documents_driver ON driver_documents(driver_id);

INSERT INTO users (email,password,role) VALUES ('admin@rideshare.com', '$2a$10$f4TzV9NG9tuAqU1dM4Vixu8vOq3VKrj4oRX5S6nG7vI1L5A3vgq72', 'ADMIN');
INSERT INTO admin_users (user_id) SELECT id FROM users WHERE email='admin@rideshare.com';
