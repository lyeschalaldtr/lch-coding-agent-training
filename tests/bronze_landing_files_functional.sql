with expected as (
    select
        column1::varchar as model_name,
        column2::varchar as source_filename,
        column3::number as expected_rows
    from
        values
        ('bronze_fr_sales', 'ventes_2025-01_v1.csv', 223),
        ('bronze_fr_sales', 'ventes_2025-02_v1.csv', 177),
        ('bronze_fr_sales', 'ventes_2025-03_v1.csv', 333),
        ('bronze_fr_sales', 'ventes_2025-04_v1.csv', 126),
        ('bronze_fr_sales', 'ventes_2025-05_v1.csv', 225),
        ('bronze_fr_sales', 'ventes_2025-06_v1.csv', 316),
        ('bronze_fr_sales', 'ventes_2025-07_v1.csv', 348),
        ('bronze_fr_sales', 'ventes_2025-08_v1.csv', 338),
        ('bronze_fr_sales', 'ventes_2025-09_v1.csv', 323),
        ('bronze_fr_sales', 'ventes_2025-10_v1.csv', 126),
        ('bronze_fr_sales', 'ventes_2025-11_v1.csv', 150),
        ('bronze_fr_sales', 'ventes_2025-11_v2.csv', 147),
        ('bronze_fr_sales', 'ventes_2025-12_v1.csv', 291),
        ('bronze_fr_sales', 'ventes_2026-01_v1.csv', 303),
        ('bronze_fr_sales', 'ventes_2026-02_v1.csv', 259),
        ('bronze_fr_sales', 'ventes_2026-03_v1.csv', 224),
        ('bronze_fr_sales', 'ventes_2026-04_v1.csv', 236),
        ('bronze_fr_sales', 'ventes_2026-05_v1.csv', 122),
        ('bronze_fr_sales', 'ventes_2026-06_v1.csv', 232),
        ('bronze_uk_control', 'control_202501.csv', 1),
        ('bronze_uk_control', 'control_202502.csv', 1),
        ('bronze_uk_control', 'control_202503.csv', 1),
        ('bronze_uk_control', 'control_202504.csv', 1),
        ('bronze_uk_control', 'control_202505.csv', 1),
        ('bronze_uk_control', 'control_202506.csv', 1),
        ('bronze_uk_control', 'control_202507.csv', 1),
        ('bronze_uk_control', 'control_202508.csv', 1),
        ('bronze_uk_control', 'control_202509.csv', 1),
        ('bronze_uk_control', 'control_202510.csv', 1),
        ('bronze_uk_control', 'control_202511.csv', 1),
        ('bronze_uk_control', 'control_202512.csv', 1),
        ('bronze_uk_control', 'control_202601.csv', 1),
        ('bronze_uk_control', 'control_202602.csv', 1),
        ('bronze_uk_control', 'control_202603.csv', 1),
        ('bronze_uk_control', 'control_202604.csv', 1),
        ('bronze_uk_control', 'control_202605.csv', 1),
        ('bronze_uk_control', 'control_202606.csv', 1),
        ('bronze_uk_sales', 'sales_202501.csv', 302),
        ('bronze_uk_sales', 'sales_202502.csv', 284),
        ('bronze_uk_sales', 'sales_202503.csv', 279),
        ('bronze_uk_sales', 'sales_202504.csv', 164),
        ('bronze_uk_sales', 'sales_202505.csv', 310),
        ('bronze_uk_sales', 'sales_202506.csv', 327),
        ('bronze_uk_sales', 'sales_202507.csv', 266),
        ('bronze_uk_sales', 'sales_202508.csv', 329),
        ('bronze_uk_sales', 'sales_202509.csv', 161),
        ('bronze_uk_sales', 'sales_202510.csv', 308),
        ('bronze_uk_sales', 'sales_202511.csv', 286),
        ('bronze_uk_sales', 'sales_202512.csv', 346),
        ('bronze_uk_sales', 'sales_202601.csv', 141),
        ('bronze_uk_sales', 'sales_202602.csv', 158),
        ('bronze_uk_sales', 'sales_202603.csv', 141),
        ('bronze_uk_sales', 'sales_202604.csv', 198),
        ('bronze_uk_sales', 'sales_202605.csv', 192),
        ('bronze_uk_sales', 'sales_202606.csv', 254),
        ('bronze_us_sales', 'SELLOUT_01_2025.csv', 182),
        ('bronze_us_control', 'SELLOUT_01_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_01_2026.csv', 185),
        ('bronze_us_control', 'SELLOUT_01_2026.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_02_2025.csv', 182),
        ('bronze_us_control', 'SELLOUT_02_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_02_2026.csv', 285),
        ('bronze_us_control', 'SELLOUT_02_2026.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_03_2025.csv', 295),
        ('bronze_us_control', 'SELLOUT_03_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_03_2026.csv', 298),
        ('bronze_us_control', 'SELLOUT_03_2026.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_04_2025.csv', 125),
        ('bronze_us_control', 'SELLOUT_04_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_04_2026.csv', 323),
        ('bronze_us_control', 'SELLOUT_04_2026.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_05_2025.csv', 144),
        ('bronze_us_control', 'SELLOUT_05_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_05_2026.csv', 194),
        ('bronze_us_control', 'SELLOUT_05_2026.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_06_2025.csv', 234),
        ('bronze_us_control', 'SELLOUT_06_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_06_2026.csv', 190),
        ('bronze_us_control', 'SELLOUT_06_2026.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_07_2025.csv', 141),
        ('bronze_us_control', 'SELLOUT_07_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_08_2025.csv', 199),
        ('bronze_us_control', 'SELLOUT_08_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_09_2025.csv', 181),
        ('bronze_us_control', 'SELLOUT_09_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_10_2025.csv', 321),
        ('bronze_us_control', 'SELLOUT_10_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_11_2025.csv', 159),
        ('bronze_us_control', 'SELLOUT_11_2025.ctl', 1),
        ('bronze_us_sales', 'SELLOUT_12_2025.csv', 214),
        ('bronze_us_control', 'SELLOUT_12_2025.ctl', 1),
        ('bronze_ref_distributor_sku_mapping', 'distributor_sku_mapping.csv', 27),
        ('bronze_ref_distributors', 'distributors.csv', 3),
        ('bronze_ref_fx_monthly_rates', 'fx_monthly_rates.csv', 72),
        ('bronze_ref_sku_master', 'sku_master_2025-01.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-02.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-03.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-04.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-05.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-06.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-07.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-08.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-09.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-10.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-11.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2025-12.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2026-01.csv', 15),
        ('bronze_ref_sku_master', 'sku_master_2026-02.csv', 16),
        ('bronze_ref_sku_master', 'sku_master_2026-03.csv', 16),
        ('bronze_ref_sku_master', 'sku_master_2026-04.csv', 16),
        ('bronze_ref_sku_master', 'sku_master_2026-05.csv', 16),
        ('bronze_ref_sku_master', 'sku_master_2026-06.csv', 16)
),

