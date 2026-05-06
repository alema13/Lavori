select
    utente_id,
    nome,
    cognome,
    data_nascita,
    data_registrazione
from {{ ref("Utenti") }}