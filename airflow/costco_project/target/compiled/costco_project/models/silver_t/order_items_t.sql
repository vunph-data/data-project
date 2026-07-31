

SELECT
    *,
    current_timestamp() AS processed_at
FROM `costco`.`bronze`.`order_items`
WHERE 
    is_active = 'Y'


    AND updated_timestamp > (SELECT COALESCE(MAX(updated_timestamp), '1900-01-01') FROM `costco`.`silver_t`.`order_items_t`)
