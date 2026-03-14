select
    customer_id,
    full_name,
    city,
    country
from {{ ref('int_customers') }}