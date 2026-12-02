select
    source_filename,
    total_bottles::number(38, 0) as declared_bottles,
    total_net_value_gbp::number(18, 2) as declared_amount_local
from {{ ref('bronze_uk_control') }}
