{% macro generate_schema_name(custom_schema_name, node) -%}
    {#- prod: write to the real datasets (staging, marts). Any other target: everything goes to the target dataset (dev). -#}
    {%- if target.name == 'prod' and custom_schema_name is not none -%}
        {{ custom_schema_name | trim }}
    {%- else -%}
        {{ target.schema }}
    {%- endif -%}
{%- endmacro %}