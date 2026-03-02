

if global.filtro = true
{
	
   var cam = view_camera[0];

    var cam_x = camera_get_view_x(cam);
    var cam_y = camera_get_view_y(cam);
    var cam_w = camera_get_view_width(cam);
    var cam_h = camera_get_view_height(cam);

    gpu_set_blendmode_ext(bm_dest_color, bm_zero);

    draw_set_alpha(0.6);
    draw_set_color(make_color_rgb(120,255,120));

    draw_rectangle(cam_x, cam_y, cam_x + cam_w, cam_y + cam_h, false);
	draw_set_colour(c_white)
    draw_set_alpha(1);
    gpu_set_blendmode(bm_normal);

}

		