select
    id as rinnovo_id,
    id_ordine as ordine_id,
    attivo as rinnovo_attivo
from {{ source("raw", "rinnovi") }}