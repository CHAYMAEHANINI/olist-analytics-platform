-- Olist reviews contain duplicate rows: keep the latest per (review_id, order_id)
select
    {{ dbt_utils.generate_surrogate_key(['review_id', 'order_id']) }} as review_key,
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date              as review_created_at,
    review_answer_timestamp           as review_answered_at
from {{ source('olist', 'order_reviews') }}
qualify row_number() over (
    partition by review_id, order_id
    order by review_answer_timestamp desc
) = 1