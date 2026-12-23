var tipo_limpo = string_lower(string_trim(string(planta_tipo)));
var dados = planta_obter(tipo_limpo);

var obj_index = noone;
if (!is_undefined(dados) && variable_struct_exists(dados, "objeto")) {
    obj_index = dados.objeto;
} else {
    // Fallback caso algum nome tenha variação no catálogo
    var nome_fallback = "obj_" + tipo_limpo;
    if (tipo_limpo == "disparervilha" || tipo_limpo == "disparaervilha") nome_fallback = "obj_disparervilha";
    else if (tipo_limpo == "noz") nome_fallback = "obj_noz_obstaculo";
    else if (tipo_limpo == "repelecao") nome_fallback = "obj_repepe_cao";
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
