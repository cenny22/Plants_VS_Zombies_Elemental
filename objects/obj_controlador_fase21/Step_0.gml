#region STEP

if (variable_global_exists("aviso_sois_timer") && global.aviso_sois_timer > 0)
{
    global.aviso_sois_timer--;
}

if (aviso_horda_timer > 0)
{
    aviso_horda_timer--;
}

// ============================================================
// 0. ESPERA 10s SEM NADA QUANDO A FASE INICIA -> 5 ESPANTALHOS
// ============================================================
if (global.fase_iniciada == true && !intro_espantalhos_agendada && !intro_espantalhos_concluida)
{
    intro_espantalhos_agendada = true;
    alarm[6] = room_speed * 10; // 10 segundos sem vir nada
}

// Aguarda todos os 5 espantalhos iniciais morrerem para iniciar o sistema padrão
if (fase_etapa == -1 && intro_espantalhos_ativa)
{
    if (!instance_exists(obj_zumbi_espantalho))
    {
        intro_espantalhos_ativa = false;
        intro_espantalhos_concluida = true;
        fase_etapa = 0; // Libera o bloco 1 abaixo para iniciar o sistema padrão
    }
}

// ============================================================
// 1. INICIO DO SISTEMA PADRAO (APOS OS 5 ESPANTALHOS MORREREM)
// ============================================================
if (global.fase_iniciada == true && intro_espantalhos_concluida && fase_etapa == 0)
{
    fase_etapa = 1;
    alarm[0] = room_speed * 3; // Primeiro sol

    // Gera o zumbi inicial logo no inicio do sistema padrão, antes da 1a horda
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
// 4. CONDICAO DE VITORIA
// ============================================================
if (fase_etapa == 7 && !fase_vencida)
{
    if (!instance_exists(obj_zumbi_parent))
    {
        fase_vencida = true;
        if (!variable_global_exists("vitorias")) global.vitorias = 0;

        global.vitorias += 1;

        alarm[0] = -1;
        alarm[1] = -1;
        alarm[2] = -1;
        alarm[4] = -1;
        alarm[5] = -1;
        alarm[6] = -1;
        global.fase_iniciada = false;

        if (variable_global_exists("plantas_liberadas"))
        {
            ds_map_replace(global.plantas_liberadas, "enroscacovas", true);
        }

        room_goto(Room_fases_planta);
    }
}

#endregion
