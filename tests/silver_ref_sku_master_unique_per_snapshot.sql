-- #48: a SKU appears at most once in each monthly snapshot.
select
    snapshot_month,
    sku,
    count(*) as row_count
from {{ ref('silver_ref_sku_master') }}
group by snapshot_month, sku
having count(*) > 1
