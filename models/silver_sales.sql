-- Conformed sales lines of all distributors (ADR 0002). Each line takes the SKU whose
-- mapping is valid at its sale date; a line with no valid mapping keeps a NULL sku.
with sales as (
    select
        'FR' as distributor_id,
        distributor_product_code,
        source_filename,
        sale_date,
        bottles,
        net_amount_local
    from {{ ref('silver_fr_sales') }}
    union all
    select
        'UK' as distributor_id,
        distributor_product_code,
        source_filename,
        sale_date,
        bottles,
        net_amount_local
    from {{ ref('silver_uk_sales') }}
    union all
    -- US quantity and amount are still unsigned here: the returns rule (#49) signs them.
    select
        'US' as distributor_id,
        distributor_product_code,
        source_filename,
        sale_date,
        quantity as bottles,
        amount_local as net_amount_local
    from {{ ref('silver_us_sales') }}
)

select
    sales.distributor_id,
    sales.distributor_product_code,
    mapping.sku,
    sales.source_filename,
    sales.sale_date,
    sales.bottles,
    sales.net_amount_local
from sales
left join {{ ref('silver_ref_distributor_sku_mapping') }} as mapping
    on
        sales.distributor_id = mapping.distributor_id
        and sales.distributor_product_code = mapping.distributor_product_code
        and sales.sale_date >= mapping.valid_from
        and (mapping.valid_to is null or sales.sale_date <= mapping.valid_to)
