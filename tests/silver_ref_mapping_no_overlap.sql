-- #36: a distributor code has at most one valid SKU on any date.
select
    earlier.distributor_id,
    earlier.distributor_product_code,
    earlier.sku as earlier_sku,
    later.sku as later_sku
from {{ ref('silver_ref_distributor_sku_mapping') }} as earlier
inner join {{ ref('silver_ref_distributor_sku_mapping') }} as later
    on
        earlier.distributor_id = later.distributor_id
        and earlier.distributor_product_code = later.distributor_product_code
        and earlier.valid_from < later.valid_from
where earlier.valid_to is null or earlier.valid_to >= later.valid_from
