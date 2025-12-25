SELECT
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date
FROM bronze.crm_cust_info
ORDER BY cst_id;
-- LIMIT 10;

SELECT
    prd_id,
    cat_id,
    prd_key,
    prd_nm,
    prd_cost,
    prd_line,
    prd_start_dt,
    prd_end_dt
FROM bronze.crm_prd_info
ORDER BY prd_id;

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
FROM bronze.crm_sales_details
ORDER BY sls_ord_num;
-- LIMIT 10;

SELECT cid, bdate, gen FROM bronze.erp_cust_az12 LIMIT 10;

SELECT cid, cntry FROM bronze.erp_loc_a101 LIMIT 10;

SELECT id, cat, subcat, maintenance
FROM bronze.erp_px_cat_g1v2
LIMIT 10;
