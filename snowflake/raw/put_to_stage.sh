#!/usr/bin/env bash
set -euo pipefail

INGEST_DATE="${1:-$(date +%Y-%m-%d)}"
echo "Running ingest for date: ${INGEST_DATE}"

LOCAL_DIR="/Users/adamjablonsky/Documents/dagster/allio/data"


snowsql \
  -a "${SNOWSQL_ACCOUNT:-UXJEMJD-XR90260}" \
  -u "${SNOWSQL_USER:-ADAMINA}" \
  -r "${SNOWSQL_ROLE:-INGEST_DEV}" \
  -w "${SNOWSQL_WAREHOUSE:-WH_DEV}" \
  -d "${SNOWSQL_DATABASE:-DEV}" \
  -s "${SNOWSQL_SCHEMA:-RAW}" <<SQL
-- Upload Olist CSVs into a deterministic stage layout
PUT file://${LOCAL_DIR}/olist_orders_dataset.csv
  @RAW.RAW_STAGE/olist/orders/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_customers_dataset.csv
  @RAW.RAW_STAGE/olist/customers/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_order_items_dataset.csv
  @RAW.RAW_STAGE/olist/order_items/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_order_payments_dataset.csv
  @RAW.RAW_STAGE/olist/order_payments/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_order_reviews_dataset.csv
  @RAW.RAW_STAGE/olist/order_reviews/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_products_dataset.csv
  @RAW.RAW_STAGE/olist/products/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_sellers_dataset.csv
  @RAW.RAW_STAGE/olist/sellers/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_geolocation_dataset.csv
  @RAW.RAW_STAGE/olist/geolocation/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

-- Translation file name varies across downloads; keep both options (one will fail if missing).
PUT file://${LOCAL_DIR}/product_category_name_translation.csv
  @RAW.RAW_STAGE/olist/product_category_translation/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;

PUT file://${LOCAL_DIR}/olist_product_category_name_translation.csv
  @RAW.RAW_STAGE/olist/product_category_translation/ingest_date=${INGEST_DATE}/ AUTO_COMPRESS=TRUE;
SQL
