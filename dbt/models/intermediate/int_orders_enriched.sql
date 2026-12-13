with items as (
    select
        order_id,
        count(*)                      as items_count,
        sum(price)                    as items_revenue,
        sum(freight_value)            as freight_value
    from {{ ref('stg_order_items') }}
    group by order_id
),

payments as (
    select
        order_id,
        sum(payment_value)            as payment_value
    from {{ ref('stg_payments') }}
    group by order_id
),

reviews as (
    select
        order_id,
        avg(review_score)             as avg_review_score
    from {{ ref('stg_reviews') }}
    group by order_id
),

base as (
    select
        o.order_id,
        c.customer_unique_id,
        o.order_status,
        o.purchased_at,
        date(o.purchased_at)          as purchase_date,
        o.delivered_at,
        o.estimated_delivery_at,
        coalesce(i.items_count, 0)    as items_count,
        coalesce(i.items_revenue, 0)  as items_revenue,
        coalesce(i.freight_value, 0)  as freight_value,
        coalesce(p.payment_value, 0)  as payment_value,
        r.avg_review_score,
        date_diff(date(o.delivered_at), date(o.purchased_at), day)         as delivery_days,
        date_diff(date(o.delivered_at), date(o.estimated_delivery_at), day) as delivery_delay_days
    from {{ ref('stg_orders') }} as o
    left join {{ ref('stg_customers') }} as c on o.customer_id = c.customer_id
    left join items    as i on o.order_id = i.order_id
    left join payments as p on o.order_id = p.order_id
    left join reviews  as r on o.order_id = r.order_id
)

select
    *,
    delivery_delay_days > 0           as is_late
from base