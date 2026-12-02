{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as month,
    $2::varchar as currency,
    $3::varchar as rate_per_eur,
    metadata$filename::varchar as source_filename
from
    @{{ target.database }}.{{ target.schema }}.landing
    (
        file_format => '{{ target.database }}.{{ target.schema }}.ff_reference_csv',
        pattern => '.*fx_monthly_rates[.]csv'
    )
