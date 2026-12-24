global.pa_selecionada = false;
randomize(); // Força o GameMaker a gerar uma semente totalmente nova a cada execução

//====================================================================
// CONTROLADOR GERAL DE SALVAMENTO E PROGRESSO
//====================================================================

// Valores padrão iniciais caso não exista arquivo de save ainda
if (!variable_global_exists("vitorias")) {
    global.vitorias = 0;
}

if (!variable_global_exists("mundo_terra_desbloqueado")) {
    global.mundo_terra_desbloqueado = false;
}

if (!variable_global_exists("fases_concluidas") || !ds_exists(global.fases_concluidas, ds_type_map)) {
    global.fases_concluidas = ds_map_create();
}

if (!variable_global_exists("plantas_escolhidas") || !ds_exists(global.plantas_escolhidas, ds_type_list)) {
    global.plantas_escolhidas = ds_list_create();
}

// Catálogo e desbloqueios vivem em um único lugar
global.plantas = plantas_criar_catalogo();
plantas_inicializar_desbloqueios();

// Carrega o progresso salvo (se existir) por cima dos padrões
carregar_progresso_jogo();

global.barra_selecionada = noone;
global.planta_selecionada = noone;
