select customer_id,
       first_name,
       last_name,
       city,
       country
       from {{source('raw_data', 'customers')}}