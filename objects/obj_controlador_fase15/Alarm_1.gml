// ALARM 1 — Intermediários
if (global.fase_iniciada && fase_etapa < 7) {
    if (fase_etapa == 1 || fase_etapa == 3 || fase_etapa == 5) {
        var tipo_interm = zumbis_intermediarios[irandom(array_length(zumbis_intermediarios) - 1)];
        spawn_zumbi_fase15(tipo_interm);
    }
    alarm[1] = room_speed * irandom_range(10, 14);
}
