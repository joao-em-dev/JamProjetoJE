// se eu to no passado então meu bloco é visivel e eu consigo colidir com ele, caso contrario
// ele não é visivel e eu passo despercebido.
if (global.tempo_atual == "passado") {
    mask_index = sprite_index; // Ativa a colisão física do bloco
    visible = true;             // Deixa ele visível
} else {
    visible = false;            // Deixa ele invisível
}