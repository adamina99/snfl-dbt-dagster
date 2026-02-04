with src as (
  select * from {{ source('olist_raw', 'OLIST_ORDER_ITEMS') }}
),

typed as (
  select
    order_id,
    try_to_number(order_item_id) as order_item_id,
    product_id,
    seller_id,
    try_to_timestamp_ntz(shipping_limit_date) as shipping_limit_ts,
    try_to_number(price) as price,
    try_to_number(freight_value) as freight_value,

    _ingested_at,
    _source_file,
    _row_number,
    _load_id
  from src
)

select * from typed
