// Só aparece no passado
visible = (global.tempo_atual == "passado");

// Se o jogador estiver perto, tiver a moeda e apertar o botão de ação (ex: 'E')
if (visible && distance_to_object(obj_player) < 20 && global.tem_moeda) {
    if (keyboard_check_pressed(ord("E"))) {
		show_message("comeu")
        obj_gerenciador_escolhas.gatinho_alimentado = true;
        obj_gerenciador_escolhas.pontos_redencao += 1; // Alimentar o gato é bom
        global.tem_moeda = false; // Gasta a moeda
        // Opcional: Mudar a sprite do gato para comendo
    }
}