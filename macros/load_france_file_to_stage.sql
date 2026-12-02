{% macro load_france_file_to_stage() %}
    {% set stage_name = target.database ~ '.' ~ target.schema ~ '.FRANCE_LANDING' %}
    {% set file_format_name = target.database ~ '.' ~ target.schema ~ '.FF_FRANCE_CSV' %}
    {% set project_dir = invocation_args_dict.get('project_dir', '.') %}
    {% set local_file_path = project_dir ~ '/data/landing/dist_fr/ventes_2025-01_v1.csv' %}
    {% set local_file_path = local_file_path | replace('\\', '/') %}
    {% set local_file_uri = 'file://' ~ local_file_path %}

    {% set create_stage_sql %}
        create stage if not exists {{ stage_name }}
    {% endset %}
    {% do run_query(create_stage_sql) %}

    {% set create_file_format_sql %}
        create or replace file format {{ file_format_name }}
            type = csv
            field_delimiter = ';'
            skip_header = 1
            field_optionally_enclosed_by = '"'
            empty_field_as_null = false
            trim_space = false
    {% endset %}
    {% do run_query(create_file_format_sql) %}

    {% set put_file_sql %}
        put '{{ local_file_uri }}' @{{ stage_name }}
            auto_compress = false
            overwrite = true
    {% endset %}
    {% do run_query(put_file_sql) %}
{% endmacro %}