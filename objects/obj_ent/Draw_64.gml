if candiscover == true and global.filtro == true { discovered = true }

if discovered = true{
	
	if global.filtro = true	{
		var cam_x = camera_get_view_x(view_camera[0]);
		var cam_y = camera_get_view_y(view_camera[0]);

		var gui_x = (x - cam_x) * 2;
		var gui_y = (y - cam_y) * 2;

		var _blink = (sin(current_time * 0.005) + 1) * 0.5;
		
		spr_w = sprite_get_width(sprite_index);
		spr_h = sprite_get_height(sprite_index);
		
		gpu_set_blendmode(bm_add);
		draw_sprite(spr_ent_recognition,0,gui_x - spr_w ,gui_y + spr_h );
		draw_sprite(spr_ent_recognition,1,gui_x + spr_w ,gui_y + spr_h );
		draw_sprite(spr_ent_recognition,3,gui_x - spr_w ,gui_y - spr_h );
		draw_sprite(spr_ent_recognition,2,gui_x + spr_w ,gui_y - spr_h );
		draw_sprite_ext(spr_ent_recognition,4,gui_x + spr_w ,gui_y - spr_h - 32,1,1,image_angle,c_white,_blink);
		gpu_set_blendmode(bm_normal);
	}
	
}
