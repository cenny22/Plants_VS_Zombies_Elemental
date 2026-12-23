#region CREATE

fila_horda_restante = 0;
fila_horda_tabela = [];
fila_horda_intervalo = room_speed * 0.6;
fila_horda_espaco_x = 0;

global.sois = 100;
global.fase_iniciada = false;
global.planta_selecionada = noone;

global.plantas_escolhidas = ds_list_create();
global.zumbis_mortos = 0;

// ============================================================
// CONFIGURACOES DO SISTEMA DE HORDAS (FASE 21)
// ============================================================

tempo_fase = room_speed * 60;
tempo_revezamento_inicial = room_speed * 13;

// Fileiras da room
fileiras_fase21 = [160, 288, 415, 545, 667];

// Controle da emboscada inicial de 5 espantalhos após 10s
intro_espantalhos_agendada = false;
intro_espantalhos_ativa = false;
intro_espantalhos_concluida = false;

// Tabelas de zumbis da Fase 21
zumbi_inicial = [obj_zumbi_basico];
zumbis_horda1 = [obj_zumbi_indigena, obj_zumbi_espantalho, obj_zumbi_cone];
zumbis_horda2 = [obj_zumbi_indigena, obj_zumbi_cone, obj_zumbi_espantalho, obj_zumbi_balde];
zumbis_horda3 = [obj_zumbi_basico, obj_zumbi_espantalho, obj_zumbi_balde];

// Zumbis intermediarios (sorteia se tiver 2 ou mais; entram apos a 1a horda)
zumbis_intermediarios = [obj_zumbi_basico, obj_zumbi_espantalho, obj_zumbi_indigena, obj_zumbi_cone];

// Quantidade de zumbis em cada horda
qtd_horda1 = 5;
qtd_horda2 = 7;
qtd_horda3 = 9;

// Fluxo da Fase:
// -1: Aguardando morte dos 5 espantalhos iniciais
//  0: Espera inicio | 1: Pre-Horda 1 (zumbi_inicial) | 2: Horda 1
//  3: Pos-Horda 1 / Pre-Horda 2 | 4: Horda 2 | 5: Pos-Horda 2 / Pre-Horda 3
//  6: Horda 3 | 7: Aguardando vitoria
fase_etapa = 0;
zumbis_mortos_horda_inicio = 0;
fase_vencida = false;

// Controle suave do progresso visual da barra (0 a 1)
progresso_barra = 0;

// Timer para a mensagem da horda
aviso_horda_timer = 0;

#endregion
