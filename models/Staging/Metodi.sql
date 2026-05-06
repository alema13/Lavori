select
    id as metodo_id,
    nome as metodo_nome
from {{ source("raw", "metodi") }}