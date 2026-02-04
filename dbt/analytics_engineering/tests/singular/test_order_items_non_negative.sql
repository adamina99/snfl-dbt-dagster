select *
from {{ ref('stg_olist_order_items') }}
where price < 0 or freight_value < 0
