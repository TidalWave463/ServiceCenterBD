
CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name TEXT,
    phone_number INT,
    email TEXT
);


CREATE TABLE Employees (
    id SERIAL PRIMARY KEY,
    name TEXT,
    phone_number VARCHAR(11),
    email TEXT,
    join_date TIMESTAMP
);


CREATE TABLE Status (
    id SERIAL PRIMARY KEY,
    status VARCHAR(20)
);


CREATE TABLE Service (
    id SERIAL PRIMARY KEY,
    name TEXT,
    description TEXT,
    price INT
);


CREATE TABLE Devices (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customer(id),
    model TEXT,
    serial_number VARCHAR(30),
    brand TEXT
);


CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customer(id),
    device_id INT REFERENCES Devices(id),
    empolyee_id INT REFERENCES Employees(id),
    status_id INT REFERENCES Status(id),
    order_date TIMESTAMP,
    order_done_date TIMESTAMP
);


CREATE TABLE Order_services (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES Orders(id),
    service_id INT REFERENCES Service(id),
    quantity INT,
    price_at_order INT
);