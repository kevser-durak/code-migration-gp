CREATE OR REPLACE TABLE `orders.customers` AS
SELECT
    CAST(`id` AS INT64) AS `id`,
    CAST(`first_name` AS STRING) AS `first_name`,
    CAST(`last_name` AS STRING) AS `last_name`,
    CAST(`email` AS STRING) AS `email`,
    CAST(`phone` AS STRING) AS `phone`,
    CAST(`address` AS STRING) AS `address`,
    CAST(`city` AS STRING) AS `city`,
    CAST(`country` AS STRING) AS `country`,
    CAST(`postal_code` AS STRING) AS `postal_code`,
    CAST(`is_active` AS BOOL) AS `is_active`,
    CAST(`created_at` AS TIMESTAMP) AS `created_at`,
    CAST(`updated_at` AS TIMESTAMP) AS `updated_at`
FROM
(
    SELECT '1' AS `id`, 'John' AS `first_name`, 'Doe' AS `last_name`, 'john.doe@email.com' AS `email`, '+61-412-345-678' AS `phone`, '123 Main Street' AS `address`, 'Melbourne' AS `city`, 'Australia' AS `country`, '3000' AS `postal_code`, 't' AS `is_active`, '2025-09-01 08:00:00+10' AS `created_at`, '2025-09-01 08:00:00+10' AS `updated_at`
UNION ALL
    SELECT '2' AS `id`, 'Jane' AS `first_name`, 'Smith' AS `last_name`, 'jane.smith@email.com' AS `email`, '+61-423-456-789' AS `phone`, '456 Collins Street' AS `address`, 'Sydney' AS `city`, 'Australia' AS `country`, '2000' AS `postal_code`, 't' AS `is_active`, '2025-09-02 09:15:00+10' AS `created_at`, '2025-09-02 09:15:00+10' AS `updated_at`
UNION ALL
    SELECT '3' AS `id`, 'Michael' AS `first_name`, 'Johnson' AS `last_name`, 'm.johnson@email.com' AS `email`, '+61-434-567-890' AS `phone`, '789 Queen Street' AS `address`, 'Brisbane' AS `city`, 'Australia' AS `country`, '4000' AS `postal_code`, 't' AS `is_active`, '2025-09-03 10:30:00+10' AS `created_at`, '2025-09-03 10:30:00+10' AS `updated_at`
UNION ALL
    SELECT '4' AS `id`, 'Emily' AS `first_name`, 'Brown' AS `last_name`, 'emily.b@email.com' AS `email`, '+61-445-678-901' AS `phone`, '321 George Street' AS `address`, 'Perth' AS `city`, 'Australia' AS `country`, '6000' AS `postal_code`, 't' AS `is_active`, '2025-09-04 11:45:00+10' AS `created_at`, '2025-09-04 11:45:00+10' AS `updated_at`
UNION ALL
    SELECT '5' AS `id`, 'David' AS `first_name`, 'Wilson' AS `last_name`, 'd.wilson@email.com' AS `email`, '+61-456-789-012' AS `phone`, '654 King Street' AS `address`, 'Adelaide' AS `city`, 'Australia' AS `country`, '5000' AS `postal_code`, 'f' AS `is_active`, '2025-09-05 13:00:00+10' AS `created_at`, '2025-09-20 14:30:00+10' AS `updated_at`
)
ORDER BY `id`;

CREATE OR REPLACE TABLE `orders.orders` AS
SELECT
    CAST(`id` AS INT64) AS `id`,
    CAST(`customer_id` AS INT64) AS `customer_id`,
    CAST(`order_date` AS TIMESTAMP) AS `order_date`,
    CAST(`status` AS STRING) AS `status`,
    CAST(`total_amount` AS NUMERIC) AS `total_amount`,
    CAST(`shipping_address` AS STRING) AS `shipping_address`,
    CAST(`payment_method` AS STRING) AS `payment_method`,
    CAST(`notes` AS STRING) AS `notes`,
    CAST(`created_at` AS TIMESTAMP) AS `created_at`
