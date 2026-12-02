{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as sku,
    $2::varchar as brand,
    $3::varchar as category,
    $4::varchar as bottle_ml,
    $5::varchar as abv,
    $6::varchar as launch_date,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_reference_csv',
        pattern => '.*sku_master_[0-9]{4}-[0-9]{2}[.]csv'
    )
