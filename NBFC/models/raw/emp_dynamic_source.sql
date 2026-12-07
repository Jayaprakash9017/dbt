{{
    config(
        materialized = 'table',
        database = 'HR',
        tags = ['insurance']
    )
}}

{{ select_source_table('hr1', 'LOCATIONS') }}