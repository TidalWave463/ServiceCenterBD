BEGIN;

WITH new_order AS (
    INSERT INTO Orders (customer_id, device_id, empolyee_id, status_id, order_date, order_done_date)
    VALUES (1, 1, 2, 1, NOW(), NULL)
    RETURNING id
)
INSERT INTO Order_services (order_id, service_id, quantity, price_at_order)
SELECT id, 1, 1, (SELECT price FROM Service WHERE id = 1) FROM new_order
UNION ALL
SELECT id, 4, 1, (SELECT price FROM Service WHERE id = 4) FROM new_order;

COMMIT;
BEGIN;

UPDATE Orders
SET status_id = 4,
    order_done_date = NOW()
WHERE id = (SELECT MAX(id) FROM Orders);

COMMIT;
BEGIN;

DELETE FROM Order_services
WHERE order_id = (SELECT MAX(id) FROM Orders);

DELETE FROM Orders
WHERE id = (SELECT MAX(id) FROM Orders);

COMMIT;
BEGIN;


UPDATE Service SET price = price * 1.5;

SELECT id, name, price FROM Service LIMIT 3;

ROLLBACK;

SELECT id, name, price FROM Service LIMIT 3;