{{ config(materialized='table', schema='bronze') }}

select
    $1:bottles::varchar as bottles,
    $1:amount::varchar as amount,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_us_control_json',
        pattern => '.*SELLOUT_[0-9]{2}_[0-9]{4}[.]ctl'
    )
