-- A UK file can repeat the same invoice_line_id: keep one row per id and file.
-- Rows with identical values but different ids are distinct sales and are kept.
with deduplicated as (
    select
        invoice_line_id,
        invoice_date,
        product_code,
        product_description,
        case_quantity,
        pack_size,
        net_value_gbp,
        source_filename
    from {{ ref('bronze_uk_sales') }}
    qualify
        row_number() over (
            partition by source_filename, invoice_line_id
            order by invoice_date, product_code, case_quantity, net_value_gbp
        ) = 1
),

typed as (
    select
        invoice_line_id,
        product_code as distributor_product_code,
        product_description as product_label,
        source_filename,
        case_quantity::number(38, 0) as case_quantity,
        pack_size::number(38, 0) as pack_size,
        net_value_gbp::number(18, 2) as net_amount_local,
        to_date(invoice_date, 'YYYY-MM-DD') as sale_date,
        (case_quantity::number(38, 0) * pack_size::number(38, 0))::number(38, 0) as bottles
    from deduplicated
)

select
    invoice_line_id,
    distributor_product_code,
    product_label,
    source_filename,
    sale_date,
    case_quantity,
    pack_size,
    bottles,
    net_amount_local
from typed
