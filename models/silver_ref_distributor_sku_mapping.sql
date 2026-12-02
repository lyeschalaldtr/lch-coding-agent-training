select
    distributor_id,
    distributor_product_code,
    sku,
    source_filename,
    null::date as valid_from,
    null::date as valid_to
from {{ ref('bronze_ref_distributor_sku_mapping') }}
where false
