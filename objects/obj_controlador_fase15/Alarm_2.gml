// ALARM 2 — Hordas (com Devorador na Horda Final)
if (global.fase_iniciada) {
    var tabela = [];
    var qtd = 0;

    if (fase_etapa == 1) {
        fase_etapa = 2;
        tabela = zumbi_inicial;
        qtd = array_length(zumbi_inicial);
    }
    else if (fase_etapa == 3) {
        fase_etapa = 4;
        tabela = zumbis_horda2;
        qtd = qtd_horda2;
    }
    else if (fase_etapa == 5) {
        fase_etapa = 6;
        tabela = zumbis_horda3;
        qtd = qtd_horda3;
    }

    if (qtd > 0) {
        zumbis_mortos_horda_inicio = global.zumbis_mortos;

        repeat (qtd) {
            var z_escolhido = tabela[irandom(array_length(tabela) - 1)];
            spawn_zumbi_fase15(z_escolhido);
        }

        // Horda final (etapa 6): spawna o Devorador junto
        if (fase_etapa == 6) {
            if (object_exists(obj_devorador)) {
                spawn_zumbi_fase15(obj_devorador);
            }
            aviso_horda_timer = room_speed * 3;
        }
        else if (fase_etapa > 2) {
            aviso_horda_timer = room_speed * 3;
        }
    }

    if (fase_etapa == 2) fase_etapa = 3;
    else if (fase_etapa == 4) fase_etapa = 5;
    else if (fase_etapa == 6) {
        fase_etapa = 7;
        alarm[1] = -1;
    }
}
