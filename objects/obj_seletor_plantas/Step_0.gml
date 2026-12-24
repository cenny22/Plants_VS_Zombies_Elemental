if (variable_global_exists("fase_iniciada") && global.fase_iniciada) {
    exit;
}

// Timer do clique do botão "JÁ"
if (ja_pressionado) {
    ja_timer--;
    if (ja_timer <= 0) {
        ja_pressionado = false;

        var tem_plantas = (
            variable_global_exists("plantas_escolhidas") &&
            ds_exists(global.plantas_escolhidas, ds_type_list) &&
            ds_list_size(global.plantas_escolhidas) > 0
        );

        if (tem_plantas) {
            global.fase_iniciada = true;
            instance_destroy();
            exit;
        } else {
            ja_alpha = 1;
            global.fase_iniciada = false;
            show_debug_message("Selecione pelo menos uma planta!");
        }
    }
    exit;
}

if (!mouse_check_button_pressed(mb_left)) {
    exit;
}

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

// 0. Clique no botão "JÁ" unificado
if (point_in_rectangle(mx, my, ja_btn_x1, ja_btn_y1, ja_btn_x2, ja_btn_y2)) {
    ja_alpha = 0.6;
    ja_timer = 7;
    ja_pressionado = true;
    exit;
}

// Se for Fase 13, bloqueia alteração manual da seleção
if (room == Room_fase13_planta) {
    exit;
}

// 1. Clique no botão "Escolher / Remover" do painel superior
if (planta_inspecionada_id != "" && point_in_rectangle(mx, my, btn_x1, btn_y1, btn_x2, btn_y2)) {
    var desb = false;
    if (variable_global_exists("plantas_liberadas") && ds_exists(global.plantas_liberadas, ds_type_map)) {
        desb = ds_map_find_value(global.plantas_liberadas, planta_inspecionada_id);
    }
    if (planta_inspecionada_id == "girassol" && room == Room_fase28_planta) {
        desb = false;
    }
    if (room == Room_fase29_planta) {
        desb = (planta_inspecionada_id == "trepaervilha");
    }

    if (desb == true) {
        var pos = ds_list_find_index(global.plantas_escolhidas, planta_inspecionada_id);
        if (pos == -1) {
            if (ds_list_size(global.plantas_escolhidas) < 7) {
                ds_list_add(global.plantas_escolhidas, planta_inspecionada_id);
            }
        } else {
            // Na Fase 29, não permite remover a trepaervilha se for a única na barra
            if (!(room == Room_fase29_planta && planta_inspecionada_id == "trepaervilha" && ds_list_size(global.plantas_escolhidas) <= 1)) {
                ds_list_delete(global.plantas_escolhidas, pos);
            }
        }
    }
    exit;
}

// 2. Clique em alguma célula da grade de plantas
for (var i = 0; i < array_length(lista_ids_plantas); i++) {
    var id_p = lista_ids_plantas[i];
    var col = i mod colunas;
    var lin = i div colunas;

    var cx = grade_x + col * (celula_w + gap_x);
    var cy = grade_y + lin * (celula_h + gap_y);

    if (point_in_rectangle(mx, my, cx, cy, cx + celula_w, cy + celula_h)) {
        planta_inspecionada_id = id_p;
        break;
    }
}
