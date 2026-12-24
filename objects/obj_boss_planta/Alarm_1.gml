#region BOSS FASE 21 — ALARM 1 (SPAWN DE ZUMBIS)

var pool_nomes = [];

if (em_tregua)
{
    // Apenas durante a trégua (até perder 500 de HP)
    pool_nomes = [
        "obj_zumbi_basico",
        "obj_zumbi_básico",
        "obj_zumbi_cone"
    ];
}
else if (frenesi_4000_ativado)
{
    // Fase final com HP <= 4000: todos os zumbis
    pool_nomes = zumbis_todos;
}
else if (fase_boss == 1)
{
    pool_nomes = [
        "obj_zumbi_basico", "obj_zumbi_básico", "obj_zumbi_balde", "obj_zumbi_cone",
        "obj_zumbinho", "obj_onca_zumbi", "obj_zumbi_galinheiro", "obj_zumbi_arbusto",
        "obj_zumbi_gorila"
    ];
}
else if (fase_boss == 2)
{
    pool_nomes = [
        "obj_zumbi_basico", "obj_zumbi_básico", "obj_zumbi_balde", "obj_zumbi_cone",
        "obj_zumbinho", "obj_zumbi_indigena", "obj_zumbi_espantalho",
        "obj_zumbi_galinheiro", "obj_zumbi_arbusto"
    ];
}
else // fase_boss == 3
{
    pool_nomes = [
        "obj_zumbi_basico", "obj_zumbi_básico", "obj_zumbi_balde", "obj_zumbi_cone",
        "obj_zumbinho", "obj_zumbi_regadoragirassol", "obj_zumbi_regadoraervilha",
        "obj_zumbi_regadoranoz", "obj_devorador"
    ];
}

var obj_sorteado = noone;
var tentativas = 0;
while (obj_sorteado == noone && tentativas < 15)
{
    var nome_z = pool_nomes[irandom(array_length(pool_nomes) - 1)];
    var idx = asset_get_index(nome_z);
    if (idx != -1 && object_exists(idx))
    {
        obj_sorteado = idx;
    }
    tentativas++;
}

if (obj_sorteado != noone)
{
    var layer_alvo = layer_exists("INSTANCES_1") ? "INSTANCES_1" : "Instances";
    var y_spawn = fileiras_boss[irandom(array_length(fileiras_boss) - 1)];
    instance_create_layer(room_width + 50, y_spawn, layer_alvo, obj_sorteado);
}

alarm[1] = tempo_spawn_zumbi;

#endregion
