/// @description Catálogo único das plantas jogáveis.
/// Para adicionar uma planta comum, crie aqui uma ficha com os mesmos campos.

function plantas_criar_catalogo()
{
    return {
        disparervilha: {
            nome: "Disparervilha",
            descricao: "Dispara ervilhas á longa distância que causam 20 pontos de dano",
            objeto: obj_disparervilha,
            sprite: object_get_sprite(obj_disparervilha),
            custo: 100,
            recarga: 7.5,
            desbloqueada_inicial: true
        },
        girassol: {
            nome: "Girassol",
            descricao: "Gera sóis de tempos em tempos",
            objeto: obj_girassol,
            sprite: object_get_sprite(obj_girassol),
            custo: 50,
            recarga: 7.5,
            desbloqueada_inicial: 1
        },
        noz: {
            nome: "Noz",
            descricao: "Uma barreira com muita vida.",
            objeto: obj_noz_obstaculo,
            sprite: object_get_sprite(obj_noz_obstaculo),
            custo: 50,
            recarga: 15.0,
            desbloqueada_inicial: 1
        },
        ervaespinho: {
            nome: "Erva Espinho",
            descricao: "Ignorada pelos zumbis, os zumbis passam por cima dela e recebem dano, pode matar instantâneamente zumbis no arbusto e galinhas",
            objeto: obj_ervaespinho,
            sprite: object_get_sprite(obj_ervaespinho),
            custo: 100,
            recarga: 7.5,
            desbloqueada_inicial: 1
        },
        batatamina: {
            nome: "Batata Mina",
            descricao: "Demanda tempo para carregar, mas explode qualquer um que toque",
            objeto: obj_batatamina,
            sprite: spr_batata_mina_charged,
            custo: 25,
            recarga: 20.0,
            desbloqueada_inicial: 1
        },
        esparabalde: {
            nome: "Esparabalde",
            descricao: "Retira o cone de qualquer zumbi que o toque, também tira baldes e outras armaduras, mas se destrói",
            objeto: obj_esparabalde,
            sprite: object_get_sprite(obj_esparabalde),
            custo: 75,
            recarga: 15.0,
            desbloqueada_inicial: 1
        },
        repelecao: {
            nome: "Repele-Cão",
            descricao: "Repele quaisquer zumbis que sejam animais",
            objeto: obj_repele_cao,
            sprite: object_get_sprite(obj_repele_cao),
            custo: 75,
            recarga: 15.0,
            desbloqueada_inicial: 1
        },
        duplervilha: {
            nome: "Duplervilha",
            descricao: "Dispara 2 ervilhas á longa distância que causam 20 pontos de dano",
            objeto: obj_duplervilha,
            sprite: object_get_sprite(obj_duplervilha),
            custo: 175,
            recarga: 10.0,
            desbloqueada_inicial: 1
        },
        covaceps: {
            nome: "Covaceps",
            descricao: "Pode contaminar covas, disparando tiros de longa distância que causam 40 pontos de dano, além de ser indestrutível",
            objeto: obj_cova_infectada,
            sprite: object_get_sprite(obj_covaceps),
            custo: 50,
            recarga: 90.0,
            desbloqueada_inicial: 1
        },
        veudenoiva: {
            nome: "Véu de Noiva",
            descricao: "Uma planta de curto alcance com alto dano, mas caso o zumbi começe a comer ela, ela se cobre em seu véu, parando o ataque e virando uma barreira",
            objeto: obj_veudenoiva,
            sprite: object_get_sprite(obj_veudenoiva),
            custo: 150,
            recarga: 7.5,
            desbloqueada_inicial: 1
        },
        broto: {
            nome: "Broto Florescedor",
            descricao: "É pequeno e causa pouco dano, mas seu dano aumenta para cada planta que tenha ao seu redor, chegando até 80 pontos de dano",
            objeto: obj_brotoflorescedor,
            sprite: object_get_sprite(obj_brotoflorescedor),
            custo: 75,
            recarga: 5.0,
            desbloqueada_inicial: 1
        },
        morcegarrador: {
            nome: "Morcegarrador",
            descricao: "Paraliza todos os zumbis dentro de sua área por um longo período e some",
            objeto: obj_morcegarrador,
            sprite: object_get_sprite(obj_morcegarrador),
            custo: 100,
            recarga: 40.0,
            desbloqueada_inicial: 1
        },
        enroscacovas: {
            nome: "Enroscacovas",
            descricao: "Pode ser plantado sobre covas, ao fazer isso, solta um gás a sua frente que lerda os zumbis, além disso, tem chance de puxa-los para baixo da terra",
            objeto: obj_enroscacovas_cova,
            sprite: object_get_sprite(obj_enroscacovas_cova),
            custo: 50,
            recarga: 20.0,
            desbloqueada_inicial: 0
        },
        triplervilha: {
            nome: "Triplervilha",
            descricao: "Dispara ervilhas na sua fileira e nas duas adjacentes á longa distância que causam 20 pontos de dano",
            objeto: obj_triplervilha,
            sprite: object_get_sprite(obj_triplervilha),
            custo: 275,
            recarga: 15.0,
            desbloqueada_inicial: 0
        },
        espinhoguiado: {
            nome: "Espinho Guiado",
            descricao: "Lança espinhos teleguiados no zumbi mais próximo",
            objeto: obj_espinhoguiado,
            sprite: object_get_sprite(obj_espinhoguiado),
            custo: 250,
            recarga: 15.0,
            desbloqueada_inicial: 0
        },
        trepaervilha: {
            nome: "Trepaervilha",
            descricao: "Uma disparervilha que pode ser plantada sobre outras plantas, caso esteja posicionada sobre outra ervilha, passa a atirar tiros de 80 pontos de dano",
            objeto: obj_trepaervilha,
            sprite: object_get_sprite(obj_trepaervilha),
            custo: 125,
            recarga: 15.0,
            desbloqueada_inicial: 0
        },
        soprogumelo: {
            nome: "Soprinho",
            descricao: "um atirador de curto alcance de dano neutro, some depois de 60 segundos, mas não tem custo, ele não é lindo?",
            objeto: obj_soprogumelo,
            sprite: object_get_sprite(obj_soprogumelo),
            custo: 0,
            recarga: 5.0,
            desbloqueada_inicial: 0
        },
    };
}

function planta_obter(_id)
{
    if (!variable_global_exists("plantas") || !variable_struct_exists(global.plantas, _id)) {
        return undefined;
    }

    return variable_struct_get(global.plantas, _id);
}

function planta_obter_por_objeto(_objeto)
{
    if (!variable_global_exists("plantas")) {
        return undefined;
    }

    var ids = variable_struct_get_names(global.plantas);
    for (var i = 0; i < array_length(ids); i++) {
        var planta = variable_struct_get(global.plantas, ids[i]);
        if (planta.objeto == _objeto) {
            return planta;
        }
    }

    return undefined;
}

function plantas_inicializar_desbloqueios()
{
    if (!variable_global_exists("plantas_liberadas")) {
        global.plantas_liberadas = ds_map_create();
    }

    var ids = variable_struct_get_names(global.plantas);
    for (var i = 0; i < array_length(ids); i++) {
        var id_planta = ids[i];
        if (!ds_map_exists(global.plantas_liberadas, id_planta)) {
            var planta = variable_struct_get(global.plantas, id_planta);
            ds_map_add(global.plantas_liberadas, id_planta, planta.desbloqueada_inicial);
        }
    }
}
