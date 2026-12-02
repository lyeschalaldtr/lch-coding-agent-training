{#- Parse a French-formatted number: spaces group thousands, a comma marks decimals. -#}
{% macro parse_fr_decimal(column_name, scale=2) -%}
    replace(regexp_replace({{ column_name }}, '\\s', ''), ',', '.')::number(18, {{ scale }})
{%- endmacro %}
