{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as invoice_line_id,
    $2::varchar as invoice_date,
    $3::varchar as product_code,
    $4::varchar as product_description,
    $5::varchar as case_quantity,
    $6::varchar as pack_size,
    $7::varchar as net_value_gbp,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_uk_sales_csv',
        pattern => '.*sales_[0-9]{6}[.]csv'
    )
