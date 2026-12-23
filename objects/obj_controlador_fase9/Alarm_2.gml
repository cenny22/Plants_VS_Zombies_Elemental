#region ALARM 2

if (global.fase_iniciada)
{
    var tabela_zumbis = [];
    var quantidade = 0;

    if (fase_etapa == 1)
    {
        fase_etapa = 2;
        alarm[5] = -1; // Encerra o revezamento inicial antes da 1a horda
        tabela_zumbis = zumbis_horda1;
        quantidade = qtd_horda1;
    }
    else if (fase_etapa == 3)
    {
        fase_etapa = 4;
        tabela_zumbis = zumbis_horda2;
        quantidade = qtd_horda2;
    }
    else if (fase_etapa == 5)
    {
        fase_etapa = 6;
        tabela_zumbis = zumbis_horda3;
        quantidade = qtd_horda3;
    }

    if (quantidade > 0)
    {
        zumbis_mortos_horda_inicio = global.zumbis_mortos;

        if (fase_etapa == 6)
        {
            fila_horda_tabela = tabela_zumbis;
            fila_horda_restante = quantidade;
            fila_horda_espaco_x = 0;
            alarm[4] = 1;
        }
        else
        {
            repeat (quantidade)
            {
                script_execute(scr_spawn_zumbi_tipo, tabela_zumbis);
            }
        }

        if (fase_etapa > 2)
        {
            aviso_horda_timer = room_speed * 3;
        }
    }

    if (fase_etapa == 2)
    {
        fase_etapa = 3;
        if (alarm[1] <= 0) alarm[1] = room_speed * irandom_range(10, 14);
    }
    else if (fase_etapa == 4)
    {
        fase_etapa = 5;
    }
    else if (fase_etapa == 6)
    {
        fase_etapa = 7;
        alarm[1] = -1;
    }
}

#endregion
