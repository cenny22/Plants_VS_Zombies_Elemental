#region ALARM 1

if (global.fase_iniciada && fase_etapa < 7)
{
    if ((fase_etapa == 3 || fase_etapa == 5) && array_length(zumbis_intermediarios) > 0 && fila_horda_restante <= 0)
    {
        var idx = irandom(array_length(zumbis_intermediarios) - 1);
        var zumbi_sorteado = zumbis_intermediarios[idx];

        fila_horda_tabela = [zumbi_sorteado];
        fila_horda_restante = 1;
        fila_horda_espaco_x = 0;
        alarm[4] = 1;
    }

    alarm[1] = room_speed * irandom_range(10, 14);
}

#endregion
