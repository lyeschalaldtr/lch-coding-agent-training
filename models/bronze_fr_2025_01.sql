{{ config(materialized='table', schema='bronze') }}

select
    date_vente,
    code_produit,
    libelle,
    quantite,
    prix_unitaire,
    montant_ht,
    client,
    'ventes_2025-01_v1.csv'::varchar as source_filename
from {{ ref('ventes_2025-01_v1') }}