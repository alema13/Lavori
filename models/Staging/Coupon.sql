select id as coupon_id, codice, sconto
from {{ source("raw", "coupon") }}