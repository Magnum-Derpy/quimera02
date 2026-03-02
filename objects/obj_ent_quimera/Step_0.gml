// Inherit the parent event
event_inherited();

var _left = false
var _right = false

if state = Estate.search
{
	giveup = false
	timer_giveup = 60
	if choice = 0
	{
		show_debug_message(0)
	}
	else if choice = 1
	{
		_left = true
		show_debug_message(1)
	}
	else if choice = 2
	{
		_right = true	
		show_debug_message(2)
	}
	
		if place_meeting(x + image_xscale,y,obj_block) and spot <= 0
		{
			timer_choice = 0
		} 
	
	_alvo = collision_circle(x,y,120,obj_player,false,true)
	
	if _alvo != noone 
	{
		state = Estate.chase; alvo = _alvo
	}
}
else if state = Estate.chase
{
	if alvo != noone
	{
		if alvo.x + 20 > x
		{
			_left = true	
		}
		if alvo.x - 20 < x
		{
			_right = true	
		}
		
		if giveup = true
		{
			alvo = noone
		}
		if timer_giveup < 0
		{
			giveup = true
		}
		if place_meeting(x + image_xscale,y,obj_block)
		{
			timer_giveup --
		}
		else 
		{
			timer_giveup = 60	
		}
	}
	else 
	{
		state = Estate.search	
	}
}

var _proj =  instance_place(x,y,obj_cannonproj)
if _proj != noone {{instance_destroy(); instance_destroy(_proj);}}


if state = Estate.search {image_speed = .75; velh = lerp(velh,(_left - _right) * maxvelh,.1)}
else if state = Estate.chase {image_speed = 1; velh = lerp(velh,(_left - _right) * maxvelhr,.1)}
velv += grav

if place_meeting(x + image_xscale,y,obj_block) and spot > 0{spot --}
else if !place_meeting(x + image_xscale,y,obj_block){ spot = 15}

if !(_left or _right) or spot <= 0 { sprite_index = spr_monster_idle; }
else if velh != 0 and (_left or _right) { image_xscale = sign(velh); sprite_index = spr_monster_walk;  }


if timer_choice > 0 and state != Estate.chase
{
	timer_choice --	
}
else
{
	if state = Estate.search {choice = choose(0,1,1,2,2)}
	timer_choice = random_range(2,3) * 60
	show_debug_message("troca")
}

if sndplay = true
{
	if state = Estate.chase
	{
		audio_play_sound(snd_quimera01,1,false,stepvol)
	}
	else
	{
		audio_play_sound(snd_quimera02,1,false,stepvol)
	}
	sndcooldown = random_range(3,6) * 60
	sndplay = false
}
else
{
	sndcooldown--
	if sndcooldown <= 0
	{
		sndplay = true	
	}
}

var _dist = point_distance(x,y,obj_player.x,obj_player.y - 32)
if _dist < 400
{
	stepvol = (100/_dist  )
	screens = 100/_dist
}
else
{
	stepvol = 0
	screens = 0
}

