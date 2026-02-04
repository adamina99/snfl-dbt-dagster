use warehouse WH_DEV;
use database DEV;
use schema OPS;

create or replace procedure OPS.SP_LOG_INGESTION_AUDIT(
    LOAD_ID string,
    INGEST_DATE string,       -- 'YYYY-MM-DD'
    DATASET string,           -- e.g. 'orders'
    STAGE_PREFIX string,      -- e.g. 'olist/orders/ingest_date=2026-01-22/'
    RAW_TABLE_FQN string,     -- e.g. 'DEV.RAW.OLIST_ORDERS'
    STATUS string,            -- 'LOADED' / 'FAILED'
    ERROR_MESSAGE string      -- nullable
)
returns variant
language sql
execute as caller
as
$$
declare
  rows_loaded number;
begin
  rows_loaded := null;

  if (STATUS = 'LOADED') then
    -- Count rows loaded in this batch by _load_id
    select count(*)
      into :rows_loaded
    from identifier(:RAW_TABLE_FQN)
    where _load_id = :LOAD_ID;
  end if;

  insert into OPS.INGESTION_AUDIT
    (load_id, ingest_date, dataset, stage_prefix, file_name, row_count_loaded, loaded_at, status, error_message)
  values
    (:LOAD_ID, to_date(:INGEST_DATE), :DATASET, :STAGE_PREFIX, null, :rows_loaded, current_timestamp(), :STATUS, :ERROR_MESSAGE);

  return object_construct(
    'status', :STATUS,
    'dataset', :DATASET,
    'load_id', :LOAD_ID,
    'rows_loaded', :rows_loaded
  );
end;
$$;



-- test
use warehouse WH_DEV;
use database DEV;
use schema OPS;

-- Fake log entry (rows_loaded will be null because status != LOADED)
call OPS.SP_LOG_INGESTION_AUDIT(
  'test-load-id',
  to_varchar(current_date(),'YYYY-MM-DD'),
  'test',
  'test/prefix/',
  'DEV.RAW.OLIST_ORDERS',
  'FAILED',
  'test error'
);

select * from OPS.INGESTION_AUDIT order by loaded_at desc;
