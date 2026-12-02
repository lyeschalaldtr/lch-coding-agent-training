select count(*) as actual_rows
from {{ ref('bronze_fr_2025_01') }}
having count(*) <> 223