FROM
(
    SELECT '1' AS `id`, '1' AS `customer_id`, '2025-09-10 10:00:00+10' AS `order_date`, 'completed' AS `status`, '2629.49' AS `total_amount`, '123 Main Street, Melbourne, VIC 3000' AS `shipping_address`, 'credit_card' AS `payment_method`, NULL AS `notes`, '2025-09-10 10:00:00+10' AS `created_at`
UNION ALL
    SELECT '2' AS `id`, '1' AS `customer_id`, '2025-09-15 14:30:00+10' AS `order_date`, 'completed' AS `status`, '215.00' AS `total_amount`, '123 Main Street, Melbourne, VIC 3000' AS `shipping_address`, 'paypal' AS `payment_method`, NULL AS `notes`, '2025-09-15 14:30:00+10' AS `created_at`
UNION ALL
    SELECT '3' AS `id`, '2' AS `customer_id`, '2025-09-12 09:20:00+10' AS `order_date`, 'shipped' AS `status`, '1028.50' AS `total_amount`, '456 Collins Street, Sydney, NSW 2000' AS `shipping_address`, 'credit_card' AS `payment_method`, NULL AS `notes`, '2025-09-12 09:20:00+10' AS `created_at`
UNION ALL
    SELECT '4' AS `id`, '3' AS `customer_id`, '2025-09-18 16:45:00+10' AS `order_date`, 'processing' AS `status`, '899.00' AS `total_amount`, '789 Queen Street, Brisbane, QLD 4000' AS `shipping_address`, 'bank_transfer' AS `payment_method`, 'Gift wrap requested' AS `notes`, '2025-09-18 16:45:00+10' AS `created_at`
UNION ALL
    SELECT '5' AS `id`, '4' AS `customer_id`, '2025-09-20 11:00:00+10' AS `order_date`, 'pending' AS `status`, '2499.99' AS `total_amount`, '321 George Street, Perth, WA 6000' AS `shipping_address`, 'credit_card' AS `payment_method`, NULL AS `notes`, '2025-09-20 11:00:00+10' AS `created_at`
UNION ALL
    SELECT '6' AS `id`, '2' AS `customer_id`, '2025-09-22 13:15:00+10' AS `order_date`, 'cancelled' AS `status`, '129.50' AS `total_amount`, '456 Collins Street, Sydney, NSW 2000' AS `shipping_address`, 'paypal' AS `payment_method`, 'Customer requested cancellation' AS `notes`, '2025-09-22 13:15:00+10' AS `created_at`
)
ORDER BY `id`;

CREATE OR REPLACE TABLE `orders.order_items` AS
SELECT
    CAST(`id` AS INT64) AS `id`,
    CAST(`order_id` AS INT64) AS `order_id`,
    CAST(`product_id` AS INT64) AS `product_id`,
    CAST(`quantity` AS INT64) AS `quantity`,
    CAST(`unit_price` AS NUMERIC) AS `unit_price`,
    CAST(`discount_percent` AS NUMERIC) AS `discount_percent`,
    CAST(`subtotal` AS NUMERIC) AS `subtotal`,
    CAST(`created_at` AS TIMESTAMP) AS `created_at`
FROM
(
    SELECT '1' AS `id`, '1' AS `order_id`, '1' AS `product_id`, '1' AS `quantity`, '2499.99' AS `unit_price`, '0.00' AS `discount_percent`, '2499.99' AS `subtotal`, '2025-09-10 10:00:00+10' AS `created_at`
UNION ALL
    SELECT '2' AS `id`, '1' AS `order_id`, '2' AS `product_id`, '1' AS `quantity`, '129.50' AS `unit_price`, '0.00' AS `discount_percent`, '129.50' AS `subtotal`, '2025-09-10 10:00:00+10' AS `created_at`
UNION ALL
    SELECT '3' AS `id`, '2' AS `order_id`, '3' AS `product_id`, '1' AS `quantity`, '215.00' AS `unit_price`, '0.00' AS `discount_percent`, '215.00' AS `subtotal`, '2025-09-15 14:30:00+10' AS `created_at`
UNION ALL
    SELECT '4' AS `id`, '3' AS `order_id`, '4' AS `product_id`, '1' AS `quantity`, '899.00' AS `unit_price`, '0.00' AS `discount_percent`, '899.00' AS `subtotal`, '2025-09-12 09:20:00+10' AS `created_at`
UNION ALL
    SELECT '5' AS `id`, '3' AS `order_id`, '2' AS `product_id`, '1' AS `quantity`, '129.50' AS `unit_price`, '0.00' AS `discount_percent`, '129.50' AS `subtotal`, '2025-09-12 09:20:00+10' AS `created_at`
UNION ALL
    SELECT '6' AS `id`, '4' AS `order_id`, '4' AS `product_id`, '1' AS `quantity`, '899.00' AS `unit_price`, '0.00' AS `discount_percent`, '899.00' AS `subtotal`, '2025-09-18 16:45:00+10' AS `created_at`
UNION ALL
    SELECT '7' AS `id`, '5' AS `order_id`, '1' AS `product_id`, '1' AS `quantity`, '2499.99' AS `unit_price`, '0.00' AS `discount_percent`, '2499.99' AS `subtotal`, '2025-09-20 11:00:00+10' AS `created_at`
UNION ALL
    SELECT '8' AS `id`, '6' AS `order_id`, '2' AS `product_id`, '1' AS `quantity`, '129.50' AS `unit_price`, '0.00' AS `discount_percent`, '129.50' AS `subtotal`, '2025-09-22 13:15:00+10' AS `created_at`
)
ORDER BY `id`