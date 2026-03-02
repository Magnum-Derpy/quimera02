#macro view view_camera[0]
camera_set_view_size(view,view_width,view_height)

shake_length *= shake_decease

if instance_exists(obj_player)
{
	var _x = obj_player.x - view_width/2 
	var _y = obj_player.y - view_height/2 - view_height/11 
	
	var _camx = camera_get_view_x(view)
	var _camy = camera_get_view_y(view)

	var _finalx = lerp(_camx,_x,.1)
	var _finaly = lerp(_camy,_y,.1)
	
	var _shakex = lengthdir_x(shake_length,random(359))
	var _shakey = lengthdir_y(shake_length,random(359))
	
	camera_set_view_pos(view,clamp(_finalx,0,room_width - view_width) + _shakex,clamp(_finaly,0,room_height - view_height) + _shakey);
}
else 
{
	camera_set_view_pos(view,0,0);	
}
