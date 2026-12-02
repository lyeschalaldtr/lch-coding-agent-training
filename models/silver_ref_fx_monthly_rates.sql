select
    currency,
    source_filename,
    null::number(18, 6) as rate_per_eur,
    null::date as rate_month
from {{ ref('bronze_ref_fx_monthly_rates') }}
where false
