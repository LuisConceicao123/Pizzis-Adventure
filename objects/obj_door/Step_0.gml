/// @description Insert description here
// You can write your code in this editor

if(obj_btn_room.pressed and !open)
{
	image_speed = 2
}

if(image_index == image_number)
{
	sprite_index = spr_door_open
	image_speed = 0
}