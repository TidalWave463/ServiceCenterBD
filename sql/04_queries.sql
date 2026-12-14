SELECT o.id AS order_id,
       o.customer_id,
       o.device_id,
       o.empolyee_id,
       o.status_id,
       o.order_date
FROM Orders o
WHERE o.order_done_date IS NULL
  AND o.order_date BETWEEN '2025-06-01 00:00:00' AND '2025-06-30 23:59:59'
ORDER BY o.order_date ASC;


SELECT c.id AS customer_id,
       c.name AS customer_name,
       c.phone_number,
       d.id AS device_id,
       d.brand,
       d.model,
       d.serial_number
FROM Customer c
LEFT JOIN Devices d ON c.id = d.customer_id
WHERE c.name ILIKE '%pro%'
   OR d.model ILIKE '%pro%'
   OR d.brand ILIKE '%pro%';


SELECT o.id AS order_id,
       o.order_date,
       o.order_done_date,
       s.status,
       c.name AS customer_name,
       c.phone_number AS customer_phone,
       d.brand || ' ' || d.model AS device_name,
       d.serial_number,
       e.name AS employee_name
FROM Orders o
JOIN Customer c ON o.customer_id = c.id
JOIN Devices d ON o.device_id = d.id
JOIN Employees e ON o.empolyee_id = e.id
JOIN Status s ON o.status_id = s.id
ORDER BY o.id;


SELECT c.id AS customer_id,
       c.name AS customer_name,
       c.email,
       COUNT(o.id) AS orders_count
FROM Customer c
LEFT JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name, c.email
ORDER BY orders_count DESC, c.name;


SELECT o.id AS order_id,
       o.order_date,
       COALESCE(SUM(os.quantity * os.price_at_order), 0) AS total_cost
FROM Orders o
LEFT JOIN Order_services os ON o.id = os.order_id
GROUP BY o.id, o.order_date
ORDER BY o.id;


SELECT e.id AS employee_id,
       e.name AS employee_name,
       COUNT(o.id) AS completed_orders_count
FROM Employees e
JOIN Orders o ON e.id = o.empolyee_id
WHERE o.status_id = 5
GROUP BY e.id, e.name
HAVING COUNT(o.id) >= 7
ORDER BY completed_orders_count DESC;


WITH OrderTotals AS (
    SELECT os.order_id,
           SUM(os.quantity * os.price_at_order) AS order_cost
    FROM Order_services os
    GROUP BY os.order_id
)
SELECT ot.order_id,
       o.order_date,
       c.name AS customer_name,
       ot.order_cost,
       ROUND((SELECT AVG(order_cost) FROM OrderTotals), 2) AS avg_order_cost
FROM OrderTotals ot
JOIN Orders o ON ot.order_id = o.id
JOIN Customer c ON o.customer_id = c.id
WHERE ot.order_cost > (SELECT AVG(order_cost) FROM OrderTotals)
ORDER BY ot.order_cost DESC;


SELECT o.id AS order_id,
       c.name AS customer_name,
       d.brand || ' ' || d.model AS device,
       s.status,
       o.order_date,
       CURRENT_TIMESTAMP - o.order_date AS overdue_duration
FROM Orders o
JOIN Customer c ON o.customer_id = c.id
JOIN Devices d ON o.device_id = d.id
JOIN Status s ON o.status_id = s.id
WHERE o.status_id <> 5
  AND o.order_done_date IS NULL
  AND o.order_date < CURRENT_TIMESTAMP - INTERVAL '5 days'
ORDER BY o.order_date ASC;


SELECT s.id AS service_id,
       s.name AS service_name,
       SUM(os.quantity) AS total_quantity,
       COUNT(os.order_id) AS orders_count
FROM Service s
JOIN Order_services os ON s.id = os.service_id
GROUP BY s.id, s.name
ORDER BY total_quantity DESC, orders_count DESC
LIMIT 5;


WITH OrderSums AS (
    SELECT order_id,
           SUM(quantity * price_at_order) AS order_sum
    FROM Order_services
    GROUP BY order_id
)
SELECT COUNT(o.id) AS total_orders,
       COUNT(o.id) FILTER (WHERE s.status = 'Новый') AS status_new,
       COUNT(o.id) FILTER (WHERE s.status = 'Диагностика') AS status_diagnostics,
       COUNT(o.id) FILTER (WHERE s.status = 'В работе') AS status_in_progress,
       COUNT(o.id) FILTER (WHERE s.status = 'Готов к выдаче') AS status_ready,
       COUNT(o.id) FILTER (WHERE s.status = 'Выдан') AS status_completed,
       COALESCE(SUM(os.order_sum) FILTER (WHERE s.status = 'Выдан'), 0) AS completed_orders_revenue
FROM Orders o
JOIN Status s ON o.status_id = s.id
LEFT JOIN OrderSums os ON o.id = os.order_id
WHERE o.order_date >= '2025-06-01 00:00:00'
  AND o.order_date < '2025-07-01 00:00:00';
