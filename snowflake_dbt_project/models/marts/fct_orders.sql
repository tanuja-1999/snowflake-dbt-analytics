select
    o.order_id,
    o.order_date,
    o.amount,
    c.customer_id,
    c.full_name,
    c.city,
    c.country
from {{ ref('stg_orders') }} o
left join {{ ref('dim_customers') }} c
on o.customer_id = c.customer_id