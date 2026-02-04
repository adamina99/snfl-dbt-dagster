with src as (
  select * from {{ source('olist_raw', 'OLIST_ORDERS') }}
),

typed as (
  select
    order_id,
    customer_id,
    order_status,

    try_to_timestamp_ntz(order_purchase_timestamp) as order_purchase_ts,
    try_to_timestamp_ntz(order_approved_at) as order_approved_ts,
    try_to_timestamp_ntz(order_delivered_carrier_date) as delivered_carrier_ts,
    try_to_timestamp_ntz(order_delivered_customer_date) as delivered_customer_ts,
    try_to_date(order_estimated_delivery_date) as estimated_delivery_date,

    _ingested_at,
    _source_file,
    _row_number,
    _load_id
  from src
)

select * from typed
