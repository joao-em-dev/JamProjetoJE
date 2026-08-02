// iniciando a movimentação do meu personagem

// velocidade de movimento walk
wspeed = 2
//velocidade horizontal
hsp = 0
// velocidade vertical
vsp = 0
// gravidade
grv = 0.3




//controlando meu player

controla_player = function ()
{
	// definindo as variaveis para movimentar o player para a esquerda e direita e pulo
	var _esq = keyboard_check(vk_left) or keyboard_check(ord("A"))
	var _dire = keyboard_check(vk_right) or keyboard_check(ord("D"))
	var _key_jump = keyboard_check_pressed(vk_space); // Barra de espaço para pular
	
	// definindo a velocidade
	var move = _dire - _esq
	// calculando o movimento horizontal
	hsp= move * wspeed
	// Aplicando a gravidade
	vsp = vsp + grv
	
	// Só pula se o bloco abaixo estiver visível, ou seja nao posso pular nos blocos do passado quando estou no presente
	var _bloco_abaixo = instance_place(x, y + 1, obj_colisao);
	if (_bloco_abaixo != noone && _bloco_abaixo.visible) && (_key_jump)
	{
		// essa é minha potencia do pulo
		vsp = -6
	}
	
	// iniciando a colisão horizontal
	var _bloco_hor = instance_place(x + hsp, y, obj_colisao);
	//Só colide se o bloco encontrado estiver visível blocos horizontais ao player
	if (_bloco_hor != noone && _bloco_hor.visible)
	{
		while (true)
		{
			var _proximo_bloco = instance_place(x + sign(hsp), y, obj_colisao);
			if (_proximo_bloco != noone && _proximo_bloco.visible) {
				break; // Se o próximo bloco visível estiver colando, para o loop
			}
			// Aproxima meu player pixel por pixel até encostar
			x = x + sign(hsp);
		}
		// se eu encostei eu paro a velocidade
		hsp = 0; 
	}
	x = x + hsp; // Aplica o movimento horizontal final
	
	// iniciando a colisão vertical
	var _bloco_ver = instance_place(x, y + vsp, obj_colisao);
	//Só colide se o bloco encontrado estiver visível e estiver na vertical
	if (_bloco_ver != noone && _bloco_ver.visible)
	{
	    while (true)
	    {
			var _proximo_bloco_v = instance_place(x, y + sign(vsp), obj_colisao);
			if (_proximo_bloco_v != noone && _proximo_bloco_v.visible) {
				break; // Se o próximo bloco visível estiver colando, para o loop
			}
			// Aproximo o meu player pixel por pixel até encostar no chão/teto
	        y = y + sign(vsp);
	    }
	    vsp = 0; // Para a velocidade ao encostar
	}
	y = y + vsp; // Aplica o movimento vertical final
}
