select id as piano_id, nome, prezzo, durata
from {{ source("raw", "piani") }}