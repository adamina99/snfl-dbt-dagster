-- CREATING WAREHOUSES
use role SYSADMIN;

create warehouse if not exists WH_DEV
  warehouse_size = 'XSMALL'
  auto_suspend = 60
  auto_resume = true
  initially_suspended = true
  comment = 'Analytics engineering dev warehouse';

create warehouse if not exists WH_PROD
  warehouse_size = 'XSMALL'
  auto_suspend = 60
  auto_resume = true
  initially_suspended = true
  comment = 'Analytics engineering prod warehouse';


-- CREATING DATABASES
use role SYSADMIN;

create database if not exists DEV comment='development database';
create database if not exists PROD comment='production database';


-- CREATING SCHEMAS
-- DEV schemas
create schema if not exists DEV.RAW;
create schema if not exists DEV.STAGING;
create schema if not exists DEV.INTERMEDIATE;
create schema if not exists DEV.MARTS;
create schema if not exists DEV.SNAPSHOTS;
create schema if not exists DEV.OPS;

-- PROD schemas
create schema if not exists PROD.RAW;
create schema if not exists PROD.STAGING;
create schema if not exists PROD.INTERMEDIATE;
create schema if not exists PROD.MARTS;
create schema if not exists PROD.SNAPSHOTS;
create schema if not exists PROD.OPS;


--CREATING ROLES
use role SECURITYADMIN;

create role if not exists PLATFORM_ADMIN;

create role if not exists INGEST_DEV;
create role if not exists INGEST_PROD;

create role if not exists DBT_DEV;
create role if not exists DBT_PROD;

create role if not exists DAGSTER_DEV;
create role if not exists DAGSTER_PROD;

create role if not exists READONLY;


-- GRANT ROLES
use role SECURITYADMIN;

grant role INGEST_DEV to role PLATFORM_ADMIN;
grant role INGEST_PROD to role PLATFORM_ADMIN;

grant role DBT_DEV to role PLATFORM_ADMIN;
grant role DBT_PROD to role PLATFORM_ADMIN;

grant role DAGSTER_DEV to role PLATFORM_ADMIN;
grant role DAGSTER_PROD to role PLATFORM_ADMIN;

grant role READONLY to role PLATFORM_ADMIN;

grant role PLATFORM_ADMIN to user ADAMINA;


-- WAREHOUSE USAGE GRANTS
use role SECURITYADMIN;

grant usage, operate on warehouse WH_DEV to role INGEST_DEV;
grant usage, operate on warehouse WH_DEV to role DBT_DEV;
grant usage, operate on warehouse WH_DEV to role DAGSTER_DEV;

grant usage, operate on warehouse WH_PROD to role INGEST_PROD;
grant usage, operate on warehouse WH_PROD to role DBT_PROD;
grant usage, operate on warehouse WH_PROD to role DAGSTER_PROD;

grant usage on warehouse WH_PROD to role READONLY;


-- DATABASE & SCHEMA GRANTS
-- DEV
use role SECURITYADMIN;

-- DEV: basic usage
grant usage on database DEV to role INGEST_DEV;
grant usage on database DEV to role DBT_DEV;
grant usage on database DEV to role DAGSTER_DEV;

grant usage on schema DEV.RAW to role INGEST_DEV;
grant usage on schema DEV.RAW to role DBT_DEV;
grant usage on schema DEV.RAW to role DAGSTER_DEV;

grant usage on schema DEV.STAGING to role DBT_DEV;
grant usage on schema DEV.INTERMEDIATE to role DBT_DEV;
grant usage on schema DEV.MARTS to role DBT_DEV;
grant usage on schema DEV.SNAPSHOTS to role DBT_DEV;
grant usage on schema DEV.OPS to role DBT_DEV;

grant usage on schema DEV.STAGING to role DAGSTER_DEV;
grant usage on schema DEV.INTERMEDIATE to role DAGSTER_DEV;
grant usage on schema DEV.MARTS to role DAGSTER_DEV;
grant usage on schema DEV.SNAPSHOTS to role DAGSTER_DEV;
grant usage on schema DEV.OPS to role DAGSTER_DEV;

-- DEV: ingestion writes to RAW + OPS (optional)
grant create table, create stage, create file format on schema DEV.RAW to role INGEST_DEV;
grant create table on schema DEV.OPS to role INGEST_DEV;

