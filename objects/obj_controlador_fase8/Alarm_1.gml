#region ALARM 1

if (global.fase_iniciada && fase_etapa < 7)
{
    if ((fase_etapa == 3 || fase_etapa == 5) && array_length(zumbis_intermediarios) > 0)
    {
        var idx = irandom(array_length(zumbis_intermediarios) - 1);
        var zumbi_sorteado = zumbis_intermediarios[idx];
        var tabela_sorteio = [zumbi_sorteado];
        script_execute(scr_spawn_zumbi_tipo, tabela_sorteio);
    }

    alarm[1] = room_speed * irandom_range(10, 14);
}

#endregion
