select source_filename
from {{ ref('bronze_fr_2025_01') }}
where
    source_filename is null
    or source_filename <> 'ventes_2025-01_v1.csv'
