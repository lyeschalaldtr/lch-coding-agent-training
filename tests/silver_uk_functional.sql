-- #45 functional check on sales_202501.csv: after removing repeated invoice lines,
-- totals match control_202501.csv (11 058 bottles, 228 647,04 GBP).
with sales as (
    select
        count(*) as line_count,
        sum(bottles) as computed_bottles,
        sum(net_amount_local) as computed_amount_local
    from {{ ref('silver_uk_sales') }}
    where source_filename = 'sales_202501.csv'
),

control as (
    select
        declared_bottles,
        declared_amount_local
    from {{ ref('silver_uk_control') }}
    where source_filename = 'control_202501.csv'
)

select
    sales.line_count,
    sales.computed_bottles,
    sales.computed_amount_local,
    control.declared_bottles,
    control.declared_amount_local
from sales
cross join control
where
    sales.line_count != 299
    or control.declared_bottles != 11058
    or control.declared_amount_local != 228647.04
    or sales.computed_bottles != control.declared_bottles
    or sales.computed_amount_local != control.declared_amount_local
