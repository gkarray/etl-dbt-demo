select
    order_id,
    cust_id as customer_id,
    order_date::date as order_date,
    status
from {{ source('raw_ecommerce', 'raw_orders') }}
