#region MÁQUINA DE ESTADOS

maquinaestados = function()
{
    switch (estado)
    {
        case "entrando":
            sprite_index = Spr_d_penny;

            // Desce de cima para baixo
            hspeed = 0;
            vspeed = vel_descida;

            // Como 'y' AUMENTA ao descer, usamos >= para parar no ponto desejado
            if (y >= y_parada)
            {
                y = y_parada; // Trava na posição exata
                vspeed = 0;
                hspeed = 0;
                estado = "conversando";
            }
        break;

        case "conversando":
            sprite_index = Spr_d_zumba;
            vspeed = 0;
            hspeed = 0;
        break;
    }
};

visibilidade = function()
{
    // Só fica visível ENQUANTO a fase NÃO começou
    if (variable_global_exists("fase_iniciada") && global.fase_iniciada)
    {
        visible = false;
    }
    else
    {
        visible = true;
    }
};

#endregion

maquinaestados();
visibilidade();
