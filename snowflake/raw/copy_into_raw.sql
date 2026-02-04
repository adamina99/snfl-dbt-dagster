
use warehouse WH_DEV;
use database DEV;
use schema RAW;

-- Defaults: today. Override by editing once for a backfill/replay.
set INGEST_DATE = '2026-01-22';
set LOAD_ID = (select uuid_string());

--------------------------------------------------------------------------------
-- ORDERS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_ORDERS
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5, t.$6, t.$7, t.$8,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/orders/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'orders',
    'olist/orders/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_ORDERS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'orders',
      'olist/orders/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_ORDERS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- CUSTOMERS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_CUSTOMERS
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/customers/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'customers',
    'olist/customers/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_CUSTOMERS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'customers',
      'olist/customers/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_CUSTOMERS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- ORDER_ITEMS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_ORDER_ITEMS
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5, t.$6, t.$7,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/order_items/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'order_items',
    'olist/order_items/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_ORDER_ITEMS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'order_items',
      'olist/order_items/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_ORDER_ITEMS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- ORDER_PAYMENTS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_ORDER_PAYMENTS
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/order_payments/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'order_payments',
    'olist/order_payments/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_ORDER_PAYMENTS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'order_payments',
      'olist/order_payments/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_ORDER_PAYMENTS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- ORDER_REVIEWS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_ORDER_REVIEWS
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5, t.$6, t.$7,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/order_reviews/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'order_reviews',
    'olist/order_reviews/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_ORDER_REVIEWS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'order_reviews',
      'olist/order_reviews/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_ORDER_REVIEWS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- PRODUCTS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_PRODUCTS
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5, t.$6, t.$7, t.$8, t.$9,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/products/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'products',
    'olist/products/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_PRODUCTS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'products',
      'olist/products/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_PRODUCTS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- SELLERS
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_SELLERS
  from (
    select
      t.$1, t.$2, t.$3, t.$4,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/sellers/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'sellers',
    'olist/sellers/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_SELLERS',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'sellers',
      'olist/sellers/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_SELLERS',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- GEOLOCATION
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_GEOLOCATION
  from (
    select
      t.$1, t.$2, t.$3, t.$4, t.$5,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/geolocation/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'geolocation',
    'olist/geolocation/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_GEOLOCATION',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'geolocation',
      'olist/geolocation/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_GEOLOCATION',
      'FAILED', sqlerrm
    );
end;

--------------------------------------------------------------------------------
-- PRODUCT_CATEGORY_TRANSLATION
--------------------------------------------------------------------------------
begin
  execute immediate '
  copy into RAW.OLIST_PRODUCT_CATEGORY_TRANSLATION
  from (
    select
      t.$1, t.$2,
      current_timestamp(),
      metadata$filename,
      metadata$file_row_number,
      ''' || $LOAD_ID || '''
    from @RAW.RAW_STAGE/olist/product_category_translation/ingest_date=' || $INGEST_DATE || '/ t
  )
  file_format = (format_name = RAW.CSV_FF)
  on_error = ''continue''';

  call OPS.SP_LOG_INGESTION_AUDIT(
    $LOAD_ID, $INGEST_DATE, 'product_category_translation',
    'olist/product_category_translation/ingest_date=' || $INGEST_DATE || '/',
    'DEV.RAW.OLIST_PRODUCT_CATEGORY_TRANSLATION',
    'LOADED', null
  );
exception
  when other then
    call OPS.SP_LOG_INGESTION_AUDIT(
      $LOAD_ID, $INGEST_DATE, 'product_category_translation',
      'olist/product_category_translation/ingest_date=' || $INGEST_DATE || '/',
      'DEV.RAW.OLIST_PRODUCT_CATEGORY_TRANSLATION',
      'FAILED', sqlerrm
    );
end;


