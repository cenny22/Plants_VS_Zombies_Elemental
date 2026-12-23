// Contador de zumbis derrotados
draw_set_color(c_red);
draw_text(room_width - 220, 20, "DERROTADOS: " + string(global.zumbis_mortos));

// Barra de progresso
if (global.fase_iniciada) {
    var barra_largura = 240;
    var barra_altura = 14;
    var barra_x1 = (room_width / 2) - (barra_largura / 2);
    var barra_y1 = 20;

    draw_set_color(c_black);
    draw_rectangle(barra_x1, barra_y1, barra_x1 + barra_largura, barra_y1 + barra_altura, false);

    draw_set_color(c_green);
    draw_rectangle(barra_x1, barra_y1, barra_x1 + (barra_largura * progresso_barra), barra_y1 + barra_altura, false);

    draw_set_color(c_white);
    draw_rectangle(barra_x1, barra_y1, barra_x1 + barra_largura, barra_y1 + barra_altura, true);

    if (sprite_exists(spr_bandeira)) {
        draw_sprite(spr_bandeira, 0, barra_x1 + (barra_largura * 0.35), barra_y1 - 4);
        draw_sprite(spr_bandeira, 0, barra_x1 + (barra_largura * 0.70), barra_y1 - 4);
        draw_sprite(spr_bandeira, 0, barra_x1 + (barra_largura * 1.00), barra_y1 - 4);
    }

    if (sprite_exists(spr_horda)) {
        draw_sprite(spr_horda, 0, barra_x1 + (barra_largura * progresso_barra), barra_y1 + (barra_altura / 2));
    }
}

// Aviso de grande horda
if (aviso_horda_timer > 0) {
    var cx = room_width / 2;
    var cy = room_height / 2;

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_black);
    draw_text_transformed(cx - 2, cy, "UMA GRANDE HORDA DE ZUMBIS ESTÁ CHEGANDO!", 1.5, 1.5, 0);
    draw_text_transformed(cx + 2, cy, "UMA GRANDE HORDA DE ZUMBIS ESTÁ CHEGANDO!", 1.5, 1.5, 0);
    draw_text_transformed(cx, cy - 2, "UMA GRANDE HORDA DE ZUMBIS ESTÁ CHEGANDO!", 1.5, 1.5, 0);
    draw_text_transformed(cx, cy + 2, "UMA GRANDE HORDA DE ZUMBIS ESTÁ CHEGANDO!", 1.5, 1.5, 0);

    draw_set_color(c_red);
    draw_text_transformed(cx, cy, "UMA GRANDE HORDA DE ZUMBIS ESTÁ CHEGANDO!", 1.5, 1.5, 0);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}
