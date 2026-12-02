select
    distributor_id,
    null::varchar as distributor_name,
    null::varchar as country,
    null::varchar as currency,
    source_filename
from {{ ref('bronze_ref_distributors') }}
where false
