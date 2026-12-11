CREATE INDEX IF NOT EXISTS idx_orders_status_order_date 
ON Orders (status_id, order_date);

CREATE INDEX IF NOT EXISTS idx_orders_customer_id 
ON Orders (customer_id);

CREATE INDEX IF NOT EXISTS idx_order_services_order_id 
ON Order_services (order_id);

ANALYZE Orders;
ANALYZE Order_services;
