-- Silver Transformation: Cash_ins (Parsing strings to numbers)
CREATE OR REPLACE TABLE main.maxab_silver.fact_cash_ins AS
SELECT
    CAST(CASH_IN_ID AS BIGINT) AS cash_in_id,
    CAST(RETAILER_ID AS BIGINT) AS retailer_id,
    TO_DATE(CI_DATE, 'M/d/yyyy') AS cash_in_date,
    PAYMENT_METHOD AS payment_method,
    -- Strip commas before casting
    CAST(REPLACE(FINAL_AMOUNT, ',', '') AS DECIMAL(10,2)) AS final_amount,
    _load_timestamp
FROM main.maxab_bronze.cash_ins
WHERE CASH_IN_ID IS NOT NULL;

-- Silver Transformation: Collections (Parsing bizarre date strings)
CREATE OR REPLACE TABLE main.maxab_silver.fact_collection_logs AS
SELECT
    CAST(COLLECTION_ORDER_ID AS BIGINT) AS collection_order_id,
    CAST(AGENT_ID AS BIGINT) AS agent_id,
    ZONE AS zone,
    ACTION AS action_type,
    -- Convert "January 1, 2024, 7:26 PM" to valid timestamp
    TO_TIMESTAMP(ACTION_TIMESTAMP, 'MMMM d, yyyy, h:mm a') AS action_timestamp
FROM main.maxab_bronze.collection_orders_logs;