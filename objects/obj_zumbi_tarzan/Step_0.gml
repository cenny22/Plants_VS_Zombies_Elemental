// ==========================================================
// 1. ESTADO DE QUEDA (Caindo do Céu até a fileira)
// ==========================================================
if (estado == "caindo") {
    y += vsp;

    if (y >= y_destino) {
        y = y_destino;
        estado = "andando";

        // Anda reto para a esquerda após pousar na fileira
        hspeed = -vel;
    }

    exit;
}

// ==========================================================
// 2. ESTADO NORMAL (Andando reto na fileira)
// ==========================================================
y = y_destino;
hspeed = -vel;

event_inherited();

if (hp <= 0) {
    instance_destroy();
    global.zumbis_mortos++;
}
