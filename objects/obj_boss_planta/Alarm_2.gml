#region BOSS FASE 21 — ALARM 2 (ATAQUES A CADA 30s)

if (em_tregua)
{
    exit;
}

var layer_alvo = layer_exists("INSTANCES_1") ? "INSTANCES_1" : "Instances";

switch (proximo_ataque)
{
    // 1º ATAQUE: 1 cova em um obj_quadrado_grid aleatório na room
    case 1:
        var total_grids = instance_number(obj_quadrado_grid);
        if (total_grids > 0 && object_exists(obj_cova_sono))
        {
            var grid_escolhido = instance_find(obj_quadrado_grid, irandom(total_grids - 1));
            if (instance_exists(grid_escolhido))
            {
                instance_create_layer(grid_escolhido.x, grid_escolhido.y, layer_alvo, obj_cova_sono);
            }
        }
        proximo_ataque = 2;
        break;

    // 2º ATAQUE: 2 obj_zumcare com 300 de dano instantâneo em cada
    case 2:
        if (object_exists(obj_zumcare))
        {
            var f1 = fileiras_boss[irandom(array_length(fileiras_boss) - 1)];
            var f2 = fileiras_boss[irandom(array_length(fileiras_boss) - 1)];
            if (f2 == f1 && array_length(fileiras_boss) > 1)
            {
                f2 = fileiras_boss[(irandom(array_length(fileiras_boss) - 2) + 1) mod array_length(fileiras_boss)];
            }

            var z1 = instance_create_layer(room_width + 50, f1, layer_alvo, obj_zumcare);
            var z2 = instance_create_layer(room_width + 90, f2, layer_alvo, obj_zumcare);

            if (instance_exists(z1)) z1.hp -= 300;
            if (instance_exists(z2)) z2.hp -= 300;
        }
        proximo_ataque = 3;
        break;

    // 3º ATAQUE: 5 obj_zumbi_girafa por 8s, depois destrói as girafas
    case 3:
        girafas_ativas = [];
        if (object_exists(obj_zumbi_girafa))
        {
            for (var i = 0; i < array_length(fileiras_boss); i++)
            {
                var g_inst = instance_create_layer(room_width + 50 + (i * 25), fileiras_boss[i], layer_alvo, obj_zumbi_girafa);
                array_push(girafas_ativas, g_inst);
            }
        }
        alarm[3] = duracao_girafas; // 8 segundos
        proximo_ataque = 1;
        break;
}

alarm[2] = intervalo_ataques;

#endregion
