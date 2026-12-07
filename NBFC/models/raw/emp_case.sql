{{
    config(
        materialized = 'table',
        tags = ['insurance'],
        database = 'HR',
        unique_key = 'employee_id',
        on_schema_change = 'append_new_columns'
    )
}}

select 
EMPLOYEE_ID,
    FIRST_NAME,
    LAST_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
case when SALARY < 5000 then 'Low'
     when SALARY between 5000 and 10000 then 'Medium'
     else 'High' end as EMPLOYEE_CATEGORY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPARTMENT_ID
 from {{ source('hr1', 'EMPLOYEES') }}
