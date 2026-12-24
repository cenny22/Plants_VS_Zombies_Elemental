event_inherited();

eh_animal = true;
hp = 300;
hp_maximo = 300;

vel = -1.5;
velocidade_salva = vel;
hspeed = 0;
speed = 0;

// Posição X dentro do mapa onde ele entra e para (ajuste conforme seu grid/room)
x_parada = room_width - 240;

// Configuração do Timer de Caminhada (fallback caso queira parar por tempo também)
tempo_caminhada = 5;
parado = false;
cooldown_ataque = 10;

// Controle da mecânica especial de morte
em_investida = false;
vel_investida = -4;

// Alarme de parada (opcional como fallback)
alarm[1] = game_get_speed(gamespeed_fps) * tempo_caminhada;
