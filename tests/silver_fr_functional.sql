-- #34 functional check on ventes_2025-01_v1.csv: 222 dated transactions,
-- and a TOTAL footer declaring 2 701 bottles and 72 452,30 EUR.
with sales as (
    select count(*) as transaction_count
    from {{ ref('silver_fr_sales') }}
    where source_filename = 'ventes_2025-01_v1.csv'
),

control as (
    select
        count(*) as control_count,
        max(declared_bottles) as declared_bottles,
        max(declared_amount_local) as declared_amount_local
    from {{ ref('silver_fr_control') }}
    where source_filename = 'ventes_2025-01_v1.csv'
)

select
    sales.transaction_count,
    control.control_count,
    control.declared_bottles,
    control.declared_amount_local
from sales
cross join control
where
    sales.transaction_count != 222
    or control.control_count != 1
    or control.declared_bottles != 2701
    or control.declared_amount_local != 72452.30
