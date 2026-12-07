{% macro employee_category(salary) %}

    CASE
        WHEN {{ salary }} < 50000 THEN 'Low'
        WHEN {{ salary }} BETWEEN 50000 AND 69999 THEN 'Medium'
        ELSE 'High'
    END

{% endmacro %}