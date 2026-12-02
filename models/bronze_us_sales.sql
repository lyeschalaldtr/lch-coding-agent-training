{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as txn_date,
    $2::varchar as item_number,
    $3::varchar as item_description,
    $4::varchar as transaction_type,
    $5::varchar as quantity,
    $6::varchar as ext_price_usd,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_us_sales_csv',
        pattern => '.*SELLOUT_[0-9]{2}_[0-9]{4}[.]csv'
    )
