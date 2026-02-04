use warehouse WH_DEV;
use database DEV;
use schema RAW;

-- RAW tables: keep everything as STRING; type in dbt staging later.
-- Mandatory metadata: _ingested_at, _source_file, _row_number
-- Optional: _load_id (uuid string for traceability)

create or replace table OLIST_ORDERS (
  order_id string,
  customer_id string,
  order_status string,
  order_purchase_timestamp string,
  order_approved_at string,
  order_delivered_carrier_date string,
  order_delivered_customer_date string,
  order_estimated_delivery_date string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_CUSTOMERS (
  customer_id string,
  customer_unique_id string,
  customer_zip_code_prefix string,
  customer_city string,
  customer_state string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_ORDER_ITEMS (
  order_id string,
  order_item_id string,
  product_id string,
  seller_id string,
  shipping_limit_date string,
  price string,
  freight_value string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_ORDER_PAYMENTS (
  order_id string,
  payment_sequential string,
  payment_type string,
  payment_installments string,
  payment_value string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_ORDER_REVIEWS (
  review_id string,
  order_id string,
  review_score string,
  review_comment_title string,
  review_comment_message string,
  review_creation_date string,
  review_answer_timestamp string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_PRODUCTS (
  product_id string,
  product_category_name string,
  product_name_lenght string,
  product_description_lenght string,
  product_photos_qty string,
  product_weight_g string,
  product_length_cm string,
  product_height_cm string,
  product_width_cm string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_SELLERS (
  seller_id string,
  seller_zip_code_prefix string,
  seller_city string,
  seller_state string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_GEOLOCATION (
  geolocation_zip_code_prefix string,
  geolocation_lat string,
  geolocation_lng string,
  geolocation_city string,
  geolocation_state string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);

create or replace table OLIST_PRODUCT_CATEGORY_TRANSLATION (
  product_category_name string,
  product_category_name_english string,
  _ingested_at timestamp_ntz,
  _source_file string,
  _row_number number,
  _load_id string
);
