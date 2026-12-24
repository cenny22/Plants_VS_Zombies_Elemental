#region BOSS FASE 21 — CREATE

global.zumbis_mortos = 0;

// ============================================================
// HP E 3 FASES (TOTAL: 26.500 -> 5.500 / 10.000 / 11.000)
// ============================================================
hp_fase1 = 5500;
hp_fase2 = 10000;
hp_fase3 = 11000;

hp_maximo = hp_fase1 + hp_fase2 + hp_fase3; // 26500
hp = hp_maximo;

// Limites de HP de cada fase:
// Fase 1: 26.500 até 21.000 (5.500 de HP)
// Fase 2: 21.000 até 11.000 (10.000 de HP)
// Fase 3: 11.000 até 0      (11.000 de HP)
limite_hp_fase1 = hp_fase2 + hp_fase3; // 21000
limite_hp_fase2 = hp_fase3;              // 11000

fase_boss = 1; // 1, 2 ou 3
frenesi_4000_ativado = false;
boss_derrotado = false;
chave_gerada = false;

// Trégua inicial até perder 500 de HP
dano_para_sair_tregua = 500;
hp_limite_tregua = hp_maximo - dano_para_sair_tregua; // 26000
em_tregua = true;

// Feedback visual de dano
pisk = 0;

// ============================================================
// MOVIMENTO VERTICAL SUAVE (SEM TELEPORTE / SEM SAIR DA ROOM)
// ============================================================
margem_topo = 95;
margem_baixo = room_height - 95;
y_alvo = clamp(y, margem_topo, margem_baixo);
vel_vertical = 3.2;

// Troca de direção/alvo a cada 10 segundos
tempo_troca_altura = room_speed * 10;
alarm[0] = tempo_troca_altura;

// ============================================================
// SPAWN DE ZUMBIS POR FASE
// ============================================================
tempo_spawn_zumbi = room_speed * 3.5;
alarm[1] = room_speed * 2;

// Fileiras da room
fileiras_boss = [160, 288, 415, 545, 667];

// Pool completo (usado quando HP <= 4000 na fase final)
zumbis_todos = [
    "obj_zumbi_basico", "obj_zumbi_básico", "obj_zumbi_balde", "obj_zumbi_cone",
    "obj_zumbinho", "obj_onca_zumbi", "obj_zumbi_galinheiro", "obj_zumbi_arbusto",
    "obj_zumbi_gorila", "obj_zumbi_indigena", "obj_zumbi_espantalho",
    "obj_zumbi_regadoragirassol", "obj_zumbi_regadoraervilha", "obj_zumbi_regadoranoz",
    "obj_devorador"
];

// ============================================================
// SISTEMA DE 3 ATAQUES (COMEÇA SEM ATACAR -> 30s CADA)
// ============================================================
proximo_ataque = 1;
intervalo_ataques = room_speed * 30;
alarm[2] = -1; // Só inicia após sair da trégua

// Controle do 3º ataque (5 girafas duram 8s e depois são destruídas)
girafas_ativas = [];
duracao_girafas = room_speed * 8;
alarm[3] = -1;

// ============================================================
// FUNÇÃO DE DANO COMPATÍVEL COM PLANTAS / PROJÉTEIS
// ============================================================
levar_dano = function(_dano)
{
    if (boss_derrotado) return;
    hp -= _dano;
    pisk = 8;
};

#endregion
