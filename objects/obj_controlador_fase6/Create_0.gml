#region CREATE

fila_horda_restante = 0;
fila_horda_tabela = [];
fila_horda_intervalo = room_speed * 0.6; // Intervalo entre cada zumbi da fila (~0.6s)
fila_horda_espaco_x = 0;


global.sois = 100;
global.fase_iniciada = false;
global.planta_selecionada = noone; 

global.plantas_escolhidas = ds_list_create();
global.zumbis_mortos = 0;

// ============================================================
// CONFIGURAÇÕES DO SISTEMA DE HORDAS (FASE 5)
// ============================================================

tempo_fase = room_speed * 60; // Tempo de espera entre hordas

// Tabelas de zumbis ajustadas para a Fase 5
zumbi_inicial = [obj_zumbi_basico];
zumbis_horda1 = [obj_zumbi_cone, obj_zumbi_galinheiro, obj_zumbi_arbusto]; // Zumbis de cone e 2 galinheiros na horda 1
zumbis_horda2 = [obj_zumbi_galinheiro, obj_zumbi_arbusto];
zumbis_horda3 = [obj_zumbi_galinheiro, obj_zumbi_balde, obj_zumbi_arbusto];
zumbis_intermediarios = [obj_zumbi_basico]; // Zumbi intermediário agora é o cone

// Quantidade de zumbis em cada horda
qtd_horda1 = 5;
qtd_horda2 = 7;
qtd_horda3 = 7;

// Fluxo da Fase:
// 0: Espera inicio | 1: Zumbi inicial | 2: Horda 1 (Spawn em bloco)
// 3: Intermediários 1 | 4: Horda 2 (Spawn em bloco) | 5: Intermediários 2
// 6: Horda 3 (Spawn em bloco) | 7: Aguardando vitória
fase_etapa = 0;
zumbis_mortos_horda_inicio = 0;
fase_vencida = false;

// Controle do evento especial de 2 galinheiros aos 23 segundos
galinheiros_23s_spawnados = false;

// Controle suave do progresso visual da barra (0 a 1)
progresso_barra = 0;

// Timer para a mensagem da horda
aviso_horda_timer = 0;

#endregion