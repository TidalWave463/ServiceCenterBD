WITH bounds AS (
    SELECT 
        (SELECT min(id) FROM Devices) AS min_dev,
        (SELECT max(id) FROM Devices) AS max_dev,
        (SELECT min(id) FROM Employees) AS min_emp,
        (SELECT max(id) FROM Employees) AS max_emp,
        (SELECT min(id) FROM Status) AS min_st,
        (SELECT max(id) FROM Status) AS max_st
),
raw_orders AS (
    SELECT 
        floor(random() * (b.max_dev - b.min_dev + 1) + b.min_dev)::int AS dev_id,
        floor(random() * (b.max_emp - b.min_emp + 1) + b.min_emp)::int AS emp_id,
        floor(random() * (b.max_st - b.min_st + 1) + b.min_st)::int AS st_id,
        TIMESTAMP '2025-01-01 00:00:00' + (random() * interval '700 days') AS o_date
    FROM generate_series(1, 12000) AS g
    CROSS JOIN bounds b
),
inserted_orders AS (
    INSERT INTO Orders (customer_id, device_id, empolyee_id, status_id, order_date, order_done_date)
    SELECT 
        d.customer_id, -- берем реального владельца устройства для целостности логики
        ro.dev_id,
        ro.emp_id,
        ro.st_id,
        ro.o_date,
        CASE 
            WHEN random() < 0.75 THEN ro.o_date + (random() * interval '14 days')
            ELSE NULL -- 25% заказов еще не закрыты
        END
    FROM raw_orders ro
    JOIN Devices d ON d.id = ro.dev_id
    RETURNING id
)
INSERT INTO Order_services (order_id, service_id, quantity, price_at_order)
SELECT 
    io.id,
    s.id,
    floor(random() * 2 + 1)::int,
    s.price
FROM inserted_orders io
CROSS JOIN LATERAL (
    SELECT id, price 
    FROM Service 
    ORDER BY random() 
    LIMIT floor(random() * 3 + 1)::int
) s;

COMMIT;
ANALYZE Customer;
ANALYZE Employees;
ANALYZE Status;
ANALYZE Service;
ANALYZE Devices;
ANALYZE Orders;
ANALYZE Order_services;
