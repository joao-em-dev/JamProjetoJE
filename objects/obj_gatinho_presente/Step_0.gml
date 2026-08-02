// 1. O gatinho do presente só fica visível se o jogador estiver no presente
visible = (global.tempo_atual == "presente");

// 2. Se o jogador estiver no presente, decidimos o comportamento
if (visible) {
    if (obj_gerenciador_escolhas.gatinho_alimentado == true) {
        // Virou Onça Brava
        sprite_index = spr_onca_brava;
        mask_index = spr_onca_brava; // A colisão vira o quadrado da onça
        
        // Se o player encostar na onça, o jogo reinicia
        if (place_meeting(x, y, obj_player)) {
            game_restart();
        }
    } else {
        // Virou Ossos no chão
        sprite_index = spr_ossos_gatinho;
        
        // CORREÇÃO: Em vez de spr_vazia, dizemos que a máscara de colisão é -1
        // No GameMaker, mask_index = -1 remove COMPLETAMENTE a colisão do objeto,
        // mas mantém ele visível na tela! O player vai passar direto sem quicar.
        mask_index = -1; 
    }
}