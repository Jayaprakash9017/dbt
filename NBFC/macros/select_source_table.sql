{% macro select_source_table(source_name, table_name) %}

    SELECT *
    FROM {{ source(source_name, table_name) }}

{% endmacro %}