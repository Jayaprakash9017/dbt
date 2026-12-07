{{
    config(
        materialized = 'table',
        database = 'HR',
        )
}}

select
    EMPLOYEE_ID,
    FIRST_NAME,
    LAST_NAME,
    DEPARTMENT_ID,
    SALARY,
    UPDATED_AT
 from {{ source('hr1', 'EMPLOYEES_inc') }}

 where {{ filter_last_n_days('UPDATED_AT', 30) }}

