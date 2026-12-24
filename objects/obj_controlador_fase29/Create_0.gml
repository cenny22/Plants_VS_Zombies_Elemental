#region CREATE

fila_horda_restante = 0;
fila_horda_tabela = [];
fila_horda_intervalo = room_speed * 0.6;
fila_horda_espaco_x = 0;

global.sois = 125;



global.fase_iniciada = false;
global.planta_selecionada = noone;

global.plantas_escolhidas = ds_list_create();
global.zumbis_mortos = 0;

// ============================================================
// CONFIGURACOES DO SISTEMA DE HORDAS (FASE 7)
// ============================================================

tempo_fase = room_speed * 60;
tempo_revezamento_inicial = room_speed * 8;

// Tabelas de zumbis da Fase 7
zumbi_inicial = [obj_zumbi_basico]; // Aparece antes da 1a horda
zumbis_horda1 = [obj_zumbi_regadoragirassol, obj_zumbi_arbusto, obj_zumbi_regadoraervilha, obj_zumbi_regadoranoz, obj_onca_zumbi];
zumbis_horda2 = [obj_zumbi_regadoragirassol, obj_zumbi_arbusto, obj_zumbi_regadoraervilha, obj_zumbi_regadoranoz, obj_onca_zumbi];
zumbis_horda3 = [obj_zumbi_regadoragirassol, obj_zumbi_arbusto, obj_zumbi_regadoraervilha, obj_zumbi_regadoranoz, obj_onca_zumbi];

// Zumbis intermediarios (sorteia se tiver 2 ou mais; entram apos a 1a horda)
zumbis_intermediarios = [obj_zumbi_basico, obj_zumbi_cone, obj_zumbi_balde, obj_zumbi_girafa ,obj_zumbi_regadoragirassol, obj_zumbi_arbusto, obj_zumbi_regadoraervilha, obj_zumbi_regadoranoz, obj_onca_zumbi];

// Quantidade de zumbis em cada horda
qtd_horda1 = 5;
qtd_horda2 = 10;
qtd_horda3 = 10;

// Fluxo da Fase:
// 0: Espera inicio | 1: Pre-Horda 1 (zumbi_inicial) | 2: Horda 1
// 3: Pos-Horda 1 / Pre-Horda 2 | 4: Horda 2 | 5: Pos-Horda 2 / Pre-Horda 3
// 6: Horda 3 | 7: Aguardando vitoria
fase_etapa = 0;
zumbis_mortos_horda_inicio = 0;
fase_vencida = false;

// Controle suave do progresso visual da barra (0 a 1)
progresso_barra = 0;

// Timer para a mensagem da horda
aviso_horda_timer = 0;

#endregion
