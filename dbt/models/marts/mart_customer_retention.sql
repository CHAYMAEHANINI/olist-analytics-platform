--Q3: repeat buyers
with customers as (
    select
        customer_unique_id,
        min(date_trunc(date(purchased_at), month)) as cohort_month,
        count(*)                                   as orders_count
    from {{ ref('int_customer_orders') }}
    group by customer_unique_id
)

select
    cohort_month,
    count(*)                                          as customers,
    countif(orders_count > 1)                         as repeat_customers,
    safe_divide(countif(orders_count > 1), count(*))  as repeat_rate
from customers
group by cohort_month