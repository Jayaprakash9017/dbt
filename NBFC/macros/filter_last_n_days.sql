
{% macro filter_last_n_days(date_column, number_of_days) %}

    {{ date_column }} >= DATEADD(
        DAY,
        -{{ number_of_days }},
        CURRENT_DATE()
    )

{% endmacro %}
