/// @description Insert description here
// You can write your code in this editor
draw_set_font(FontTeste)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
if(!instance_exists(obj_pizzi_arduinos) and !instance_exists(obj_pizzi_desenhos))
{

	draw_text(room_width/2, room_height/2, "PERDEU")
	draw_text(room_width/2, room_height/2 + 100, "Aperte R para Recomecar")
	
	if(keyboard_check_pressed(ord("R")))
	{
		room_restart()
	}
}