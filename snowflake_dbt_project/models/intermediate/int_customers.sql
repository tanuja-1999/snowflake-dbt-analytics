select customer_id,
        {{ format_name('first_name', 'last_name') }} as full_name,
        city,
        country
        from {{ref('stg_customers')}}