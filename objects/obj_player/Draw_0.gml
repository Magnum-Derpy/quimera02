draw_self()

if equip = false
{
	if state = Pstate.idle
	{
		sprite_index = spr_player_idle	
	}
	else if state = Pstate.move
	{
		sprite_index = spr_player_walk	
	}
	else if state = Pstate.run
	{
		sprite_index = spr_player_run
	}
	else if state = Pstate.crounch
	{
		sprite_index = spr_player_crounch	
	}
	else if state = Pstate.crounchmove
	{
		sprite_index = spr_player_crounchmove	
	}
	else if state = Pstate.ladder
	{
		sprite_index = spr_player_ladder	
	}
}
else
{
	if aiming = false
	{
		if state = Pstate.idle
		{
			if global.filtro = false { sprite_index = spr_player_idle_google }
			else { sprite_index = spr_player_idle_eq }
		}
		else if state = Pstate.move
		{
			if global.filtro = false { sprite_index = spr_player_walk_google }
			else { sprite_index = spr_player_walk_eq }
		}
		else if state = Pstate.run
		{
			if global.filtro = false { sprite_index = spr_player_run_google }
			else { sprite_index = spr_player_run_eq }
		}
		else if state = Pstate.crounch
		{
			if global.filtro = false { sprite_index = spr_player_crounch_google }
			else { sprite_index = spr_player_crounch_eq	}
		}
		else if state = Pstate.crounchmove
		{
			if global.filtro = false { sprite_index = spr_player_crounchmove_google }
			else { sprite_index = spr_player_crounchmove_eq	}
			
			draw_rectangle (x - 16 ,y - sprite_height - 20,x + 16, y - sprite_height, false)
			
		}
		else if state = Pstate.ladder
		{
			if global.filtro = false { sprite_index = spr_player_ladder_google }
			else { sprite_index = spr_player_ladder_eq	}
		}
	}
	else
	{
		if state = Pstate.idle
		{
			
			sprite_index = spr_player_idle_aim;
			
		}
		else if state = Pstate.move
		{
			
			sprite_index = spr_player_walk_aim;
		
		}
		else if state = Pstate.run
		{
			
			sprite_index = spr_player_run_aim;
		
		}
		else if state = Pstate.crounch
		{
			
			sprite_index = spr_player_crounch_aim;
			
		}
		else if state = Pstate.crounchmove
		{
			
			sprite_index = spr_player_crounchmove_aim;
		
		}
	}
	
}

if aiming = true or draw_aim_timer > 0	
	{
		if state = Pstate.idle or state = Pstate.move or state = Pstate.run 
		{			
			if global.filtro = false	{ draw_sprite_ext(spr_aim_head,dir,x + image_xscale,y - 45,1,1,0,c_white,1) }
			else						{ draw_sprite_ext(spr_aim_head_goog,dir,x + image_xscale,y - 45,1,1,0,c_white,1) }
			draw_sprite_ext(spr_aim_arm,dir,x - 5 * image_xscale,y - 40,1,1,0,c_white,1)
		}
		else if state = Pstate.crounch or state = Pstate.crounchmove	
		{
			if global.filtro = false	{ draw_sprite_ext(spr_aim_head,dir,x + 3 * image_xscale,y - 28,1,1,0,c_white,1) }
			else						{ draw_sprite_ext(spr_aim_head_goog,dir,x + 3 * image_xscale,y - 28,1,1,0,c_white,1) }
			draw_sprite_ext(spr_aim_arm,dir,x - 5 * image_xscale,y - 26,1,1,0,c_white,1)
		}
	}

//if state = Pstate.run{image_speed = 1.5}
//else {image_speed = 1;}