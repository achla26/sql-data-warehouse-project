-- Bronze layer data load
-- PATHS MUST BE /data/... NOT C:\... cuase be have mount folder in docker

TRUNCATE TABLE bronze.crm_cust_info;

COPY bronze.crm_cust_info
FROM '/data/datasets/source_crm/cust_info.csv'
WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );

TRUNCATE TABLE bronze.crm_prd_info;

COPY bronze.crm_prd_info
FROM '/data/datasets/source_crm/prd_info.csv'
WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );

TRUNCATE TABLE bronze.crm_sales_details;

COPY bronze.crm_sales_details
FROM '/data/datasets/source_crm/sales_details.csv'
WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );

TRUNCATE TABLE bronze.erp_cust_az12;

COPY bronze.erp_cust_az12
FROM '/data/datasets/source_erp/cust_az12.csv'
WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );

TRUNCATE TABLE bronze.erp_loc_a101;

COPY bronze.erp_loc_a101
FROM '/data/datasets/source_erp/loc_a101.csv'
WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );

TRUNCATE TABLE bronze.erp_px_cat_g1v2;

COPY bronze.erp_px_cat_g1v2
FROM '/data/datasets/source_erp/px_cat_g1v2.csv'
WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );
-- \copy bronze.crm_cust_info FROM 'C:\Users\gurpreet95486\Desktop\data-analytics\sql-data-warehouse-project\datasets\source_crm\cust_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',');

-- COPY bronze.crm_cust_info FROM '/data/datasets/source_crm/cust_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',');

-- cat C:/Users/gurpreet95486/Desktop/data-analytics/sql-data-warehouse-project/datasets/source_crm/cust_info.csv | docker exec -i my-postgres psql -U postgres -d datawarehouse -c "\copy bronze.crm_cust_info FROM STDIN WITH (FORMAT csv, HEADER true, DELIMITER ',');"