select
    o.ordine_id,
    o.utente_id,
    o.piano_id,
    o.coupon_id,
    m.metodo_nome,
    o.data_ordine,
    a.iniziato_il,
    a.finito_il,
    r.rinnovo_attivo,
    t.importo
from {{ ref("Ordini") }} o
left join {{ ref("Metodi") }} m on o.metodo_id = m.metodo_id
left join {{ ref("Abbonamenti") }} a on o.ordine_id = a.ordine_id
left join {{ ref("Transazioni") }} t on o.ordine_id = t.ordine_id
left join {{ ref("Rinnovi") }} r on o.ordine_id = r.ordine_id