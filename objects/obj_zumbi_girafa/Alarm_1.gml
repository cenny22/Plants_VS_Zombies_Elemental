// Para a girafa na posição atual caso o alarme de tempo estoure
parado = true;
vel = 0;
velocidade_salva = 0;
hspeed = 0;
speed = 0;

// Inicia o ciclo de ataques
alarm[0] = game_get_speed(gamespeed_fps) * cooldown_ataque;
