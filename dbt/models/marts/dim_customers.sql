select
    c.customer_unique_id,
    c.city,
    c.state,
    c.zip_code_prefix
from {{ ref('stg_customers') }} as c
left join {{ ref('stg_orders') }} as o on o.customer_id = c.customer_id
qualify row_number() over (
    partition by c.customer_unique_id
    order by o.purchased_at desc nulls last
) = 1