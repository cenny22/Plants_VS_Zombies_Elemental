#region BOSS FASE 21 — STEP

if (boss_derrotado)
{
    exit;
}

// ============================================================
// 1. CONTROLE DE TRÉGUA (SAI AO PERDER 500 DE HP)
// ============================================================
if (em_tregua && hp <= hp_limite_tregua)
{
    em_tregua = false;
    alarm[2] = intervalo_ataques;
}

// ============================================================
// 2. ATUALIZA FASE DO BOSS PELO HP (26.500 -> 5.500 / 10.000 / 11.000)
// ============================================================
if (hp > limite_hp_fase1)
{
    fase_boss = 1;
}
else if (hp > limite_hp_fase2)
{
    fase_boss = 2;
}
else
{
    fase_boss = 3;
}

if (fase_boss == 3 && hp <= 4000)
{
    frenesi_4000_ativado = true;
}

// ============================================================
// 3. MORTE DO BOSS -> GERA OBJ_CHAVE_TERRA NO MEIO DA ROOM
// ============================================================
if (hp <= 0)
{
    hp = 0;
    boss_derrotado = true;

    alarm[0] = -1;
    alarm[1] = -1;
    alarm[2] = -1;
    alarm[3] = -1;

    // 1. Destrói todos os zumbis (obj_zumbi_parent) da room
    if (object_exists(obj_zumbi_parent))
    {
        with (obj_zumbi_parent)
        {
            instance_destroy();
        }
    }

    // Limpa girafas caso ainda existam
    if (is_array(girafas_ativas))
    {
        for (var g = 0; g < array_length(girafas_ativas); g++)
        {
            var z_g = girafas_ativas[g];
            if (instance_exists(z_g)) instance_destroy(z_g);
        }
        girafas_ativas = [];
    }

    // 2. Para a música que está tocando
    audio_stop_all();

    // 3. Gera obj_chave_terra no meio da room
    if (!chave_gerada && object_exists(obj_chave_terra))
    {
        chave_gerada = true;
        var layer_alvo = layer_exists("INSTANCES_1") ? "INSTANCES_1" : "Instances";
        instance_create_layer(room_width * 0.5, room_height * 0.5, layer_alvo, obj_chave_terra);
    }

    // Vitória única por fase
    if (!variable_global_exists("vitorias")) global.vitorias = 0;
    if (!variable_global_exists("fases_concluidas") || !ds_exists(global.fases_concluidas, ds_type_map))
    {
        global.fases_concluidas = ds_map_create();
    }
    var chave_fase = room_get_name(room);
    if (!ds_map_exists(global.fases_concluidas, chave_fase) || !ds_map_find_value(global.fases_concluidas, chave_fase))
    {
        ds_map_replace(global.fases_concluidas, chave_fase, true);
        global.vitorias += 1;
    }

    instance_destroy();
    exit;
}


// ============================================================
// 4. MOVIMENTO VERTICAL SUAVE (SEM TELEPORTE / SEM SAIR DA ROOM)
// ============================================================
var topo_seguro = max(margem_topo, sprite_get_yoffset(sprite_index) + 10);
var baixo_seguro = min(margem_baixo, room_height - (sprite_height - sprite_get_yoffset(sprite_index)) - 10);
y_alvo = clamp(y_alvo, topo_seguro, baixo_seguro);

if (abs(y_alvo - y) > vel_vertical)
{
    y += sign(y_alvo - y) * vel_vertical;
}
else
{
    y = y_alvo;
}

x = clamp(x, sprite_get_xoffset(sprite_index) + 10, room_width - (sprite_width - sprite_get_xoffset(sprite_index)) - 10);
y = clamp(y, topo_seguro, baixo_seguro);

// ============================================================
// 5. MATA QUALQUER PLANTA QUE TOCAR
// ============================================================
var planta_tocada = instance_place(x, y, obj_planta_parent);
if (instance_exists(planta_tocada))
{
    instance_destroy(planta_tocada);
}

// ============================================================
// 6. PISCAR DE DANO
// ============================================================
if (pisk > 0)
{
    image_alpha = 0.65;
    pisk--;
}
else
{
    image_alpha = 1;
}

#endregion
