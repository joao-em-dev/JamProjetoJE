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

// 2. Acorda TODO MUNDO antes de aplicar a regra
// É necessário reativar tudo para o GameMaker encontrar as camadas de novo
instance_activate_all();

// 3. Pega os nomes exatos das suas camadas (Ajuste os nomes entre aspas se necessário)
var camada_passado = layer_get_id("passado");
var camada_presente = layer_get_id("presente");

// 4. Manda a camada certa dormir baseado no tempo atual
if (global.tempo_atual == "presente") {
    // Se estamos no presente, os objetos do passado dormem
    instance_deactivate_layer(camada_passado);
} else {
    // Se estamos no passado, os objetos do presente dormem
    instance_deactivate_layer(camada_presente);
}