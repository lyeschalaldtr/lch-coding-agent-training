select
    null::number(38, 0) as declared_bottles,
    null::number(18, 2) as declared_amount_local,
    source_filename
from {{ ref('bronze_fr_sales') }}
where false
