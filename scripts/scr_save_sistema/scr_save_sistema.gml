#macro SAVE_ARQUIVO_JOGO "save_progresso.json"

/// @function salvar_progresso_jogo()
function salvar_progresso_jogo()
{
    // Garante estruturas básicas antes de serializar
    if (!variable_global_exists("vitorias")) global.vitorias = 0;
    if (!variable_global_exists("mundo_terra_desbloqueado")) global.mundo_terra_desbloqueado = false;
    if (!variable_global_exists("plantas") || !is_struct(global.plantas))
    {
        global.plantas = plantas_criar_catalogo();
    }
    plantas_inicializar_desbloqueios();

    // 1. Converte plantas_liberadas (ds_map) -> struct para o JSON
    var struct_plantas = {};
    var ids_plantas = variable_struct_get_names(global.plantas);
    for (var i = 0; i < array_length(ids_plantas); i++)
    {
        var chave_planta = ids_plantas[i];
        var liberada = 0;

        if (ds_exists(global.plantas_liberadas, ds_type_map) && ds_map_exists(global.plantas_liberadas, chave_planta))
        {
            liberada = ds_map_find_value(global.plantas_liberadas, chave_planta) ? 1 : 0;
        }
        else
        {
            var ficha = variable_struct_get(global.plantas, chave_planta);
            liberada = (is_struct(ficha) && variable_struct_exists(ficha, "desbloqueada_inicial")) ? ficha.desbloqueada_inicial : 0;
        }

        variable_struct_set(struct_plantas, chave_planta, liberada);
    }

    // 2. Converte fases_concluidas (ds_map) -> struct para o JSON
    var struct_fases = {};
    if (variable_global_exists("fases_concluidas") && ds_exists(global.fases_concluidas, ds_type_map))
    {
        var chave_atual = ds_map_find_first(global.fases_concluidas);
        while (!is_undefined(chave_atual))
        {
            var concluida = ds_map_find_value(global.fases_concluidas, chave_atual);
            variable_struct_set(struct_fases, string(chave_atual), concluida ? true : false);
            chave_atual = ds_map_find_next(global.fases_concluidas, chave_atual);
        }
    }

    // 3. Monta o pacote completo do save
    var dados_save = {
        vitorias: global.vitorias,
        mundo_terra_desbloqueado: global.mundo_terra_desbloqueado ? true : false,
        plantas_liberadas: struct_plantas,
        fases_concluidas: struct_fases
    };

    var json_texto = json_stringify(dados_save);
    var arquivo = file_text_open_write(SAVE_ARQUIVO_JOGO);
    if (arquivo != -1)
    {
        file_text_write_string(arquivo, json_texto);
        file_text_close(arquivo);
        return true;
    }

    return false;
}

/// @function carregar_progresso_jogo()
function carregar_progresso_jogo()
{
    // Garante estruturas padrão antes de aplicar o save
    if (!variable_global_exists("vitorias")) global.vitorias = 0;
    if (!variable_global_exists("mundo_terra_desbloqueado")) global.mundo_terra_desbloqueado = false;
    if (!variable_global_exists("fases_concluidas") || !ds_exists(global.fases_concluidas, ds_type_map))
    {
        global.fases_concluidas = ds_map_create();
    }
    if (!variable_global_exists("plantas") || !is_struct(global.plantas))
    {
        global.plantas = plantas_criar_catalogo();
    }
    plantas_inicializar_desbloqueios();

    if (!file_exists(SAVE_ARQUIVO_JOGO))
    {
        return false;
    }

    var arquivo = file_text_open_read(SAVE_ARQUIVO_JOGO);
    if (arquivo == -1)
    {
        return false;
    }

    var json_texto = "";
    while (!file_text_eof(arquivo))
    {
        json_texto += file_text_read_string(arquivo);
        file_text_readln(arquivo);
    }
    file_text_close(arquivo);

    if (string_length(string_trim(json_texto)) == 0)
    {
        return false;
    }

    var dados = undefined;
    try
    {
        dados = json_parse(json_texto);
    }
    catch (_erro)
    {
        return false;
    }

    if (!is_struct(dados))
    {
        return false;
    }

    // 1. Vitórias
    if (variable_struct_exists(dados, "vitorias") && is_real(dados.vitorias))
    {
        global.vitorias = dados.vitorias;
    }

    // 2. Desbloqueio do 1º mundo -> 2º mundo
    if (variable_struct_exists(dados, "mundo_terra_desbloqueado"))
    {
        global.mundo_terra_desbloqueado = dados.mundo_terra_desbloqueado ? true : false;
    }

    // 3. Fases concluídas
    if (variable_struct_exists(dados, "fases_concluidas") && is_struct(dados.fases_concluidas))
    {
        ds_map_clear(global.fases_concluidas);
        var chaves_fases = variable_struct_get_names(dados.fases_concluidas);
        for (var f = 0; f < array_length(chaves_fases); f++)
        {
            var nome_fase = chaves_fases[f];
            var valor_fase = variable_struct_get(dados.fases_concluidas, nome_fase) ? true : false;
            ds_map_replace(global.fases_concluidas, nome_fase, valor_fase);
        }
    }

    // 4. Plantas liberadas no catálogo
    if (variable_struct_exists(dados, "plantas_liberadas") && is_struct(dados.plantas_liberadas))
    {
        var ids_catalogo = variable_struct_get_names(global.plantas);
        for (var p = 0; p < array_length(ids_catalogo); p++)
        {
            var id_planta = ids_catalogo[p];
            if (variable_struct_exists(dados.plantas_liberadas, id_planta))
            {
                var status_planta = variable_struct_get(dados.plantas_liberadas, id_planta) ? 1 : 0;
                ds_map_replace(global.plantas_liberadas, id_planta, status_planta);
            }
        }
    }

    return true;
}
