-- Each sku_master_YYYY-MM.csv file is a monthly snapshot; its month comes from the file name.
select
    sku,
    brand,
    category,
    source_filename,
    bottle_ml::number(38, 0) as bottle_ml,
    abv::number(5, 2) as abv,
    to_date(launch_date, 'YYYY-MM-DD') as launch_date,
    to_date(regexp_substr(source_filename, '[0-9]{4}-[0-9]{2}') || '-01', 'YYYY-MM-DD')
        as snapshot_month
from {{ ref('bronze_ref_sku_master') }}
