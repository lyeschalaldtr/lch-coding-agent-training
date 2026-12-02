{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as distributor_id,
    $2::varchar as distributor_product_code,
    $3::varchar as sku,
    $4::varchar as valid_from,
    $5::varchar as valid_to,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_reference_csv',
        pattern => '.*distributor_sku_mapping[.]csv'
    )
