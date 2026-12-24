randomize();

global.modo_esteira = true;
global.fase_iniciada = true;
global.pacote_atual_esteira = noone;

plantas_fase15 = [
    "disparervilha", "disparervilha", "disparervilha", "disparervilha",
    "duplervilha",   "duplervilha",   "duplervilha",
    "noz",           "noz",
    "batatamina",    "batatamina",
    "esparabalde",
    "repelecao",
    "covaceps",
    "ervaespinho",
    "veudenoiva",
    "broto",
    "enroscacovas",
    "trepaervilha",
    "morcegarrador",
    "triplervilha",
    "espinhoguiado"
];

tempo_spawn = 3;
alarm[0] = game_get_speed(gamespeed_fps) * tempo_spawn;
