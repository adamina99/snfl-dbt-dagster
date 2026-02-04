use role SYSADMIN; 
use warehouse WH_DEV;

use database DEV;
use schema RAW;

create or replace file format RAW.CSV_FF
  type = csv
  field_delimiter = ','
  skip_header = 1
  null_if = ('', 'NULL', 'null')
  empty_field_as_null = true
  trim_space = true;

create stage if not exists RAW.RAW_STAGE
  file_format = RAW.CSV_FF;

-- verify
show stages like 'RAW_STAGE';
