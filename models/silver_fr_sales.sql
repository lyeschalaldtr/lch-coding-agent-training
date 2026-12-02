with transactions as (
    select
        code_produit as distributor_product_code,
        libelle as product_label,
        client as customer_name,
        source_filename,
        to_date(date_vente, 'DD/MM/YYYY') as sale_date,
        quantite::number(38, 0) as bottles,
        {{ parse_fr_decimal('prix_unitaire') }} as unit_price_local,
        {{ parse_fr_decimal('montant_ht') }} as net_amount_local
    from {{ ref('bronze_fr_sales') }}
    -- The TOTAL footer is a declared total, not a sale (see silver_fr_control).
    where date_vente != 'TOTAL'
)

select
    sale_date,
    distributor_product_code,
    product_label,
    bottles,
    unit_price_local,
    net_amount_local,
    customer_name,
    source_filename
from transactions
