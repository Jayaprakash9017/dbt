{{
    config(
        materialized = 'table',
        tags = ['insurance'],
        database = 'HR',
        unique_key = 'employee_id',
        on_schema_change = 'append_new_columns'
    )
}}

with emp_cte as (
select 
EMPLOYEE_ID,
    FIRST_NAME,
    LAST_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPARTMENT_ID
 from {{ source('hr1', 'EMPLOYEES') }}
),
dept_cte as (
select 
DEPARTMENT_ID,
DEPARTMENT_NAME,
MANAGER_ID,
LOCATION_ID
 from {{ source('hr1', 'DEPARTMENTS') }} 
),
job_cte as (
  select 
JOB_ID,
JOB_TITLE,
MIN_SALARY,
MAX_SALARY
 from {{ source('hr1', 'JOBS') }}
)
select 
    e.EMPLOYEE_ID,
    e.FIRST_NAME,
    e.LAST_NAME,
    e.SALARY,
    d.DEPARTMENT_NAME,
    j.JOB_TITLE,
    j.MIN_SALARY,
    j.MAX_SALARY
    from emp_cte e
    left join dept_cte d on e.department_id = d.department_id
    left join job_cte j on e.job_id = j.job_id