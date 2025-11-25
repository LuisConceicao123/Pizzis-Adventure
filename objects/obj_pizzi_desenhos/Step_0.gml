/// @description Insert description here
// You can write your code in this editor

if(target == true)
{

	var left = keyboard_check(ord("A")); // Input para a esquerda
	var right = keyboard_check(ord("D")); // Input para a direita

	var dash = keyboard_check_pressed(vk_shift)
	var jump = keyboard_check_pressed(vk_space);// Input para saltar
	var move = right - left; /* Vai indicar se o personagem anda para a direita ou para a esquerda dependendo do input (1 = direita; 0 = parado; -1 = esquerda)*/


	#region //Colisão escadas

	var move_stair = keyboard_check(ord("W")) - keyboard_check(ord("S"))

	if place_meeting(x , y+ vspd, obj_stair)
	{
	
		isLadder = true

	} 
	else
	{
		isLadder = false
	}

	if(isLadder)
	{
		vspd = 0
	
		if(move_stair == 1){vspd = -6}
		if(move_stair == -1){vspd = 6}
	}

	#endregion

	#region //Colisão botão

	if(place_meeting(x, y + sign(vspd), obj_btn_room))
	{
		obj_btn_room.pressed = true
	}

	#endregion

	#region //Colisão e movimento

	hspd = move * walkspd; // Muda a direção do personagem
	/*dashDuration = max(dashDuration - 1, 0)


	if(collision_line(x, y, x + (20 * move), y - 50, obj_colidor, false, false))
	{
		can_dash = false
	}
	else
	{
		can_dash = true
	}


	if(dash and move != 0 and can_dash = true)
	{
		dashDuration = 30
		hspd = move * dashSpd
	}*/

	if(hspd != 0)
	{
		image_xscale = move
	}



	if(!isLadder)
	{
		vspd += grv; // Aplica gravidade
	}
	if(jump and place_meeting(x, y + 1, obj_colidor))
	{
		audio_play_sound(jumpsound, 1, false)
	    vspd = -7;

	} // Faz o personagem saltar

	if(place_meeting(x , y+ vspd, obj_colidor))
	{
	    while !place_meeting(x , y + sign(vspd), obj_colidor)
	    {
	        y += sign(vspd);
	    } // Aproxima o personagem o mais próximo possível do chão
   
   
	
	    vspd = 0;
	
        
	} // Se o personagem tiver em colisão com o chão ele para


	// Se o personagem tiver em colisão com a parede ele para
	if(place_meeting(x + hspd, y, obj_colidor))
	{

		while(!place_meeting(x + sign(hspd), y, obj_colidor))
		{
		    x += sign(hspd)
			  
		}
		if(instance_exists(obj_box))
		{
			var box = instance_place(x + hspd, y, obj_box)

			if(box != noone)
			{
				if(place_meeting(x + hspd, y, obj_box) and box.pushable == false)
				{
					hspd = 0
				}
			}
			else
			{
				hspd = 0
			}
		}
		else
		{
			hspd = 0
		}
	
	

	
  
	}
	if(place_meeting(x + hspd, y, obj_btn_room) and obj_btn_room.pressed == false)
	{

		while !place_meeting(x + sign(hspd), y, obj_btn_room)
		{
		    x += sign(hspd)
			  
		} 
		hspd = 0

	  
	}

	if(instance_exists(obj_box))
	{
		var box = instance_place(x + hspd, y, obj_box)

		if(box != noone)
		{
			if(place_meeting(x + hspd, y, box) and box.pushable == true)
			{
				hspd /= 2
				box.hspd = hspd
		
			}
		}
		else
		{
			obj_box.hspd = 0
		}
	}







	y += vspd // Move o personagem para cima e baixo
	if(win == false)
	{
		x += hspd; // Move o personagem para os lados
	}
	#endregion
}