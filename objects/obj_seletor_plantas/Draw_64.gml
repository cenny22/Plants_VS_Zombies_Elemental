if (variable_global_exists("fase_iniciada") && global.fase_iniciada) {
    exit;
}

draw_set_font(fnt_pvz);

// ============================================================
// PAINEL SUPERIOR (IMAGEM, NOME, CUSTO E DESCRIÇÃO)
// ============================================================
draw_set_color(c_dkgray);
draw_set_alpha(0.92);
draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, false);
draw_set_alpha(1);
draw_set_color(c_white);
draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, true);

if (planta_inspecionada_id != "") {
    var dados = planta_obter(planta_inspecionada_id);
    if (!is_undefined(dados)) {
        var spr_p = variable_struct_exists(dados, "sprite") ? dados.sprite : object_get_sprite(dados.objeto);
        var nome_p = variable_struct_exists(dados, "nome") ? dados.nome : planta_inspecionada_id;
        var desc_p = variable_struct_exists(dados, "descricao") ? dados.descricao : "";

        // Box da imagem na esquerda do painel
        var img_box_x = painel_x + 16;
        var img_box_y = painel_y + 16;
        draw_rectangle(img_box_x, img_box_y, img_box_x + 96, img_box_y + 96, true);

        if (spr_p != -1 && sprite_exists(spr_p)) {
            var sw = sprite_get_width(spr_p);
            var sh = sprite_get_height(spr_p);
            var esc = min(80 / max(1, sw), 80 / max(1, sh));
            draw_sprite_ext(spr_p, 0, img_box_x + 48, img_box_y + 48, esc, esc, 0, c_white, 1);
        }

        // Nome e custo
        draw_set_color(c_white);
        draw_text(painel_x + 128, painel_y + 14, nome_p);

        draw_set_color(c_yellow);
        draw_text(painel_x + painel_w - 110, painel_y + 14, "Sol: " + string(dados.custo));

        // Descrição ("oq ela faz") — vazia até você preencher no catálogo
        draw_set_color(c_ltgray);
        draw_text_ext(painel_x + 128, painel_y + 42, desc_p, 18, painel_w - 150);

        // Botão para adicionar/remover da barra de 7 plantas
        var pode_usar_no_painel = true;
        if (planta_inspecionada_id == "girassol" && room == Room_fase28_planta) {
            pode_usar_no_painel = false;
        }
        if (room == Room_fase29_planta && planta_inspecionada_id != "trepaervilha") {
            pode_usar_no_painel = false;
        }

        if (pode_usar_no_painel) {
            var ja_na_barra = (ds_list_find_index(global.plantas_escolhidas, planta_inspecionada_id) != -1);
            var texto_btn = ja_na_barra ? "Remover" : "Escolher";

            draw_set_color(ja_na_barra ? c_maroon : c_green);
            draw_rectangle(btn_x1, btn_y1, btn_x2, btn_y2, false);
            draw_set_color(c_white);
            draw_rectangle(btn_x1, btn_y1, btn_x2, btn_y2, true);

            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_text((btn_x1 + btn_x2) * 0.5, (btn_y1 + btn_y2) * 0.5, texto_btn);
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);
        }
    }
} else {
    draw_set_color(c_ltgray);
    draw_text(painel_x + 20, painel_y + 20, "Clique em uma planta abaixo para ver os detalhes.");
}

// ============================================================
// BOTÃO "JÁ" UNIFICADO
// ============================================================
var pode_iniciar = (ds_list_size(global.plantas_escolhidas) > 0);
draw_set_alpha(ja_alpha);
draw_set_color(pode_iniciar ? c_lime : c_gray);
draw_rectangle(ja_btn_x1, ja_btn_y1, ja_btn_x2, ja_btn_y2, false);
draw_set_color(c_white);
draw_rectangle(ja_btn_x1, ja_btn_y1, ja_btn_x2, ja_btn_y2, true);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);
draw_text((ja_btn_x1 + ja_btn_x2) * 0.5, (ja_btn_y1 + ja_btn_y2) * 0.5, "JÁ");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);

// ============================================================
// GRADE AUTOMÁTICA DO CATÁLOGO (NA ORDEM DO CATÁLOGO)
// ============================================================
for (var i = 0; i < array_length(lista_ids_plantas); i++) {
    var id_p = lista_ids_plantas[i];
    var p_dados = planta_obter(id_p);
    if (is_undefined(p_dados)) continue;

    var col = i mod colunas;
    var lin = i div colunas;
    var cx = grade_x + col * (celula_w + gap_x);
    var cy = grade_y + lin * (celula_h + gap_y);

    var desbloqueada = false;
    if (variable_global_exists("plantas_liberadas") && ds_exists(global.plantas_liberadas, ds_type_map)) {
        desbloqueada = (ds_map_find_value(global.plantas_liberadas, id_p) == true);
    }
    if (id_p == "girassol" && room == Room_fase28_planta) {
        desbloqueada = false;
    }
    if (room == Room_fase29_planta) {
        desbloqueada = (id_p == "trepaervilha");
    }

    var na_barra = (ds_list_find_index(global.plantas_escolhidas, id_p) != -1);
    var inspecionada = (planta_inspecionada_id == id_p);

    // Fundo da célula
    draw_set_color(c_dkgray);
    draw_rectangle(cx, cy, cx + celula_w, cy + celula_h, false);

    var spr_cell = variable_struct_exists(p_dados, "sprite") ? p_dados.sprite : object_get_sprite(p_dados.objeto);

    if (desbloqueada) {
        if (spr_cell != -1 && sprite_exists(spr_cell)) {
            var swc = sprite_get_width(spr_cell);
            var shc = sprite_get_height(spr_cell);
            var escc = min((celula_w - 16) / max(1, swc), (celula_h - 16) / max(1, shc));
            draw_sprite_ext(spr_cell, 0, cx + celula_w * 0.5, cy + celula_h * 0.5, escc, escc, 0, c_white, 1);
        }

        // Destaque se já estiver na barra de 7 plantas
        if (na_barra) {
            draw_set_color(c_black);
            draw_set_alpha(0.45);
            draw_rectangle(cx, cy, cx + celula_w, cy + celula_h, false);
            draw_set_alpha(1);
        }
    } else {
        // Planta bloqueada escurecida + cadeado
        if (spr_cell != -1 && sprite_exists(spr_cell)) {
            var swb = sprite_get_width(spr_cell);
            var shb = sprite_get_height(spr_cell);
            var escb = min((celula_w - 16) / max(1, swb), (celula_h - 16) / max(1, shb));
            draw_sprite_ext(spr_cell, 0, cx + celula_w * 0.5, cy + celula_h * 0.5, escb, escb, 0, c_dkgray, 1);
        }

        if (sprite_exists(Spr_cadeado)) {
            draw_sprite(Spr_cadeado, 0, cx + celula_w * 0.5 - sprite_get_width(Spr_cadeado) * 0.5, cy + celula_h * 0.5 - sprite_get_height(Spr_cadeado) * 0.5);
        }
    }

    // Custo no canto inferior
    draw_set_color(c_yellow);
    draw_text(cx + 6, cy + celula_h - 20, string(p_dados.custo));

    // Borda (amarela se inspecionada, branca caso contrário)
    draw_set_color(inspecionada ? c_yellow : c_white);
    draw_rectangle(cx, cy, cx + celula_w, cy + celula_h, true);
}

draw_set_color(c_white);
