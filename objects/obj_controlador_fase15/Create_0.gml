#region CREATE

global.sois = 100;
global.fase_iniciada = true;
global.modo_esteira = true;
global.planta_selecionada = noone;
global.barra_selecionada = noone;
global.pacote_atual_esteira = noone;
global.zumbis_mortos = 0;

// Posições Y das linhas da fase (ajuste conforme o centro das linhas do seu grid)
linhas_y = [150, 230, 310, 390, 470];

// Helper local para criar zumbi na borda direita em uma linha aleatória
spawn_zumbi_fase15 = function(_obj_zumbi) {
    if (!object_exists(_obj_zumbi)) return;
    var idx_linha = irandom(array_length(linhas_y) - 1);
    var yy = linhas_y[idx_linha];
    var xx = room_width + 40;
    instance_create_layer(xx, yy, "Instances", _obj_zumbi);
};

// Tempo base entre hordas/etapas (ajuste entre 30s e 60s conforme o ritmo desejado)
tempo_fase = room_speed * 80;

zumbi_inicial = [obj_zumbi_basico];
zumbis_horda1 = [obj_zumbi_basico, obj_zumbi_cone, obj_zumbi_balde, obj_zumbi_tarzan, obj_zumbi_gorila, obj_zumbi_galinheiro, obj_onca_zumbi, obj_zumbi_arbusto];
zumbis_horda2 = [obj_zumbi_basico, obj_zumbi_cone, obj_zumbi_balde, obj_zumbi_tarzan, obj_zumbi_gorila, obj_zumbi_galinheiro, obj_onca_zumbi, obj_zumbi_arbusto];
zumbis_horda3 = [obj_zumbi_cone, obj_zumbi_balde, obj_zumbi_tarzan, obj_zumbi_gorila, obj_zumbi_galinheiro, obj_onca_zumbi, obj_zumbi_arbusto];
zumbis_intermediarios = [obj_zumbi_basico, obj_zumbi_cone, obj_zumbi_balde, obj_zumbi_tarzan, obj_zumbi_gorila, obj_zumbi_galinheiro, obj_onca_zumbi, obj_zumbi_arbusto, obj_devorador];

qtd_horda1 = 18;
qtd_horda2 = 24;
qtd_horda3 = 16; // Acompanhando o Devorador na horda final

// 1: Inicial | 2: Horda 1 | 3: Interm 1 | 4: Horda 2 | 5: Interm 2 | 6: Horda 3 (+ Devorador) | 7: Vitória
fase_etapa = 1;
zumbis_mortos_horda_inicio = 0;
fase_vencida = false;
progresso_barra = 0;
aviso_horda_timer = 0;

alarm[0] = room_speed * 4;     // Sol
alarm[1] = room_speed * 3;     // Zumbis intermediários mais frequentes
alarm[2] = tempo_fase;         // Próxima horda / zumbi inicial

#endregion
