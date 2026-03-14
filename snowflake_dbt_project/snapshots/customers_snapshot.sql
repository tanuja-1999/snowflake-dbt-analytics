{%snapshot customers_snapshot%}
{{
    config(
        target_schema='DBT_DEV',
        unique_key='customer_id',
        strategy='check',
        check_cols=['city', 'country']
    )
}}
select *
from {{ref('stg_customers')}}
{%endsnapshot%}