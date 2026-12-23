#region ALARM 5 — REVEZAMENTO ZUMBI_INICIAL ANTES DA 1A HORDA

if (global.fase_iniciada && fase_etapa == 1)
{
    if (array_length(zumbi_inicial) > 0)
    {
        var idx_ini = irandom(array_length(zumbi_inicial) - 1);
        var tabela_ini_sorteada = [zumbi_inicial[idx_ini]];
        script_execute(scr_spawn_zumbi_tipo, tabela_ini_sorteada);
    }

    alarm[5] = tempo_revezamento_inicial;
}

#endregion
