var cam = view_camera[0];

var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var cam_w = camera_get_view_width(cam);
var cam_h = camera_get_view_height(cam);

if (!surface_exists(light_surf)) { light_surf = surface_create(cam_w, cam_h); }


surface_set_target(light_surf);

draw_clear_alpha(c_black, 0.9);

gpu_set_blendmode(bm_add);
with (obj_light) 
{
	if flickering == true { if flickspd != 0 {flick = sin((get_timer()/1000000*flickspd))*flickstr }
					else { flick = sin(get_timer())*flickstr }}
	else { flick = 0 }
    draw_sprite_ext(spr_light, 0, x - cam_x, y - cam_y, size + flick, size + flick, 0, color, alpha);

}
gpu_set_blendmode(bm_normal);

surface_reset_target();

gpu_set_blendmode_ext(bm_dest_color, bm_zero);
draw_surface(light_surf, cam_x, cam_y);
gpu_set_blendmode(bm_normal);

