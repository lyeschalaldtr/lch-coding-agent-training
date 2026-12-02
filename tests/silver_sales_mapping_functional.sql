-- #36 functional check: FR GIN-01 is AUR-GIN-70 up to 2026-01-31 and AUR-GIN-75 from
-- 2026-02-01; no US sale before 2026-02-01 is attached to the 710260 mapping.
select
    distributor_id,
    distributor_product_code,
    sale_date,
    sku
from {{ ref('silver_sales') }}
where
    (
        distributor_id = 'FR'
        and distributor_product_code = 'GIN-01'
        and sku is distinct from iff(sale_date <= '2026-01-31'::date, 'AUR-GIN-70', 'AUR-GIN-75')
    )
    or (
        distributor_id = 'US'
        and distributor_product_code = '710260'
        and sale_date < '2026-02-01'::date
        and sku is not null
    )
