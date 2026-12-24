#region BOSS FASE 21 — ALARM 0 (MOVIMENTO VERTICAL A CADA 10s)

var topo_seguro = max(margem_topo, sprite_get_yoffset(sprite_index) + 10);
var baixo_seguro = min(margem_baixo, room_height - (sprite_height - sprite_get_yoffset(sprite_index)) - 10);

var nova_y = random_range(topo_seguro, baixo_seguro);
if (abs(nova_y - y) < 80)
{
    nova_y = (y < (topo_seguro + baixo_seguro) * 0.5) ? baixo_seguro : topo_seguro;
}

y_alvo = clamp(nova_y, topo_seguro, baixo_seguro);
alarm[0] = tempo_troca_altura;

#endregion
