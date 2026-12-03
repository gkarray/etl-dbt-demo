with payments as (
    select
        order_id,
        count(*) as payment_count,
        sum(amount_usd) as total_amount_usd,
        min(paid_at) as first_paid_at
    from {{ ref('stg_payments') }}
    group by order_id
)

select
    order_id,
    payment_count,
    total_amount_usd,
    first_paid_at
from payments
