accept_key = keyboard_check_pressed(ord("E"));

txtb_x = view_get_wport(view) - txtb_width - 100;
txtb_y = view_get_hport(view) - txtb_height - 100;

if setup == false
{
	setup = true;
	draw_set_font(fnt_main);
	draw_set_valign(fa_top)
	draw_set_halign(fa_left);
	
	page_number = array_length(text);
	for (var _i = 0; _i < page_number; _i++)
	{
		text_length[_i] = string_length(text[_i]);
		
		text_x_offset[_i] = 44; 
	}
	
}

if draw_char <= text_length[page]
{
	draw_char += text_spd;
	draw_char = clamp(draw_char,0,text_length[page]);
}

if accept_key 
{
	if draw_char = text_length[page]
	{
		if page < page_number -1
		{
			page++
			draw_char = 0
		}
		else
		{
			if dono != noone{dono.state = Pstate.idle}
			instance_destroy();
		}
	}	
	else
	{
		draw_char = text_length[page];	
	}
}

txtb_spr_w = sprite_get_width(txtb_spr)
txtb_spr_h = sprite_get_height(txtb_spr)

draw_sprite_ext(txtb_spr,txtb_img,txtb_x + text_x_offset[page], txtb_y,txtb_width/txtb_spr_w,txtb_height/txtb_spr_h,0,c_white,1)

var _draw_text = string_copy(text[page],1,draw_char);
draw_text_ext(txtb_x + text_x_offset[page] + border,txtb_y + border, string_replace(_draw_text, "ã", "a"), line_step, line_width)

