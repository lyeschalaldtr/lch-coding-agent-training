-- #36: resolving SKUs never adds or drops a sales line.
with source_lines as (
    select count(*) as line_count from {{ ref('silver_fr_sales') }}
    union all
    select count(*) as line_count from {{ ref('silver_uk_sales') }}
    union all
    select count(*) as line_count from {{ ref('silver_us_sales') }}
),

totals as (
    select
        (select sum(line_count) from source_lines) as source_line_count,
        (select count(*) from {{ ref('silver_sales') }}) as conformed_line_count
)

select
    source_line_count,
    conformed_line_count
from totals
where source_line_count != conformed_line_count
