
CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number INT NOT NULL,
    email TEXT NOT NULL
);


CREATE TABLE Employees (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number VARCHAR(11) NOT NULL,
    email TEXT,
    join_date TIMESTAMP NOT NULL
);


CREATE TABLE Status (
    id SERIAL PRIMARY KEY,
    status VARCHAR(20) NOT NULL
);


CREATE TABLE Service (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    price INT NOT NULL
);


CREATE TABLE Devices (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES Customer(id),
    model TEXT  NOT NULL,
    serial_number VARCHAR(30) NOT NULL,
    brand TEXT NOT NULL
);


CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES Customer(id),
    device_id INT NOT NULL REFERENCES Devices(id),
    empolyee_id INT NOT NULL REFERENCES Employees(id),
    status_id INT NOT NULL REFERENCES Status(id),
    order_date TIMESTAMP NOT NULL,
    order_done_date TIMESTAMP NOT NULL
);


CREATE TABLE Order_services (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES Orders(id),
    service_id INT NOT NULL REFERENCES Service(id),
    quantity INT NOT NULL DEFAULT 1,
    price_at_order INT NOT NULL
);
