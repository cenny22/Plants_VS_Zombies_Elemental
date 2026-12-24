var tipo_limpo = string_lower(string_trim(string(planta_tipo)));
var dados = undefined;

if (script_exists(planta_obter)) {
    dados = planta_obter(tipo_limpo);
}

var obj_index = noone;

if (!is_undefined(dados) && variable_struct_exists(dados, "objeto") && object_exists(dados.objeto)) {
    obj_index = dados.objeto;
} else {
    var nome_fallback = "obj_" + tipo_limpo;

    switch (tipo_limpo) {
        case "disparervilha":
        case "disparaervilha":
            nome_fallback = "obj_disparervilha";
            break;
        case "noz":
            nome_fallback = "obj_noz_obstaculo";
            break;
        case "repelecao":
            nome_fallback = "obj_repepe_cao";
            break;
        case "enroscacovas":
            // Ajuste caso o nome do objeto no seu projeto seja obj_enroscacova
            nome_fallback = object_exists(asset_get_index("obj_enroscacovas")) ? "obj_enroscacovas" : "obj_enroscacova";
            break;
    }

    obj_index = asset_get_index(nome_fallback);
}

if (object_exists(obj_index)) {
    global.planta_selecionada = obj_index;
    global.barra_selecionada = noone;
    global.pacote_atual_esteira = id;
    selecionado = true;
} else {
    show_debug_message("ERRO esteira: objeto nao encontrado para tipo: " + string(planta_tipo));
}
