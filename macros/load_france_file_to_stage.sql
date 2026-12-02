{% macro load_landing_files_to_stage() %}
    {% set stage_name = target.database ~ '.' ~ target.schema ~ '.landing' %}
    {% set project_dir = invocation_args_dict.get('project_dir', '.') %}

    {% set create_stage_sql %}
        create stage if not exists {{ stage_name }}
    {% endset %}
    {% do run_query(create_stage_sql) %}

    {% set file_formats = [
        {'name': 'ff_france_csv', 'type': 'csv', 'delimiter': ';'},
        {'name': 'ff_uk_sales_csv', 'type': 'csv', 'delimiter': ','},
        {'name': 'ff_uk_control_csv', 'type': 'csv', 'delimiter': ','},
        {'name': 'ff_us_sales_csv', 'type': 'csv', 'delimiter': ','},
        {'name': 'ff_us_control_json', 'type': 'json'},
        {'name': 'ff_reference_csv', 'type': 'csv', 'delimiter': ','}
    ] %}

    {% for file_format in file_formats %}
        {% set create_file_format_sql %}
            create or replace file format {{ target.database }}.{{ target.schema }}.{{ file_format.name }}
                type = {{ file_format.type }}
                {% if file_format.type == 'csv' %}
                    field_delimiter = '{{ file_format.delimiter }}'
                    skip_header = 1
                    field_optionally_enclosed_by = '"'
                    empty_field_as_null = false
                    trim_space = false
                    skip_byte_order_mark = true
                {% endif %}
        {% endset %}
        {% do run_query(create_file_format_sql) %}
    {% endfor %}

    {% for family in ['dist_fr', 'dist_uk', 'dist_us', 'reference'] %}
        {% set local_file_path = project_dir ~ '/data/landing/' ~ family ~ '/*' %}
        {% set local_file_path = local_file_path | replace('\\', '/') %}
        {% set local_file_uri = 'file://' ~ local_file_path %}
        {% set put_files_sql %}
            put '{{ local_file_uri }}' @{{ stage_name }}
                auto_compress = false
                overwrite = true
        {% endset %}
        {% do run_query(put_files_sql) %}
    {% endfor %}
{% endmacro %}

{% macro load_france_file_to_stage() %}
    {% do load_landing_files_to_stage() %}
{% endmacro %}