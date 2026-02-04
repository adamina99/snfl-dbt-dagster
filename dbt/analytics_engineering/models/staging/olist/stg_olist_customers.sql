with src as (
  select * from {{ source('olist_raw', 'OLIST_CUSTOMERS') }}
)

select
  customer_id,
  customer_unique_id,
  customer_zip_code_prefix,
  customer_city,
  customer_state,

  _ingested_at,
  _source_file,
  _row_number,
  _load_id
from src
