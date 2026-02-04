with orders as (
  select
    order_id,
    customer_id,
    cast(order_purchase_ts as date) as order_purchase_date
  from {{ ref('stg_olist_orders') }}
),

items as (
  select
    order_id,
    order_item_id,
    product_id,
    seller_id,
    price,
    freight_value
  from {{ ref('stg_olist_order_items') }}
)

select
  i.order_id,
  i.order_item_id,
  o.customer_id,
  o.order_purchase_date,
  i.product_id,
  i.seller_id,
  i.price,
  i.freight_value
from items i
join orders o using(order_id)
