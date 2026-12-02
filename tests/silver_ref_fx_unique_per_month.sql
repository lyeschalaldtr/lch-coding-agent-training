-- #48: one rate per currency and month.
select
    rate_month,
    currency,
    count(*) as row_count
from {{ ref('silver_ref_fx_monthly_rates') }}
group by rate_month, currency
having count(*) > 1
