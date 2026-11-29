with products as (

    select *
    from {{ ref('stg_products') }}

),

final as (

    select
        product_id,
        product_name,
        category,
        brand,
        unit_cost,
        retail_price

    from products

)

select * from final