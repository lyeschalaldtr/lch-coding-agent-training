-- An empty valid_to marks a mapping that is still valid.
select
    distributor_id,
    distributor_product_code,
    sku,
    source_filename,
    to_date(valid_from, 'YYYY-MM-DD') as valid_from,
    to_date(nullif(valid_to, ''), 'YYYY-MM-DD') as valid_to
from {{ ref('bronze_ref_distributor_sku_mapping') }}
