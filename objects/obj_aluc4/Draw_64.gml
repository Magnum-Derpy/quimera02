var _dir = point_direction(x,y,alvo.x,alvo.y)
var _x = lengthdir_x(10,_dir)
var _y = lengthdir_y(10,_dir)

var cam_x = camera_get_view_x(view_camera[0]);
var cam_y = camera_get_view_y(view_camera[0]);

var gui_x = (x - cam_x) * 2;
var gui_y = (y - cam_y) * 2;



draw_sprite_ext(spr_light,0,gui_x,gui_y,.3,.3,0,c_black,image_alpha)
draw_sprite_ext(spr_eye,0,gui_x,gui_y,1,1,0,c_white,image_alpha)
draw_sprite_ext(spr_iris,0,gui_x + _x,gui_y + _y,1,1,0,c_white,image_alpha)
