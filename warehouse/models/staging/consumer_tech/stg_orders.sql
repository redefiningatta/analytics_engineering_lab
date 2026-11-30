with orders as (
    select * from {{ ref('raw_orders') }}
), 
final as (
    select
        CAST(order_id AS VARCHAR) AS order_id,
        CAST(customer_id AS VARCHAR) AS customer_id,
        CAST(order_date AS DATE) AS order_date,
        trim(sales_channel) AS sales_channel,
        LOWER(TRIM(order_status)) AS order_status

    from orders
)
select * from final