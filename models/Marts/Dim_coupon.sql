select
    coupon_id,
    codice,
    sconto
from {{ ref("Coupon") }}