event_inherited();

eh_animal = true;
hp = 3500;
hp_maximo = 3500;

vel = -1.5;
velocidade_salva = vel;
hspeed = 0;
speed = 0;

// Posição X dentro do mapa onde ela entra e para (ajuste conforme seu grid/room)
x_parada = room_width - 240;

parado = false;
cooldown_ataque = 10;
alarm[0] = -1; // Só começa a contar depois que ela entrar e parar