-- DEV: dbt writes to transformation schemas
grant create table, create view on schema DEV.STAGING to role DBT_DEV;
grant create table, create view on schema DEV.INTERMEDIATE to role DBT_DEV;
grant create table, create view on schema DEV.MARTS to role DBT_DEV;
grant create table, create view on schema DEV.SNAPSHOTS to role DBT_DEV;

-- DEV: allow dbt to read raw
grant select on all tables in schema DEV.RAW to role DBT_DEV;
grant select on future tables in schema DEV.RAW to role DBT_DEV;

-- DEV: allow Dagster to do the same (simplest path)
grant select on all tables in schema DEV.RAW to role DAGSTER_DEV;
grant select on future tables in schema DEV.RAW to role DAGSTER_DEV;

-- Optional: allow Dagster/dbt to create ops tables (run logs, audits)
grant create table on schema DEV.OPS to role DAGSTER_DEV;
grant create table on schema DEV.OPS to role DBT_DEV;

-- PROD 
use role SECURITYADMIN;

grant usage on database PROD to role INGEST_PROD;
grant usage on database PROD to role DBT_PROD;
grant usage on database PROD to role DAGSTER_PROD;

grant usage on schema PROD.RAW to role INGEST_PROD;
grant usage on schema PROD.RAW to role DBT_PROD;
grant usage on schema PROD.RAW to role DAGSTER_PROD;

grant usage on schema PROD.STAGING to role DBT_PROD;
grant usage on schema PROD.INTERMEDIATE to role DBT_PROD;
grant usage on schema PROD.MARTS to role DBT_PROD;
grant usage on schema PROD.SNAPSHOTS to role DBT_PROD;
grant usage on schema PROD.OPS to role DBT_PROD;

grant usage on schema PROD.STAGING to role DAGSTER_PROD;
grant usage on schema PROD.INTERMEDIATE to role DAGSTER_PROD;
grant usage on schema PROD.MARTS to role DAGSTER_PROD;
grant usage on schema PROD.SNAPSHOTS to role DAGSTER_PROD;
grant usage on schema PROD.OPS to role DAGSTER_PROD;

grant create table, create stage, create file format on schema PROD.RAW to role INGEST_PROD;
grant create table on schema PROD.OPS to role INGEST_PROD;

grant create table, create view on schema PROD.STAGING to role DBT_PROD;
grant create table, create view on schema PROD.INTERMEDIATE to role DBT_PROD;
grant create table, create view on schema PROD.MARTS to role DBT_PROD;
grant create table, create view on schema PROD.SNAPSHOTS to role DBT_PROD;

grant select on all tables in schema PROD.RAW to role DBT_PROD;
grant select on future tables in schema PROD.RAW to role DBT_PROD;

grant select on all tables in schema PROD.RAW to role DAGSTER_PROD;
grant select on future tables in schema PROD.RAW to role DAGSTER_PROD;

grant create table on schema PROD.OPS to role DAGSTER_PROD;
grant create table on schema PROD.OPS to role DBT_PROD;

-- READ ONLY ROLE 
use role SECURITYADMIN;

grant usage on database PROD to role READONLY;
grant usage on schema PROD.MARTS to role READONLY;

grant select on all tables in schema PROD.MARTS to role READONLY;
grant select on future tables in schema PROD.MARTS to role READONLY;

grant usage on warehouse WH_PROD to role READONLY;


--CHECKS
show schemas in database DEV;
show schemas in database PROD;


show grants to role DBT_DEV;
show grants to role INGEST_DEV;


---- CLEAN THIS LATER!!

-- Minimum privileges for PLATFORM_ADMIN to work inside OPS
grant usage on database DEV to role PLATFORM_ADMIN;
grant usage on schema DEV.OPS to role PLATFORM_ADMIN;

-- To create procedures and tables in OPS
grant create procedure on schema DEV.OPS to role PLATFORM_ADMIN;
grant create table on schema DEV.OPS to role PLATFORM_ADMIN;

-- If you will insert/select from OPS tables during runs
grant select, insert, update, delete on all tables in schema DEV.OPS to role PLATFORM_ADMIN;
grant select, insert, update, delete on future tables in schema DEV.OPS to role PLATFORM_ADMIN;