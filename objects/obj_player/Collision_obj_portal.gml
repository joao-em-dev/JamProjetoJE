// Só viaja no tempo se o portal estiver ativo
if (other.pode_usar == true) {
    
    // Inverte o tempo atual do jogo
    if (global.tempo_atual == "presente") {
        global.tempo_atual = "passado";
    } else {
        global.tempo_atual = "presente";
    }
    
    // Desativa este portal específico e liga um alarme de 2 segundos (120 frames a 60fps)
    other.pode_usar = false;
	// Deixa o portal transparente para avisar que está desativado
    other.image_alpha = 0.3; 
    other.alarm[0] = 300; 
}