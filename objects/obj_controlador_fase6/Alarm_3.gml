#region ALARM 3 — SPAWN DOS 2 GALINHEIROS AOS 23 SEGUNDOS

if (global.fase_iniciada)
{
    // Supondo que você tenha uma função de spawn por fileira ou coordenadas Y fixas das fileiras:
    // Exemplo usando posições Y diretas das fileiras 2 e 4 (ajuste os valores de Y para o seu grid):
    
    var pos_x = room_width + 50; // Nasce na borda direita da tela
    
    // Altura da 1ª Fileira
    var y_fileira1 = 160;   
    // Altura da 2ª Fileira
    var y_fileira2 = 288; 
    // Altura da 3ª Fileira
    var y_fileira3 = 415; 
    // Altura da 4ª Fileira
    var y_fileira4 = 545; 
    // Altura da 5ª Fileira
    var y_fileira5 = 667; 

    // Cria o primeiro cone na 1ª fileira
    instance_create_layer(pos_x, y_fileira1, "Instances", obj_zumbi_cone);
    // Cria o segundo cone na 2ª fileira
    instance_create_layer(pos_x, y_fileira2, "Instances", obj_zumbi_cone);
    // Cria o terceiro cone na 3ª fileira
    instance_create_layer(pos_x, y_fileira3, "Instances", obj_zumbi_cone);
    // Cria o quarto cone na 4ª fileira
    instance_create_layer(pos_x, y_fileira4, "Instances", obj_zumbi_cone);
    // Cria o quinto galinheiro na 5ª fileira
    instance_create_layer(pos_x, y_fileira5, "Instances", obj_zumbi_cone);
}

#endregion