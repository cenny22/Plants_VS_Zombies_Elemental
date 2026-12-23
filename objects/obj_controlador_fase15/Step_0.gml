#region STEP

if (!fase_vencida) {
    global.fase_iniciada = true;
    global.modo_esteira = true;
}

if (variable_global_exists("aviso_sois_timer") && global.aviso_sois_timer > 0) {
    global.aviso_sois_timer--;
}

if (aviso_horda_timer > 0) {
    aviso_horda_timer--;
}

// Gatilho Horda 2 após 50% das baixas da Horda 1
if (fase_etapa == 3) {
    var mortos_h1 = global.zumbis_mortos - zumbis_mortos_horda_inicio;
    if (mortos_h1 >= floor(qtd_horda1 * 0.5) && alarm[2] <= 0) {
        alarm[2] = tempo_fase;
    }
}

// Gatilho Horda 3 (final com Devorador) após 50% das baixas da Horda 2
if (fase_etapa == 5) {
    var mortos_h2 = global.zumbis_mortos - zumbis_mortos_horda_inicio;
    if (mortos_h2 >= floor(qtd_horda2 * 0.5) && alarm[2] <= 0) {
        alarm[2] = tempo_fase;
    }
}

if (global.fase_iniciada) {
    var alvo_progresso = 0;
    if (fase_etapa == 1) alvo_progresso = 0.10;
    else if (fase_etapa == 2 || fase_etapa == 3) alvo_progresso = 0.35;
    else if (fase_etapa == 4 || fase_etapa == 5) alvo_progresso = 0.70;
    else if (fase_etapa >= 6) alvo_progresso = 1.00;

    progresso_barra = lerp(progresso_barra, alvo_progresso, 0.02);
}

// Condição de vitória
if (fase_etapa == 7 && !fase_vencida) {
    if (!instance_exists(obj_zumbi_parent)) {
        fase_vencida = true;
        global.modo_esteira = false;
        global.fase_iniciada = false;

        if (!variable_global_exists("vitorias")) global.vitorias = 0;
        global.vitorias += 1;

        alarm[0] = -1;
        alarm[1] = -1;
        alarm[2] = -1;
		
        if (variable_global_exists("plantas_liberadas"))
        {
            ds_map_replace(global.plantas_liberadas, "veudenoiva", true);
        }

        room_goto(Room_fases_planta);
    }
}

#endregion
