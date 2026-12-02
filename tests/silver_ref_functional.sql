-- #48 functional check: 18 monthly SKU snapshots, distributors FR/EUR, UK/GBP, US/USD,
-- and MXN rates kept although no distributor uses MXN.
with checks as (
    select
        'sku_snapshots' as check_name,
        count(distinct snapshot_month) as actual_value,
        18 as expected_value
    from {{ ref('silver_ref_sku_master') }}
    union all
    select
        'distributor_currencies' as check_name,
        count_if(
            (distributor_id = 'FR' and currency = 'EUR')
            or (distributor_id = 'UK' and currency = 'GBP')
            or (distributor_id = 'US' and currency = 'USD')
        ) as actual_value,
        3 as expected_value
    from {{ ref('silver_ref_distributors') }}
    union all
    select
        'distributor_count' as check_name,
        count(*) as actual_value,
        3 as expected_value
    from {{ ref('silver_ref_distributors') }}
    union all
    select
        'mxn_rate_months' as check_name,
        count(*) as actual_value,
        18 as expected_value
    from {{ ref('silver_ref_fx_monthly_rates') }}
    where currency = 'MXN'
    union all
    select
        'mxn_distributors' as check_name,
        count(*) as actual_value,
        0 as expected_value
    from {{ ref('silver_ref_distributors') }}
    where currency = 'MXN'
)

select
    check_name,
    actual_value,
    expected_value
from checks
where actual_value != expected_value
