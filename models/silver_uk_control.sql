select
    source_filename,
    null::number(38, 0) as declared_bottles,
    null::number(18, 2) as declared_amount_local
from {{ ref('bronze_uk_control') }}
where false
