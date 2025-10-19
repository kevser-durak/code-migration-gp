CREATE OR REPLACE TABLE `orders.customers` AS
SELECT
    CAST(id AS INT64) AS `id`,
    CAST(first_name AS STRING) AS `first_name`,
    CAST(last_name AS STRING) AS `last_name`,
    CAST(email AS STRING) AS `email`,
    CAST(phone AS STRING) AS `phone`,
    CAST(address AS STRING) AS `address`,
    CAST(city AS STRING) AS `city`,
    CAST(country AS STRING) AS `country`,
    CAST(postal_code AS STRING) AS `postal_code`,
    CAST(is_active AS BOOL) AS `is_active`,
    CAST(created_at AS TIMESTAMP) AS `created_at`,
    CAST(updated_at AS TIMESTAMP) AS `updated_at`
FROM
(
    SELECT 1 AS id, 'John' AS first_name, 'Doe' AS last_name, 'john.doe@email.com' AS email, '+61-412-345-678' AS phone, '123 Main Street' AS address, 'Melbourne' AS city, 'Australia' AS country, '3000' AS postal_code, TRUE AS is_active, '2025-09-01 08:00:00+10' AS created_at, '2025-09-01 08:00:00+10' AS updated_at UNION ALL
    SELECT 2, 'Jane', 'Smith', 'jane.smith@email.com', '+61-423-456-789', '456 Collins Street', 'Sydney', 'Australia', '2000', TRUE, '2025-09-02 09:15:00+10', '2025-09-02 09:15:00+10' UNION ALL
    SELECT 3, 'Michael', 'Johnson', 'm.johnson@email.com', '+61-434-567-890', '789 Queen Street', 'Brisbane', 'Australia', '4000', TRUE, '2025-09-03 10:30:00+10', '2025-09-03 10:30:00+10' UNION ALL
    SELECT 4, 'Emily', 'Brown', 'emily.b@email.com', '+61-445-678-901', '321 George Street', 'Perth', 'Australia', '6000', TRUE, '2025-09-04 11:45:00+10', '2025-09-04 11:45:00+10' UNION ALL
    SELECT 5, 'David', 'Wilson', 'd.wilson@email.com', '+61-456-789-012', '654 King Street', 'Adelaide', 'Australia', '5000', FALSE, '2025-09-05 13:00:00+10', '2025-09-20 14:30:00+10'
)
ORDER BY `id`;

CREATE OR REPLACE TABLE `orders.orders` AS
SELECT
    CAST(id AS INT64) AS `id`,
    CAST(customer_id AS INT64) AS `customer_id`,
    CAST(order_date AS TIMESTAMP) AS `order_date`,
    CAST(status AS STRING) AS `status`,
    CAST(total_amount AS NUMERIC) AS `total_amount`,
    CAST(shipping_address AS STRING) AS `shipping_address`,
    CAST(payment_method AS STRING) AS `payment_method`,
    CAST(notes AS STRING) AS `notes`,
    CAST(created_at AS TIMESTAMP) AS `created_at`
FROM
(
    SELECT 1 AS id, 1 AS customer_id, '2025-09-10 10:00:00+10' AS order_date, 'completed' AS status, 2629.49 AS total_amount, '123 Main Street, Melbourne, VIC 3000' AS shipping_address, 'credit_card' AS payment_method, 'Please leave at front door' AS notes, '2025-09-10 10:00:00+10' AS created_at UNION ALL
    SELECT 2, 1, '2025-09-15 14:30:00+10', 'completed', 215.00, '123 Main Street, Melbourne, VIC 3000', 'paypal', NULL, '2025-09-15 14:30:00+10' UNION ALL
    SELECT 3, 2, '2025-09-12 09:20:00+10', 'shipped', 1028.50, '456 Collins Street, Sydney, NSW 2000', 'credit_card', NULL, '2025-09-12 09:20:00+10' UNION ALL
    SELECT 4, 3, '2025-09-18 16:45:00+10', 'processing', 899.00, '789 Queen Street, Brisbane, QLD 4000', 'bank_transfer', 'Gift wrap requested', '2025-09-18 16:45:00+10' UNION ALL
    SELECT 5, 4, '2025-09-20 11:00:00+10', 'pending', 2499.99, '321 George Street, Perth, WA 6000', 'credit_card', NULL, '2025-09-20 11:00:00+10' UNION ALL
    SELECT 6, 2, '2025-09-22 13:15:00+10', 'cancelled', 129.50, '456 Collins Street, Sydney, NSW 2000', 'paypal', 'Customer requested cancellation', '2025-09-22 13:15:00+10'
)
ORDER BY `id`;

CREATE OR REPLACE TABLE `orders.order_items` AS
SELECT
    CAST(id AS INT64) AS `id`,
    CAST(order_id AS INT64) AS `order_id`,
    CAST(product_id AS INT64) AS `product_id`,
    CAST(quantity AS INT64) AS `quantity`,
    CAST(unit_price AS NUMERIC) AS `unit_price`,
    CAST(discount_percent AS NUMERIC) AS `discount_percent`,
    CAST(subtotal AS NUMERIC) AS `subtotal`,
    CAST(created_at AS TIMESTAMP) AS `created_at`
FROM
(
    SELECT 1 AS id, 1 AS order_id, 1 AS product_id, 1 AS quantity, 2499.99 AS unit_price, 0.00 AS discount_percent, 2499.99 AS subtotal, '2025-09-10 10:00:00+10' AS created_at UNION ALL
    SELECT 2, 1, 2, 1, 129.50, 0.00, 129.50, '2025-09-10 10:00:00+10' UNION ALL
    SELECT 3, 2, 3, 1, 215.00, 0.00, 215.00, '2025-09-15 14:30:00+10' UNION ALL
    SELECT 4, 3, 4, 1, 899.00, 0.00, 899.00, '2025-09-12 09:20:00+10' UNION ALL
    SELECT 5, 3, 2, 1, 129.50, 0.00, 129.50, '2025-09-12 09:20:00+10' UNION ALL
    SELECT 6, 4, 4, 1, 899.00, 0.00, 899.00, '2025-09-18 16:45:00+10' UNION ALL
    SELECT 7, 5, 1, 1, 2499.99, 0.00, 2499.99, '2025-09-20 11:00:00+10' UNION ALL
    SELECT 8, 6, 2, 1, 129.50, 0.00, 129.50, '2025-09-22 13:15:00+10'
)
ORDER BY `id`;