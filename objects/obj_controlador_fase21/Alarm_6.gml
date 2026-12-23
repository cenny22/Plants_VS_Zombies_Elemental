#region ALARM 6 — 5 ESPANTALHOS INICIAIS (1 POR FILEIRA)

if (global.fase_iniciada && !intro_espantalhos_concluida)
{
    var x_spawn = room_width + 50;

    for (var i = 0; i < array_length(fileiras_fase21); i++)
    {
        instance_create_layer(x_spawn, fileiras_fase21[i], "Instances", obj_zumbi_espantalho);
    }

    fase_etapa = -1;
    intro_espantalhos_ativa = true;
}

#endregion
