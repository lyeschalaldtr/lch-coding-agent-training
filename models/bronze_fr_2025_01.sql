{{ config(materialized='table', schema='bronze') }}

select
    $1::varchar as date_vente,
    $2::varchar as code_produit,
    $3::varchar as libelle,
    $4::varchar as quantite,
    $5::varchar as prix_unitaire,
    $6::varchar as montant_ht,
    $7::varchar as client,
    metadata$filename::varchar as source_filename
from @{{ target.database }}.{{ target.schema }}.FRANCE_LANDING/ventes_2025-01_v1.csv
    (file_format => '{{ target.database }}.{{ target.schema }}.FF_FRANCE_CSV') as staged_file