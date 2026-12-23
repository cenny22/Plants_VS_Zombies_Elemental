// 1. Herda as variáveis do obj_zumbi_parent
event_inherited();

// 2. Atributos do Zumbi Tarzan
hp = 90;
vel = 2;

// 3. Escolha aleatória de 1 das 5 fileiras
var fileiras = [160, 288, 415, 545, 667];
y_destino = fileiras[irandom(array_length(fileiras) - 1)];

// 4. Sistema de Queda do Céu até a fileira escolhida
estado = "caindo"; // Estados possíveis: "caindo", "andando"
y = y_destino - 180; // Começa acima da fileira no céu (ajuste se quiser começar fora da tela, ex.: -60)
vsp = 8;             // Velocidade de queda
hspeed = 0;
