/// @description Insert description here
// You can write your code in this editor

vspd += grv

if(place_meeting(x , y+ vspd, obj_floor))
{
    while !place_meeting(x , y + sign(vspd), obj_floor)
    {
        y += sign(vspd);
    } // Aproxima o personagem o mais próximo possível do chão
	
	vspd = 0;
	
        
}

if(place_meeting(x + hspd, y, obj_floor))
{

	while(!place_meeting(x + sign(hspd), y, obj_floor))
	{
	    x += sign(hspd)
			  
	} 
	hspd = 0
	pushable = false
	sprite_index = spr_box_blocked
}

x += hspd
y += vspd

