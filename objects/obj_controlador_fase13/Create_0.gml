#region CREATE

global.sois = 100;
global.fase_iniciada = true;
global.planta_selecionada = noone;
global.barra_selecionada = noone;

if (!variable_global_exists("plantas_escolhidas") || !ds_exists(global.plantas_escolhidas, ds_type_list)) {
    global.plantas_escolhidas = ds_list_create();
}

ds_list_clear(global.plantas_escolhidas);
repeat (7) {
    ds_list_add(global.plantas_escolhidas, "covaceps");
}

global.zumbis_mortos = 0;

tempo_fase = room_speed * 45;

zumbi_inicial = [obj_zumbi_basico];
zumbis_horda1 = [obj_zumbi_basico, obj_zumbi_cone, obj_zumbi_basico];
zumbis_horda2 = [obj_zumbi_basico, obj_zumbi_balde];
zumbis_horda3 = [obj_zumbi_cone, obj_zumbi_balde, obj_zumbi_basico, obj_zumbi_basico, obj_zumbi_balde];
zumbis_intermediarios = [obj_zumbi_basico];

qtd_horda1 = 5;
qtd_horda2 = 5;
qtd_horda3 = 5;

fase_etapa = 1;
zumbis_mortos_horda_inicio = 0;
fase_vencida = false;

progresso_barra = 0;
aviso_horda_timer = 0;

alarm[0] = room_speed * 3;
alarm[1] = room_speed * 10;
alarm[2] = tempo_fase;

#endregion