actual as (
    select
        source_filename,
        'bronze_fr_sales' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_fr_sales') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_uk_sales' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_uk_sales') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_uk_control' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_uk_control') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_us_sales' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_us_sales') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_us_control' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_us_control') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_ref_distributors' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_ref_distributors') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_ref_distributor_sku_mapping' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_ref_distributor_sku_mapping') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_ref_fx_monthly_rates' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_ref_fx_monthly_rates') }}
    group by source_filename
    union all
    select
        source_filename,
        'bronze_ref_sku_master' as model_name,
        count(*) as actual_rows
    from {{ ref('bronze_ref_sku_master') }}
    group by source_filename
),

expected_witnesses as (
    select
        column1::varchar as model_name,
        column2::varchar as source_filename
    from
        values
        ('bronze_fr_sales', 'ventes_2025-01_v1.csv'),
        ('bronze_uk_control', 'control_202501.csv'),
        ('bronze_uk_sales', 'sales_202501.csv'),
        ('bronze_us_control', 'SELLOUT_01_2025.ctl'),
        ('bronze_us_sales', 'SELLOUT_01_2025.csv'),
        ('bronze_ref_distributors', 'distributors.csv'),
        ('bronze_ref_distributor_sku_mapping', 'distributor_sku_mapping.csv'),
        ('bronze_ref_fx_monthly_rates', 'fx_monthly_rates.csv'),
        ('bronze_ref_sku_master', 'sku_master_2025-01.csv')
),

