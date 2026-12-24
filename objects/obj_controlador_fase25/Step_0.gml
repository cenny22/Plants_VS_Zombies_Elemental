#region STEP

if (global.aviso_sois_timer > 0)
{
    global.aviso_sois_timer--;
}

if (aviso_horda_timer > 0)
{
    aviso_horda_timer--;
}

// ============================================================
// 1. INICIO DA FASE (Zumbi inicial antes da 1a horda)
// ============================================================
if (global.fase_iniciada == true && fase_etapa == 0)
{
    fase_etapa = 1;
    alarm[0] = room_speed * 3; // Primeiro sol

    // Gera o zumbi inicial logo no inicio, antes da 1a horda
    if (array_length(zumbi_inicial) > 0) {
        script_execute(scr_spawn_zumbi_tipo, zumbi_inicial);
    }

    // Agenda a 1a horda (bandeira 1)
    alarm[2] = tempo_fase;

    // Revezamento de zumbi_inicial antes da 1a horda
    alarm[5] = tempo_revezamento_inicial;

    // zumbis_intermediarios só entram apos a 1a horda
    alarm[1] = -1;
}

// ============================================================
// 2. GATILHO DAS HORDAS 2 E 3 (Quando 50% dos mortos forem atingidos)
// ============================================================

// Gatilho Horda 2
if (fase_etapa == 3)
{
    var mortos_na_horda1 = global.zumbis_mortos - zumbis_mortos_horda_inicio;
    if (mortos_na_horda1 >= floor(qtd_horda1 * 0.5) && alarm[2] <= 0)
    {
        alarm[2] = tempo_fase;
    }
}

// Gatilho Horda 3
if (fase_etapa == 5)
{
    var mortos_na_horda2 = global.zumbis_mortos - zumbis_mortos_horda_inicio;
    if (mortos_na_horda2 >= floor(qtd_horda2 * 0.5) && alarm[2] <= 0)
    {
        alarm[2] = tempo_fase;
    }
}

// ============================================================
// 3. ANIMACAO SUAVE DA BARRA DE PROGRESSO
// ============================================================
if (global.fase_iniciada)
{
    var alvo_progresso = 0;

    if (fase_etapa == 1) alvo_progresso = 0.1;
    else if (fase_etapa == 2 || fase_etapa == 3) alvo_progresso = 0.35;
    else if (fase_etapa == 4 || fase_etapa == 5) alvo_progresso = 0.70;
    else if (fase_etapa >= 6) alvo_progresso = 1.00;

    progresso_barra = lerp(progresso_barra, alvo_progresso, 0.02);
}

// ============================================================
// 4. CONDIÇÃO DE VITÓRIA (MÁXIMO 1 VITÓRIA POR FASE)
// ============================================================
if (fase_etapa == 7 && !fase_vencida)
{
    if (!instance_exists(obj_zumbi_parent))
    {
        fase_vencida = true;
        if (!variable_global_exists("vitorias")) global.vitorias = 0;
        if (!variable_global_exists("fases_concluidas") || !ds_exists(global.fases_concluidas, ds_type_map))
        {
            global.fases_concluidas = ds_map_create();
        }

        // Identificador único da fase atual (usa o nome da room atual)
        var chave_fase = room_get_name(room);

        if (!ds_map_exists(global.fases_concluidas, chave_fase) || !ds_map_find_value(global.fases_concluidas, chave_fase))
        {
            ds_map_replace(global.fases_concluidas, chave_fase, true);
            global.vitorias += 1;
        }

        alarm[0] = -1;
        alarm[1] = -1;
        alarm[2] = -1;
        global.fase_iniciada = false;
		
        if (variable_global_exists("plantas_liberadas"))
        {
          
	        ds_map_replace(global.plantas_liberadas, "disparervilha", 0);
	        ds_map_replace(global.plantas_liberadas, "girassol", 1);
	        ds_map_replace(global.plantas_liberadas, "noz", 0);
	        ds_map_replace(global.plantas_liberadas, "ervaespinho", 0);
            ds_map_replace(global.plantas_liberadas, "batatamina", 0);
		    ds_map_replace(global.plantas_liberadas, "esparabalde", 0);
			ds_map_replace(global.plantas_liberadas, "repelecao", 0);
            ds_map_replace(global.plantas_liberadas, "duplervilha", 0);
            ds_map_replace(global.plantas_liberadas, "covaceps", 0);
            ds_map_replace(global.plantas_liberadas, "veudenoiva", 0);
            ds_map_replace(global.plantas_liberadas, "broto", 0);
            ds_map_replace(global.plantas_liberadas, "morcegarrador", 0);
            ds_map_replace(global.plantas_liberadas, "enroscacovas", 0);
            ds_map_replace(global.plantas_liberadas, "triplervilha", 0);
			ds_map_replace(global.plantas_liberadas, "espinhoguiado", true);
        }

        room_goto(Room_fases_planta);
    }
}

#endregion
