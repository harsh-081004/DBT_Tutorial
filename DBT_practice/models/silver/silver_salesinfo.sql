WITH sales AS (
    SELECT 
        sales_id,
        product_sk,
        customer_sk,
        gross_amount,
        {{multiply('unit_price', 'quantity')}} as calculated_gross_amount,
        payment_method
    FROM 
        {{ ref('bronze_sales') }}
),
bronze_products AS (
    SELECT 
        product_sk, 
        category
    FROM 
        {{ ref('bronze_product') }}
),
customer AS (
    SELECT 
        customer_sk, 
        gender
    FROM 
        {{ ref('bronze_customer') }}
),
joined_query AS (
    SELECT 
        s.sales_id,
        p.category,
        c.gender,
        s.gross_amount,
        s.calculated_gross_amount,
        s.payment_method
    FROM 
        sales s
    JOIN 
        bronze_products p ON s.product_sk = p.product_sk
    JOIN 
        customer c ON s.customer_sk = c.customer_sk 
)

SELECT 
    category,
    gender,
    SUM(gross_amount) as total_sales
FROM
    joined_query
GROUP BY
    category,
    gender  
ORDER BY
    total_sales DESC