select
    sku,
    brand,
    category,
    source_filename,
    null::number(38, 0) as bottle_ml,
    null::number(5, 2) as abv,
    null::date as launch_date,
    null::date as snapshot_month
from {{ ref('bronze_ref_sku_master') }}
where false
