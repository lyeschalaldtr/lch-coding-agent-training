-- The last line of each France file is a TOTAL footer with the declared totals.
select
    source_filename,
    quantite::number(38, 0) as declared_bottles,
    {{ parse_fr_decimal('montant_ht') }} as declared_amount_local
from {{ ref('bronze_fr_sales') }}
where date_vente = 'TOTAL'
