CREATE SCHEMA service_center;
    
CREATE TABLE service_center.Customer (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number VARCHAR(11) NOT NULL UNIQUE, 
    email TEXT NOT NULL UNIQUE
);


CREATE TABLE service_center.Employees (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number VARCHAR(11) NOT NULL UNIQUE,
    email TEXT UNIQUE,
    join_date TIMESTAMP NOT NULL
);


CREATE TABLE service_center.Status (
    id SERIAL PRIMARY KEY,
    status VARCHAR(20) NOT NULL
);


CREATE TABLE service_center.Service (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    price INT NOT NULL
);


CREATE TABLE service_center.Devices (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES service_center.Customer(id),
    model TEXT  NOT NULL,
    serial_number VARCHAR(30) NOT NULL UNIQUE,
    brand TEXT NOT NULL
);


CREATE TABLE service_center.Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES service_center.Customer(id),
    device_id INT NOT NULL REFERENCES service_center.Devices(id),
    employee_id INT NOT NULL REFERENCES service_center.Employees(id),
    status_id INT NOT NULL REFERENCES service_center.Status(id),
    order_date TIMESTAMP NOT NULL,
    order_done_date TIMESTAMP
);


CREATE TABLE service_center.Order_services (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES service_center.Orders(id),
    service_id INT NOT NULL REFERENCES service_center.Service(id),
    quantity INT NOT NULL DEFAULT 1,
    price_at_order INT NOT NULL
);
