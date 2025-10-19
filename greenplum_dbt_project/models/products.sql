CREATE OR REPLACE TABLE `products.products` AS
SELECT
    CAST(`id` AS INT64) AS `id`,
    CAST(`name` AS STRING) AS `name`,
    CAST(`description` AS STRING) AS `description`,
    CAST(`price` AS NUMERIC) AS `price`,
    CAST(`sku` AS STRING) AS `sku`,
    CAST(`in_stock` AS BOOL) AS `in_stock`,
    CAST(`created_at` AS TIMESTAMP) AS `created_at`
FROM (
    SELECT '1', 'Laptop Pro X1', '15-inch powerhouse for professionals.', '2499.99', 'LPX1-2025', 't', '2025-09-15 10:00:00+10' UNION ALL
    SELECT '2', 'Wireless Mouse G5', 'Ergonomic mouse with 8 programmable buttons.', '129.50', 'WMG5-2025', 't', '2025-09-15 10:05:00+10' UNION ALL
    SELECT '3', 'Mechanical Keyboard K9', 'RGB backlit keyboard for gaming and typing.', '215.00', 'MKK9-2025', 'f', '2025-09-18 11:30:00+10' UNION ALL
    SELECT '4', '4K Ultra HD Monitor', '27-inch monitor with stunning color accuracy.', '899.00', 'M4KU-2025', 't', '2025-09-21 14:00:00+10'
) AS `t` (`id`, `name`, `description`, `price`, `sku`, `in_stock`, `created_at`)
ORDER BY `id`