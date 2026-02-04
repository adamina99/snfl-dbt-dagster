{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key=['order_id','order_item_id'],
    on_schema_change='sync_all_columns'
) }}

{% set run_date = var('run_date', none) %}

with base as (
  select
    order_id,
    order_item_id,
    customer_id,
    order_purchase_date,
    product_id,
    seller_id,
    price,
    freight_value
  from {{ ref('int_order_items_with_order_date') }}
)

select * from base

{% if is_incremental() %}
  {% if run_date is not none %}
    where order_purchase_date = to_date('{{ run_date }}')
  {% else %}
    -- safe default for manual runs if you forget vars
    where order_purchase_date >= dateadd(day, -7, current_date())
  {% endif %}
{% endif %}
