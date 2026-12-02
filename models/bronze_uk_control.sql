{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as total_bottles,
    $2::varchar as total_net_value_gbp,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_uk_control_csv',
        pattern => '.*control_[0-9]{6}[.]csv'
    )
