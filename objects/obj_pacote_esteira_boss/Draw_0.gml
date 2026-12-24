var tipo_limpo = string_lower(string_trim(string(planta_tipo)));
var dados = undefined;

if (script_exists(planta_obter)) {
    dados = planta_obter(tipo_limpo);
}

var spr_escolhido = noone;

if (!is_undefined(dados) && variable_struct_exists(dados, "sprite") && sprite_exists(dados.sprite)) {
    spr_escolhido = dados.sprite;
} else {
    switch (tipo_limpo) {
        case "disparervilha":
        case "disparaervilha":
            spr_escolhido = Sprite14;
            break;
        case "covaceps":
            spr_escolhido = Sprite75;
            break;
        case "noz":
            spr_escolhido = Sprite23;
            break;
        case "batatamina":
            spr_escolhido = spr_batata_mina_charged;
            break;
        case "duplervilha":
            spr_escolhido = spr_duplervilha;
            break;
        case "ervaespinho":
            spr_escolhido = spr_ervaespinho;
            break;
        case "repelecao":
            spr_escolhido = spr_repele_cao;
            break;
        case "esparabalde":
            spr_escolhido = Sprite32;
            break;
        case "veudenoiva":
            spr_escolhido = Sprite85
            break;
        case "broto":
            spr_escolhido = Sprite92
            break;
        case "enroscacovas":
            spr_escolhido = Sprite105
            break;
        case "trepaervilha":
            spr_escolhido = Sprite130
            break;
        case "morcegarrador":
            spr_escolhido = Sprite101
            break;
        case "triplervilha":
            spr_escolhido = Sprite113
            break;
        case "espinhoguiado":
            spr_escolhido = Sprite122
            break;
    }
}

if (spr_escolhido != noone && sprite_exists(spr_escolhido)) {
    sprite_index = spr_escolhido;
}

draw_self();
