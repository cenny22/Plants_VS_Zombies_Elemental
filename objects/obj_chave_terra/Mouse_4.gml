if (!ativada)
{
    ativada = true;
    global.mundo_terra_desbloqueado = true;
    salvar_progresso_jogo();

    audio_stop_all();

    var som_asset = asset_get_index("VITTORIA");
    if (som_asset != -1 && audio_exists(som_asset))
    {
        som_vittoria = audio_play_sound(som_asset, 10, false);

        if (som_vittoria != -1)
        {
            var duracao_total = audio_sound_length(som_asset);
            var pos_segura = clamp(posicao_inicial_seg, 0, max(0, duracao_total - 0.1));
            audio_sound_set_track_position(som_vittoria, pos_segura);
        }
    }
    else
    {
        room_goto(Room_mapas);
    }
}
