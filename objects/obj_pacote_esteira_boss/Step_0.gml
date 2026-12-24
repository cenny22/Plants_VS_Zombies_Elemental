if (!selecionado) {
    y += velocidade_esteira;
}

if (y > room_height + 50) {
    if (variable_global_exists("pacote_atual_esteira") && global.pacote_atual_esteira == id) {
        global.pacote_atual_esteira = noone;
        global.planta_selecionada = noone;
    }
    instance_destroy();
}
