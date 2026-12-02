select
    null::varchar as distributor_id,
    distributor_product_code,
    null::varchar as sku,
    source_filename,
    sale_date,
    bottles,
    net_amount_local
from {{ ref('silver_fr_sales') }}
where false
union all
select
    null::varchar as distributor_id,
    distributor_product_code,
    null::varchar as sku,
    source_filename,
    sale_date,
    bottles,
    net_amount_local
from {{ ref('silver_uk_sales') }}
where false
union all
select
    null::varchar as distributor_id,
    distributor_product_code,
    null::varchar as sku,
    source_filename,
    sale_date,
    quantity as bottles,
    amount_local as net_amount_local
from {{ ref('silver_us_sales') }}
where false
union all
select
    distributor_id,
    distributor_product_code,
    sku,
    source_filename,
    valid_from as sale_date,
    null::number(38, 0) as bottles,
    null::number(18, 2) as net_amount_local
from {{ ref('silver_ref_distributor_sku_mapping') }}
where false
