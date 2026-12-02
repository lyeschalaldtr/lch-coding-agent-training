select
    null::date as sale_date,
    null::varchar as distributor_product_code,
    null::varchar as product_label,
    null::number(38, 0) as bottles,
    null::number(18, 2) as unit_price_local,
    null::number(18, 2) as net_amount_local,
    null::varchar as customer_name,
    source_filename
from {{ ref('bronze_fr_sales') }}
where false
