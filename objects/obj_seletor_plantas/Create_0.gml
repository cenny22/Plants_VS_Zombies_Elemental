if (!variable_global_exists("plantas")) {
    global.plantas = plantas_criar_catalogo();
}
plantas_inicializar_desbloqueios();

if (!variable_global_exists("plantas_escolhidas") || !ds_exists(global.plantas_escolhidas, ds_type_list)) {
    global.plantas_escolhidas = ds_list_create();
}

// Regra especial da Fase 13 (mesmo comportamento do obj_botao_ja)
if (room == Room_fase13_planta) {
    ds_list_clear(global.plantas_escolhidas);
    repeat (7) {
        ds_list_add(global.plantas_escolhidas, "covaceps");
    }
}

// Bloqueio do Girassol na Fase 28
if (room == Room_fase28_planta) {
    var pos_girassol = ds_list_find_index(global.plantas_escolhidas, "girassol");
    if (pos_girassol != -1) {
        ds_list_delete(global.plantas_escolhidas, pos_girassol);
    }
}

// Regra especial da Fase 29: bloqueia todas as outras plantas, deixando só "trepaervilha"
if (room == Room_fase29_planta) {
    ds_list_clear(global.plantas_escolhidas);
    ds_list_add(global.plantas_escolhidas, "trepaervilha");
}

// Ordem exata conforme declarado em plantas_criar_catalogo()
lista_ids_plantas = [
    "disparervilha",
    "girassol",
    "noz",
    "ervaespinho",
    "batatamina",
    "esparabalde",
    "repelecao",
    "duplervilha",
    "covaceps",
    "veudenoiva",
    "broto",
    "morcegarrador",
    "enroscacovas",
    "triplervilha",
    "espinhoguiado",
    "trepaervilha",
    "soprogumelo"
];

// Planta atualmente inspecionada no painel superior
planta_inspecionada_id = "";

// Controle do botão "JÁ" unificado (mesmo delay e alpha do obj_botao_ja)
ja_pressionado = false;
ja_alpha = 1;
ja_timer = 0;

// Layout da grade (ajuste conforme o tamanho da sua GUI)
grade_x = 260;
grade_y = 260;
colunas = 5;
celula_w = 84;
celula_h = 84;
gap_x = 12;
gap_y = 12;

// Layout do painel superior de detalhes
painel_x = 260;
painel_y = 30;
painel_w = 480;
painel_h = 140;

// Botão "Escolher / Remover" dentro do painel superior
btn_x1 = painel_x + painel_w - 150;
btn_y1 = painel_y + painel_h - 42;
btn_x2 = painel_x + painel_w - 16;
btn_y2 = painel_y + painel_h - 12;

// Botão "JÁ" unificado (posicionado logo abaixo/ao lado do painel)
ja_btn_x1 = painel_x + painel_w - 150;
ja_btn_y1 = painel_y + painel_h + 12;
ja_btn_x2 = painel_x + painel_w;
ja_btn_y2 = painel_y + painel_h + 52;
