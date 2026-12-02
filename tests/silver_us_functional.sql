-- #41 functional check: every source line is kept, and SALE minus RET gives the
-- declared totals for SELLOUT_01_2025 (3 086 / 92 956,85) and SELLOUT_02_2025 (3 232 / 91 370,39).
with expected as (
    select
        column1::varchar as sales_filename,
        column2::varchar as control_filename,
        column3::number as source_lines,
        column4::number as declared_bottles,
        column5::number(18, 2) as declared_amount_local
    from
        values
        ('SELLOUT_01_2025.csv', 'SELLOUT_01_2025.ctl', 182, 3086, 92956.85),
        ('SELLOUT_02_2025.csv', 'SELLOUT_02_2025.ctl', 182, 3232, 91370.39)
),

sales as (
    select
        source_filename,
        count(*) as line_count,
        sum(iff(transaction_type = 'RET', -quantity, quantity)) as net_bottles,
        sum(iff(transaction_type = 'RET', -amount_local, amount_local)) as net_amount_local
    from {{ ref('silver_us_sales') }}
    group by source_filename
)

select
    expected.sales_filename,
    sales.line_count,
    sales.net_bottles,
    sales.net_amount_local,
    control.declared_bottles,
    control.declared_amount_local
from expected
left join sales
    on expected.sales_filename = sales.source_filename
left join {{ ref('silver_us_control') }} as control
    on expected.control_filename = control.source_filename
where
    sales.line_count is distinct from expected.source_lines
    or control.declared_bottles is distinct from expected.declared_bottles
    or control.declared_amount_local is distinct from expected.declared_amount_local
    or sales.net_bottles is distinct from control.declared_bottles
    or sales.net_amount_local is distinct from control.declared_amount_local
