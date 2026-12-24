if (!em_investida) {
    parado = true;
    x_parada = clamp(x, 60, room_width - 60); // Trava na posição atual dentro da tela
    x = x_parada;
    vel = 0;
    velocidade_salva = 0;
    hspeed = 0;
    speed = 0;

    alarm[0] = game_get_speed(gamespeed_fps) * cooldown_ataque;
}
