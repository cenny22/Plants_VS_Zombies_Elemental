speed = 0;

// Verifica morte por HP
if (hp <= 0) {
    instance_destroy();
    global.zumbis_mortos++;
    exit;
}

// Se o alvo atual não existe mais, procura a planta mais próxima plantada APÓS o spawn da onça
if (!instance_exists(alvo_ataque)) {
    alvo_ataque = noone;
    var melhor_dist = infinity;

    with (obj_planta_parent) {
        var criada_depois = true;
        if (variable_instance_exists(id, "planta_criada_em")) {
            criada_depois = (planta_criada_em > other.onca_spawn_em);
        }

        if (criada_depois) {
            var d = point_distance(other.x, other.y, x, y);
            if (d < melhor_dist) {
                melhor_dist = d;
                other.alvo_ataque = id;
            }
        }
    }
}

// 1. Se existe uma planta válida como alvo, vai até ela e mata instantaneamente ao tocar
if (instance_exists(alvo_ataque)) {
    var dist = point_distance(x, y, alvo_ataque.x, alvo_ataque.y);

    if (dist <= velocidade_ataque || place_meeting(x, y, alvo_ataque) || distance_to_object(alvo_ataque) <= 6) {
        with (alvo_ataque) {
            instance_destroy();
        }
        alvo_ataque = noone;
    } else {
        var dir = point_direction(x, y, alvo_ataque.x, alvo_ataque.y);
        x += lengthdir_x(velocidade_ataque, dir);
        y += lengthdir_y(velocidade_ataque, dir);
    }
}
// 2. Sem alvo: encontra a fileira [160, 288, 415, 545, 667] mais próxima do Y atual
else {
    var fileira_mais_proxima = fileiras[0];
    var menor_dist_y = abs(y - fileiras[0]);

    for (var i = 1; i < array_length(fileiras); i++) {
        var diff_y = abs(y - fileiras[i]);
        if (diff_y < menor_dist_y) {
            menor_dist_y = diff_y;
            fileira_mais_proxima = fileiras[i];
        }
    }

    if (abs(y - fileira_mais_proxima) > velocidade_retorno) {
        y += sign(fileira_mais_proxima - y) * velocidade_retorno;
        x -= velocidade_normal;
    } else {
        y = fileira_mais_proxima;
        x -= velocidade_normal;
    }
}
