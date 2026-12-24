// Aplica 40 de dano no zumbi atingido
if (instance_exists(other)) {
    other.hp -= 40;
}

// Destrói o espinho ao acertar o zumbi
other.pisk = 10;
instance_destroy();