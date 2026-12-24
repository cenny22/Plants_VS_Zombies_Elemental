if (ativada)
{
    // Faz a chave crescer continuamente enquanto a música toca
    if (image_xscale < escala_maxima)
    {
        image_xscale = min(escala_maxima, image_xscale + velocidade_crescimento);
        image_yscale = min(escala_maxima, image_yscale + velocidade_crescimento);
    }

    // Quando a música VITTORIA acabar, vai para Room_mapas
    var musica_ainda_tocando = false;
    if (som_vittoria != noone)
    {
        musica_ainda_tocando = audio_is_playing(som_vittoria);
    }
    else
    {
        var som_asset = asset_get_index("VITTORIA");
        if (som_asset != -1 && audio_exists(som_asset))
        {
            musica_ainda_tocando = audio_is_playing(som_asset);
        }
    }

    if (!musica_ainda_tocando)
    {
        room_goto(Room_mapas);
    }
}
