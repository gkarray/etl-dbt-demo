with orders as (
    select * from {{ ref('fct_orders') }}
),

customers as (
    select customer_id, country from {{ ref('stg_customers') }}
)

select
    o.order_date,
    c.country,
    count(*) as order_count,
    sum(o.total_amount_usd) as gross_revenue_usd
from orders o
left join customers c
    on o.customer_id = c.customer_id
group by o.order_date, c.country
