use warehouse WH_DEV;
use database DEV;

-- OPS schema + ingestion audit table live here
create schema if not exists OPS;

use schema OPS;

create table if not exists INGESTION_AUDIT (
  load_id string,
  ingest_date date,
  dataset string,
  stage_prefix string,
  file_name string,
  row_count_loaded number,
  loaded_at timestamp_ntz,
  status string,
  error_message string
);