actual_witnesses as (
    select
        'bronze_fr_sales' as model_name,
        source_filename
    from {{ ref('bronze_fr_sales') }}
    where
        source_filename = 'ventes_2025-01_v1.csv'
        and date_vente = '01/01/2025'
        and code_produit = 'RHU-02'
        and libelle = 'Rhum Ambré Aurore Caraïbes 70 cl'
        and quantite = '8'
        and prix_unitaire = '22,90'
        and montant_ht = '183,20'
        and client = 'Comptoir des Vignes'
    union all
    select
        'bronze_uk_control' as model_name,
        source_filename
    from {{ ref('bronze_uk_control') }}
    where
        source_filename = 'control_202501.csv'
        and total_bottles = '11058'
        and total_net_value_gbp = '228647.04'
    union all
    select
        'bronze_uk_sales' as model_name,
        source_filename
    from {{ ref('bronze_uk_sales') }}
    where
        source_filename = 'sales_202501.csv'
        and invoice_line_id = 'NB-2501-00001'
        and invoice_date = '2025-01-01'
        and product_code = 'NB-20412'
        and product_description = 'Aurore Signature Gin 1L'
        and case_quantity = '1'
        and pack_size = '6'
        and net_value_gbp = '117.12'
    union all
    select
        'bronze_us_control' as model_name,
        source_filename
    from {{ ref('bronze_us_control') }}
    where
        source_filename = 'SELLOUT_01_2025.ctl'
        and bottles = '3086'
        and amount = '92956.85'
    union all
    select
        'bronze_us_sales' as model_name,
        source_filename
    from {{ ref('bronze_us_sales') }}
    where
        source_filename = 'SELLOUT_01_2025.csv'
        and txn_date = '01/01/2025'
        and item_number = '730105'
        and item_description = 'AURORE AMBER RUM 750ML'
        and transaction_type = 'SALE'
        and quantity = '19'
        and ext_price_usd = '$499.51'
    union all
    select
        'bronze_ref_distributors' as model_name,
        source_filename
    from {{ ref('bronze_ref_distributors') }}
    where
        source_filename = 'distributors.csv'
        and distributor_id = 'FR'
        and distributor_name = 'Cave & Comptoir'
        and country = 'FR'
        and currency = 'EUR'
    union all
    select
        'bronze_ref_distributor_sku_mapping' as model_name,
        source_filename
    from {{ ref('bronze_ref_distributor_sku_mapping') }}
    where
        source_filename = 'distributor_sku_mapping.csv'
        and distributor_id = 'FR'
        and distributor_product_code = 'GIN-01'
        and sku = 'AUR-GIN-70'
        and valid_from = '2024-01-01'
        and valid_to = '2026-01-31'
    union all
    select
        'bronze_ref_fx_monthly_rates' as model_name,
        source_filename
    from {{ ref('bronze_ref_fx_monthly_rates') }}
    where
        source_filename = 'fx_monthly_rates.csv'
        and month = '2025-01'
        and currency = 'EUR'
        and rate_per_eur = '1.0000'
    union all
    select
        'bronze_ref_sku_master' as model_name,
        source_filename
    from {{ ref('bronze_ref_sku_master') }}
    where
        source_filename = 'sku_master_2025-01.csv'
        and sku = 'AUR-GIN-70'
        and brand = 'Aurore'
        and category = 'gin'
        and bottle_ml = '700'
        and abv = '40.0'
        and launch_date = '2019-03-01'
),

witness_differences as (
    select
        1 as expected_rows,
        count(actual_witnesses.model_name) as actual_rows,
        expected_witnesses.model_name,
        expected_witnesses.source_filename
    from expected_witnesses
    left join actual_witnesses
        on
            expected_witnesses.model_name = actual_witnesses.model_name
            and expected_witnesses.source_filename = actual_witnesses.source_filename
    group by expected_witnesses.model_name, expected_witnesses.source_filename
    having count(actual_witnesses.model_name) <> 1
),

differences as (
    select
        expected.expected_rows,
        actual.actual_rows,
        coalesce(expected.model_name, actual.model_name) as model_name,
        coalesce(expected.source_filename, actual.source_filename) as source_filename
    from expected
    full outer join actual
        on
            expected.model_name = actual.model_name
            and expected.source_filename = actual.source_filename
)

select *
from differences
where
    expected_rows is null
    or actual_rows is null
    or expected_rows <> actual_rows
union all
select *
from witness_differences
