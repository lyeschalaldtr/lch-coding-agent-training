-- Rates read as 1 EUR = rate_per_eur units of currency. Every currency is kept,
-- including ones no distributor uses (MXN); distributors join on their own currency.
select
    currency,
    source_filename,
    rate_per_eur::number(18, 6) as rate_per_eur,
    to_date(month || '-01', 'YYYY-MM-DD') as rate_month
from {{ ref('bronze_ref_fx_monthly_rates') }}
