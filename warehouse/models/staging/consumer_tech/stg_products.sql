with products as (
    select * from {{ ref('raw_products') }}
), 

final as (
    select
        CAST(product_id AS VARCHAR) AS product_id,
        trim(product_name) AS product_name,
        trim(category) AS category,
        trim(brand) AS brand,
        CAST(unit_cost AS DECIMAL(10,2)) AS unit_cost,
        CAST(retail_price AS DECIMAL(10,2)) AS retail_price

    from products
)

select * from final