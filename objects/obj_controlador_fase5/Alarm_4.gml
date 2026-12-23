#region ALARM 4 — FILA DA HORDA FINAL

if (fila_horda_restante > 0 && global.fase_iniciada)
{
    var zumbi_criado = script_execute(scr_spawn_zumbi_tipo, fila_horda_tabela);

    // Se o seu script retornar o ID da instância criada, afasta cada um para trás na fila
    if (instance_exists(zumbi_criado))
    {
        zumbi_criado.x += fila_horda_espaco_x;
        fila_horda_espaco_x += 45; // Distância em pixels entre um zumbi e o de trás
    }

    fila_horda_restante--;

    if (fila_horda_restante > 0)
    {
        alarm[4] = fila_horda_intervalo;
    }
}

#endregion
