select
    source_filename,
    bottles::number(38, 0) as declared_bottles,
    amount::number(18, 2) as declared_amount_local
from {{ ref('bronze_us_control') }}
