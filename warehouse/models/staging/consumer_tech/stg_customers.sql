with customers as (
    select * from {{ ref('raw_customers') }}
), 
final as (
    select
        CAST(customer_id AS VARCHAR) AS customer_id,
        CAST(signup_date AS DATE) AS signup_date,
        UPPER(TRIM(country)) AS country,
        TRIM(region) AS region,
        TRIM(acquisition_channel) AS acquisition_channel,
        TRIM(customer_segment) AS customer_segment

    from customers
)

select * from final