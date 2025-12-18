-- Active: 1766023531133@@127.0.0.1@5432@datawarehouse

/*
=============================================================
Create Database and Schemas (PostgreSQL Version)
=============================================================
Script Purpose:
This script creates a new database named 'datawarehouse' after checking if it already exists. 
If the database exists, it disconnects all active sessions and drops it before recreating it. 
Additionally, the script sets up three schemas within the database: 'bronze', 'silver', and 'gold'.

Instructions:
1. Run Part 1 while connected to a maintenance database (e.g., the default 'postgres' database) 
using a superuser account.
2. After Part 1 completes, connect to the newly created 'datawarehouse' database.
3. Run Part 2 to create the schemas.

WARNING:
Running this script will drop the entire 'datawarehouse' database if it exists. 
All data in the database will be permanently deleted. Proceed with caution 
and ensure you have proper backups before running this script.
*/

-- =============================================================
-- PART 1: Drop and Recreate the Database
-- IMPORTANT: Connect to the 'postgres' database as a superuser to run this section.
-- =============================================================

-- Terminate all active connections to the 'datawarehouse' database
-- This is the equivalent of T-SQL's 'WITH ROLLBACK IMMEDIATE'
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE
    datname = 'datawarehouse'
    AND pid <> pg_backend_pid();
-- Don't kill your own connection

-- Drop the database if it exists and then recreate it.
-- PostgreSQL provides a convenient 'IF EXISTS' clause for the DROP statement.
DROP DATABASE IF EXISTS datawarehouse;

CREATE DATABASE datawarehouse;

SELECT current_database();
-- Create Schemas
CREATE SCHEMA IF NOT EXISTS bronze;

CREATE SCHEMA IF NOT EXISTS silver;

CREATE SCHEMA IF NOT EXISTS gold;