event_inherited(); // Herda as variáveis do zumbi pai

hp = 100;
speed = 0; // Movimento controlado manualmente no Step
velocidade_ataque = 20;
velocidade_normal = 0.5;
velocidade_retorno = 6; // Velocidade ao alinhar na fileira
alvo_ataque = noone;
eh_animal = true;

// Momento em que a onça entrou na sala
onca_spawn_em = current_time;

// Lista com a altura Y exata das 5 fileiras
fileiras = [160, 288, 415, 545, 667];

// Alinha inicialmente na fileira mais próxima do Y onde a onça nasceu
var linha_inicial = fileiras[0];
var menor_diff = abs(y - fileiras[0]);

for (var i = 1; i < array_length(fileiras); i++) {
    var diff = abs(y - fileiras[i]);
    if (diff < menor_diff) {
        menor_diff = diff;
        linha_inicial = fileiras[i];
    }
}

y = linha_inicial;
