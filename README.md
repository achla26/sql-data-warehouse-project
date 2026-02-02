# Data Warehouse and Analytics Project ✅

**Overview**

This repository implements a small-scale data warehouse built on PostgreSQL with a Bronze → Silver → Gold layering pattern. It contains DDL, ETL stored procedures, dataset samples, and quality checks to demonstrate data engineering best practices. The **Gold** layer provides business-ready dimensions and facts (star schema) exposed as views for analytics and reporting.

---

## 📦 Repository Structure

- `datasets/` — sample CSV source data
  - `source_crm/` (customers & sales)
  - `source_erp/` (ERP customer, location and product category)
- `scripts/`
  - `init_database.sql` — create database & schemas (`bronze`, `silver`, `gold`)
  - `basic.sql` — quick SELECT queries for validation
  - `bronze/`
    - `ddl_bronze.sql` — create raw (bronze) tables
    - `proc_load_bronze.sql` — procedure to load CSV files into bronze
  - `silver/`
    - `ddl_silver.sql` — create transformed (silver) tables
    - `proc_load_silver.sql` — procedure to populate silver from bronze
  - `gold/`
    - `ddl_gold.sql` — create transformed (gold) tables 
- `tests/`
  - `quality_checks_silver.sql` — SQL checks to validate silver layer
  - `quality_checks_gold.sql` — SQL checks to validate gold layer
- `README.md` — this file

---

## 🧭 Quick Start (PostgreSQL)

Prerequisites:
- PostgreSQL (tested on 12+)
- psql client or a Postgres-compatible UI
- Docker recommended if you want to mount `datasets/` into a container (see note below)

1) Create the database and schemas

   - Connect to the `postgres` maintenance DB as a superuser and run:
     psql -U <user> -d postgres -f scripts/init_database.sql

2) Create Bronze tables and Silver tables

   - Connect to `datawarehouse` and run:
     psql -U <user> -d datawarehouse -f scripts/bronze/ddl_bronze.sql
     psql -U <user> -d datawarehouse -f scripts/silver/ddl_silver.sql

3) Load Bronze layer (CSV → Bronze)

   - Important: the `COPY` commands expect files at `/data/datasets/...` (container mount path).
   - In `psql` connected to `datawarehouse` run:
     CALL bronze.load_bronze();

4) Transform to Silver

   - In `psql` connected to `datawarehouse` run:
     CALL silver.load_silver();

- 4.1) Transform to Gold (create views / business datasets)

   - In `psql` connected to `datawarehouse` run:
     psql -U <user> -d datawarehouse -f scripts/gold/ddl_gold.sql

5) Run Quality Checks

   - Run the tests files:
     psql -U <user> -d datawarehouse -f tests/quality_checks_silver.sql
     psql -U <user> -d datawarehouse -f tests/quality_checks_gold.sql

---

## 🔧 Notes & Conventions

- CSV paths in `proc_load_bronze.sql` use Linux-style mount paths (`/data/datasets/...`). If you use Docker, mount the repo root to `/data` inside the container. Windows-style `C:\\...` paths will not work inside a Linux-based Postgres container.
- The Bronze layer holds raw ingested data; Silver is cleaned, deduped, and standardized.
- The Gold layer exposes business-ready `views` (dimensions & facts / star schema) intended for analytics and reporting.
- Stored procedures use `RAISE NOTICE` for progress and basic timing information.
 