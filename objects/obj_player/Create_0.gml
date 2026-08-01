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
	
	// verificação importante, se eu estou no chão e se eu apertei pra pular, então eu 
	// posso pular se estiver colidindo com um obj_colisor
	if (place_meeting(x,y+1, obj_colisao)) && (_key_jump)
	{
		// essa é minha potencia do pulo
		vsp = -6
	}
	
	// iniciando a colisão horizontal
	if (place_meeting(x + hsp, y, obj_colisao))
	{
		while (!place_meeting(x + sign(hsp), y, obj_colisao))
		{
			 // Aproxima meu player pixel por pixel até encostar
			x = x + sign(hsp);
		}
		// se eu encostei eu paro a velocidade
		hsp = 0; 
	}
	x = x + hsp; // Aplica o movimento horizontal final
	
	// iniciando a colisão vertical
// checando se o x e y do meu player + a velocidade vertical está colidindo com um bloco colisor
	if (place_meeting(x, y + vsp, obj_colisao))
	{
	    while (!place_meeting(x, y + sign(vsp), obj_colisao))
	    {
			 // Aproximo o meu player pixel por pixel até encostar no chão/teto
	        y = y + sign(vsp);
	    }
	    vsp = 0; // Para a velocidade ao encostar
	}
	y = y + vsp; // Aplica o movimento vertical final
	
	//y = clamp(y, 0 + sprite_width, room_height)
	// limitando o jogador de sair da room pela esquerda e direita
	x = clamp(x, sprite_width/2, room_width-sprite_width/2)
}