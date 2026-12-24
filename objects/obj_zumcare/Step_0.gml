// 1. ATIVA A INVESTIDA QUANDO O HP ACABA
if (hp <= 0 && !em_investida) {
    em_investida = true;
    parado = false;
    hp = 99999;
    alarm[0] = -1;
    alarm[1] = -1;
}

// 2. INVESTIDA: ANDA PARA A ESQUERDA E DESTRÓI TUDO
if (em_investida) {
    // Move diretamente pela posição X (ignora speed/hspeed zerados)
    x += vel_investida;

    // Mata qualquer planta no caminho
    var planta = instance_place(x, y, obj_planta_parent);
    if (instance_exists(planta)) {
        instance_destroy(planta);
    }

    // Mata qualquer outro zumbi no caminho (exceto ele mesmo)
    var zumbi = instance_place(x, y, obj_zumbi_parent);
    if (instance_exists(zumbi) && zumbi != id) {
        instance_destroy(zumbi);
    }

    // Remove ao sair da tela pela esquerda
    if (x < -100) {
        instance_destroy();
    }
    exit; // Impede qualquer código abaixo de travar o X dele
}

// 3. VIVO: ENTRA ATÉ x_parada E FICA PARADO LÁ
event_inherited();

if (!parado) {
    x += vel;

    if (x <= x_parada) {
        x = x_parada;
        parado = true;
        vel = 0;
        velocidade_salva = 0;
        hspeed = 0;
        speed = 0;
        alarm[1] = -1;

        if (alarm[0] <= 0) {
            alarm[0] = game_get_speed(gamespeed_fps) * cooldown_ataque;
        }
    }
} else {
    // Travado parado enquanto estiver vivo
    x = x_parada;
    vel = 0;
    velocidade_salva = 0;
    hspeed = 0;
    speed = 0;
}
