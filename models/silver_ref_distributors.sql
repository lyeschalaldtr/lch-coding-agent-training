select
    distributor_id,
    distributor_name,
    country,
    currency,
    source_filename
from {{ ref('bronze_ref_distributors') }}
