/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'datawarehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'datawarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.

Note:
    In PostgreSQL, DROP/CREATE DATABASE must run while connected to the 'postgres' database.
    After running Step 1, switch to 'datawarehouse' in DBeaver and run Step 2.
=============================================================
*/

-- ============================================================
-- Step 1: Run while connected to 'postgres' database
-- ============================================================

-- Drop the 'datawarehouse' database if it exists
DROP DATABASE IF EXISTS datawarehouse;

-- Create the 'datawarehouse' database
CREATE DATABASE datawarehouse;

-- ============================================================
-- Step 2: Switch to 'datawarehouse' in DBeaver, then run below
-- ============================================================

-- Create Schemas
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
