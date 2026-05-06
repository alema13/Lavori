select
    o.ordine_id,
    o.data_ordine,
    o.iniziato_il,
    o.finito_il,
    o.rinnovo_attivo,
    o.importo,
    o.metodo_nome,
    o.coupon_id,
    c.codice as coupon_codice,
    c.sconto as coupon_sconto,
    u.nome as utente_nome,
    u.cognome as utente_cognome,
    u.data_nascita,
    u.data_registrazione,
    p.nome as piano_nome,
    p.prezzo as piano_prezzo,
    p.durata as piano_durata
from {{ ref("Fct_ordini") }} o
left join {{ ref("Dim_utenti") }} u on o.utente_id = u.utente_id
left join {{ ref("Dim_piani") }} p on o.piano_id = p.piano_id
left join {{ ref("Dim_coupon") }} c on o.coupon_id = c.coupon_id