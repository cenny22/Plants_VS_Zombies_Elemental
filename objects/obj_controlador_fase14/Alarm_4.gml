#region ALARM 4 — FILA DAS HORDAS E INTERMEDIARIOS

if (fila_horda_restante > 0 && global.fase_iniciada)
{
    var len_tab = array_length(fila_horda_tabela);
    if (len_tab > 0)
    {
        var idx_z = irandom(len_tab - 1);

        // Evita repetir o último zumbi sorteado se houver mais de 1 tipo na tabela
        if (len_tab > 1 && variable_instance_exists(id, "ultimo_zumbi_fila") && fila_horda_tabela[idx_z] == ultimo_zumbi_fila)
        {
            idx_z = (idx_z + 1) mod len_tab;
        }

        var tipo_zumbi = fila_horda_tabela[idx_z];
        ultimo_zumbi_fila = tipo_zumbi;

        var fileiras = [160, 288, 415, 545, 667];
        var y_escolhido = fileiras[irandom(array_length(fileiras) - 1)];

        if (tipo_zumbi == obj_zumbi_tarzan)
        {
            var z_tarzan = instance_create_layer(room_width * 0.5, -50, "Instances", tipo_zumbi);
            z_tarzan.vspeed = 6;
        }
        else
        {
            var x_spawn = (room_width + 50) + fila_horda_espaco_x;
            instance_create_layer(x_spawn, y_escolhido, "Instances", tipo_zumbi);
            fila_horda_espaco_x += 45;
        }
    }

    fila_horda_restante--;

    if (fila_horda_restante > 0)
    {
        alarm[4] = fila_horda_intervalo;
    }
    else
    {
        fila_horda_espaco_x = 0;
    }
}

#endregion
