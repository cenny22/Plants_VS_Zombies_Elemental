if (variable_global_exists("bloqueio_plantio_fase21") && global.bloqueio_plantio_fase21)
{
    exit;
}


// ============================================================
// OBJ_QUADRADO_GRID — LEFT PRESSED
// PLANTAR A PLANTA SELECIONADA (PERMITE MÚLTIPLAS PLANTAS)
// ============================================================

if (!variable_global_exists("planta_selecionada"))
{
    exit;
}

if (global.planta_selecionada == noone)
{
    exit;
}

// ============================================================
// OBJETO DA PLANTA
// ============================================================

var objeto_planta = global.planta_selecionada;

if (!object_exists(objeto_planta))
{
    exit;
}

// ============================================================
// DESCOBRIR QUAL PLANTA É
// ============================================================

var dados = planta_obter_por_objeto(objeto_planta);

if (is_undefined(dados))
{
    exit;
}

// ============================================================
// VERIFICAR SE VEIO DA ESTEIRA
// ============================================================

var veio_da_esteira = (variable_global_exists("pacote_atual_esteira") && instance_exists(global.pacote_atual_esteira))
    || (variable_global_exists("modo_esteira") && global.modo_esteira && global.barra_selecionada == noone);

// ============================================================
// VERIFICAR SÓIS (APENAS QUANDO NÃO VIER DA ESTEIRA)
// ============================================================

if (!veio_da_esteira)
{
    if (!variable_global_exists("sois"))
    {
        exit;
    }

    if (global.sois < dados.custo)
    {
        exit;
    }
}

// ============================================================
// REGRA ESPECIAL (COVACEPS E ENROSCACOVA): SÓ SOBRE COVA
// ============================================================

var precisa_de_cova = (objeto_planta == obj_cova_infectada)
    || (object_exists(obj_enroscacovas_cova) && objeto_planta == obj_enroscacovas_cova);

if (precisa_de_cova)
{
    // Procura cova na posição exata do quadrado ou sobreposta ao quadrado
    var cova_alvo = instance_position(x, y, obj_cova_sono);

    if (cova_alvo == noone)
    {
        cova_alvo = instance_place(x, y, obj_cova_sono);
    }

    // Se não houver cova neste quadrado, não permite plantar no chão
    if (cova_alvo == noone)
    {
        exit;
    }

    // Destrói a cova antes de criar a planta no lugar
    instance_destroy(cova_alvo);
}

// ============================================================
// CRIAR PLANTA CENTRALIZADA
// ============================================================

var planta_criada = instance_create_layer(
    x,
    y,
    "Instances",
    objeto_planta
);

if (planta_criada == noone)
{
    exit;
}

// Garantir origem no centro
planta_criada.image_xoffset = 0;
planta_criada.image_yoffset = 0;

// ============================================================
// DESCONTAR SÓIS OU CONSUMIR PACOTE DA ESTEIRA
// ============================================================

if (!veio_da_esteira)
{
    global.sois -= dados.custo;
}
else if (variable_global_exists("pacote_atual_esteira") && instance_exists(global.pacote_atual_esteira))
{
    instance_destroy(global.pacote_atual_esteira);
    global.pacote_atual_esteira = noone;
}

// ============================================================
// PREPARAR TIMER DE MONITORAMENTO (0.05 SEGUNDOS)
// ============================================================

if (!variable_instance_exists(self, "timer_cooldown_pendente")) 
{
    timer_cooldown_pendente = -1;
}

timer_cooldown_pendente = 0.05 * room_speed; 
planta_recente_id = planta_criada;
planta_recente_dados = dados;
planta_recente_barra = global.barra_selecionada;

// ============================================================
// LIMPAR SELEÇÃO
// ============================================================

global.planta_selecionada = noone;
global.barra_selecionada = noone;

if (instance_exists(obj_barra_lateral))
{
    with (obj_barra_lateral)
    {
        cancelar_planta();
    }
}
