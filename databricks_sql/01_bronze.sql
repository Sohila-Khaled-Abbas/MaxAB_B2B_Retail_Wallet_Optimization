-- 1. Retailers Bronze
CREATE TABLE IF NOT EXISTS raw_bronze.retailers (
    RETAILER_ID STRING,
    DEVICE_TYPE STRING,
    _source_file STRING,
    _ingest_timestamp TIMESTAMP
) TBLPROPERTIES (
    'delta.appendOnly' = 'true',
    'delta.autoOptimize.optimizeWrite' = 'true'
);

-- 2. Cash_ins Bronze
CREATE TABLE IF NOT EXISTS raw_bronze.cash_ins (
    CI_DATE STRING,
    CASH_IN_ID STRING,
    RETAILER_ID STRING,
    PAYMENT_METHOD STRING,
    FINAL_AMOUNT STRING,
    _source_file STRING,
    _ingest_timestamp TIMESTAMP
) TBLPROPERTIES (
    'delta.appendOnly' = 'true',
    'delta.autoOptimize.optimizeWrite' = 'true'
);

-- 3. Collection Orders Bronze
CREATE TABLE IF NOT EXISTS raw_bronze.collection_orders_logs (
    COLLECTION_DATE STRING,
    ACTION_TIMESTAMP STRING,
    COLLECTION_ORDER_ID STRING,
    ACTION STRING,
    ZONE STRING,
    AGENT_ID STRING,
    _source_file STRING,
    _ingest_timestamp TIMESTAMP
) TBLPROPERTIES (
    'delta.appendOnly' = 'true',
    'delta.autoOptimize.optimizeWrite' = 'true'
);

-- Execute for each table
COPY INTO raw_bronze.retailers
FROM '/Volumes/portfolio_maxab/raw_bronze/source_files/Retailers.csv'
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false')
COPY_OPTIONS ('mergeSchema' = 'true')
SELECT 
    RETAILER_ID, 
    DEVICE_TYPE,
    _metadata.file_name AS _source_file,
    current_timestamp() AS _ingest_timestamp
FROM '/Volumes/portfolio_maxab/raw_bronze/source_files/Retailers.csv';

-- Repeat the COPY INTO logic for raw_bronze.cash_ins and raw_bronze.collection_orders_logs`

-- 2. Cash_ins Bronze
COPY INTO raw_bronze.cash_ins
FROM '/Volumes/portfolio_maxab/raw_bronze/source_files/Cash_ins.csv'
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false')
COPY_OPTIONS ('mergeSchema' = 'true')
SELECT 
    CI_DATE, 
    CASH_IN_ID, 
    RETAILER_ID, 
    PAYMENT_METHOD, 
    FINAL_AMOUNT,
    _metadata.file_name AS _source_file,
    current_timestamp() AS _ingest_timestamp
FROM '/Volumes/portfolio_maxab/raw_bronze/source_files/Cash_ins.csv';

-- 3. Collection Orders Bronze
COPY INTO raw_bronze.collection_orders_logs
FROM '/Volumes/portfolio_maxab/raw_bronze/source_files/Collection_orders.csv'
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'false')
COPY_OPTIONS ('mergeSchema' = 'true')
SELECT 
    COLLECTION_DATE, 
    ACTION_TIMESTAMP, 
    COLLECTION_ORDER_ID, 
    ACTION, 
    ZONE, 
    AGENT_ID,
    _metadata.file_name AS _source_file,
    current_timestamp() AS _ingest_timestamp
FROM '/Volumes/portfolio_maxab/raw_bronze/source_files/Collection_orders.csv';
