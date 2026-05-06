select
    id as transazione_id,
    id_ordine as ordine_id,
    coalesce(importo, 0) as importo
from {{ source("raw", "transazioni") }}