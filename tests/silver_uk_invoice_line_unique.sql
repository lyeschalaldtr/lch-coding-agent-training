-- #45: one row per invoice_line_id within a UK file.
select
    source_filename,
    invoice_line_id,
    count(*) as row_count
from {{ ref('silver_uk_sales') }}
group by source_filename, invoice_line_id
having count(*) > 1
