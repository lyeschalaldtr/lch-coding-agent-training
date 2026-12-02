select
    null::varchar as distributor_product_code,
    null::varchar as product_label,
    null::varchar as transaction_type,
    source_filename,
    null::date as sale_date,
    null::number(38, 0) as quantity,
    null::number(18, 2) as amount_local
from {{ ref('bronze_us_sales') }}
where false
