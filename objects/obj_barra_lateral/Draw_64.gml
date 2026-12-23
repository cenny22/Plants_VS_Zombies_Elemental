// DRAW GUI
if (!variable_global_exists("plantas_escolhidas")) exit;
if (!ds_exists(global.plantas_escolhidas, ds_type_list)) exit; // Use ds_type_list

var quantidade = ds_list_size(global.plantas_escolhidas);

for (var i = 0; i < quantidade; i++)
{
    var nome = ds_list_find_value(global.plantas_escolhidas, i);
    var dados = planta_obter(nome);
    if (is_undefined(dados)) continue;

    var px = barra_x;
    var py = barra_y + (i * espacamento);

    draw_sprite_ext(spr_quadrado_plantas, 0, px, py, escala_quadro_x, escala_quadro_y, 0, c_white, 1);

    var esta_selecionada = (indice_selecionado == i);
    var sprite_planta = (variable_struct_exists(dados, "sprite") && sprite_exists(dados.sprite))
        ? dados.sprite
        : object_get_sprite(dados.objeto);

    if (!esta_selecionada && sprite_planta != -1)
    {
        draw_sprite_ext(sprite_planta, 0, px, py, escala_planta, escala_planta, 0, c_white, 1);
    }

    if (array_length(cooldowns) > i)
    {
        var cooldown_atual = cooldowns[i];
        if (cooldown_atual > 0)
        {
            var cooldown_max = max(1, dados.recarga * room_speed);

            draw_set_color(c_black);
            draw_set_alpha(0.55);
            draw_rectangle(px - 42, py - 42, px + 42, py + 42, false);

            var porcentagem = cooldown_atual / cooldown_max;
            var altura_cooldown = 84 * porcentagem;

            draw_set_color(c_black);
            draw_set_alpha(0.75);
            draw_rectangle(px - 42, py - 42, px + 42, py - 42 + altura_cooldown, false);

            draw_set_color(c_white);
            draw_set_alpha(1);
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_text(px, py, string(ceil(cooldown_atual / room_speed)));
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);
        }
    }

    if (esta_selecionada)
    {
        draw_set_color(c_black);
        draw_set_alpha(0.55);
        draw_rectangle(px - 42, py - 42, px + 42, py + 42, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}

if (indice_selecionado != -1 && planta_selecionada_local != "")
{
    var dados_selecionados = planta_obter(planta_selecionada_local);
    if (!is_undefined(dados_selecionados))
    {
        var sprite_selecionado = (variable_struct_exists(dados_selecionados, "sprite") && sprite_exists(dados_selecionados.sprite))
            ? dados_selecionados.sprite
            : object_get_sprite(dados_selecionados.objeto);

        if (sprite_selecionado != -1)
        {
            draw_sprite_ext(
                sprite_selecionado,
                0,
                device_mouse_x_to_gui(0),
                device_mouse_y_to_gui(0),
                escala_planta,
                escala_planta,
                0,
                c_white,
                0.75
            );
        }
    }
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
