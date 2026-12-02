{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as distributor_id,
    $2::varchar as distributor_name,
    $3::varchar as country,
    $4::varchar as currency,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_reference_csv',
        pattern => '.*distributors[.]csv'
    )
