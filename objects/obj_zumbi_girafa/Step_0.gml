event_inherited();

if (!parado) {
    // Anda da direita para dentro do mapa até alcançar x_parada
    x += vel;

    if (x <= x_parada) {
        x = x_parada;
        parado = true;
        vel = 0;
        velocidade_salva = 0;
        hspeed = 0;
        speed = 0;

        // Começa o ciclo de miras nas plantas após parar dentro do mapa
        if (alarm[0] <= 0) {
            alarm[0] = game_get_speed(gamespeed_fps) * cooldown_ataque;
        }
    }
} else {
    // Já entrou e parou: fica parada dentro da área visível
    vel = 0;
    velocidade_salva = 0;
    hspeed = 0;
    speed = 0;
    x = clamp(x, 60, room_width - 60);
}

if (hp <= 0) {
    if (!variable_global_exists("zumbis_mortos")) global.zumbis_mortos = 0;
    if (object_index != obj_zumbi_galinha) global.zumbis_mortos += 1;

    instance_destroy();
}
