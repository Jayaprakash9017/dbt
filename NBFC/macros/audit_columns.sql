
{% macro add_audit_columns() %}

    CURRENT_TIMESTAMP() AS DBT_CREATED_AT,
    CURRENT_TIMESTAMP() AS DBT_UPDATED_AT

{% endmacro %}
