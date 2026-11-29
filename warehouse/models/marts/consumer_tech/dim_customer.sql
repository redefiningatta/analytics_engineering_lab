with customers as (
    select
        *
    from
        {{ ref('stg_customers') }}
), 

final as (
    select
        customer_id,
        signup_date,
        country,
        region,
        acquisition_channel,
        customer_segment

    from customers
)

select * from final