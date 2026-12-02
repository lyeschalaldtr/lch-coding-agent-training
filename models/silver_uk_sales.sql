select
    invoice_line_id,
    null::varchar as distributor_product_code,
    null::varchar as product_label,
    source_filename,
    null::date as sale_date,
    null::number(38, 0) as case_quantity,
    null::number(38, 0) as pack_size,
    null::number(38, 0) as bottles,
    null::number(18, 2) as net_amount_local
from {{ ref('bronze_uk_sales') }}
where false
