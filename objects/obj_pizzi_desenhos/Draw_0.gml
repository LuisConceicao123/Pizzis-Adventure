/// @description Insert description here
// You can write your code in this editor
draw_self()
draw_set_font(FontTeste)

draw_set_halign(fa_center)
draw_set_valign(fa_middle)
if(place_meeting(x, y, obj_win))
{
	win = true
	draw_text(room_width/2, room_height/2, "PRIMEIRO NIVEL CONCLUIDO")
	draw_text(room_width/2, room_height/2 + 100, "ENTER PARA PROXIMO NIVEL")
	if(keyboard_check_pressed(vk_enter))
	{
		room_goto(rm_win)
	}
}
