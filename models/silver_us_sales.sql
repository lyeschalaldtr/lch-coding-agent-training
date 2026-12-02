-- Every US source line is kept, repeated lines included. RET lines keep positive
-- values here; transaction_type tells a return from a sale for the business rules.
select
    item_number as distributor_product_code,
    item_description as product_label,
    transaction_type,
    source_filename,
    quantity::number(38, 0) as quantity,
    -- US amounts: a $ sign, commas grouping thousands, a dot for decimals.
    replace(replace(ext_price_usd, '$', ''), ',', '')::number(18, 2) as amount_local,
    to_date(txn_date, 'MM/DD/YYYY') as sale_date
from {{ ref('bronze_us_sales') }}
