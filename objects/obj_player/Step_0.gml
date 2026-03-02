var _left = keyboard_check(ord("A"));
var _right = keyboard_check(ord("D"));
var _up = keyboard_check(ord("W"));
var _down = keyboard_check(ord("S"));
var _interact = keyboard_check_pressed(ord("E"));
var _run = keyboard_check(vk_lshift);
var _visor = keyboard_check(vk_space);
var _ground = place_meeting(x,y + 1,obj_block);
var _ladder = instance_place(x,y,ladders);
var _door = instance_place(x,y,obj_door);
var _doorequip = instance_place(x,y,obj_doorequip);
var _diag = instance_place(x,y,obj_dialogo);
var _prepare = mouse_check_button(mb_right);
var _shot = mouse_check_button_pressed(mb_left);

if state != Pstate.transition and state != Pstate.dialogue { cangrav = true; canvisor = true; canturn = true;}

if canturn = true { if velh != 0 and (_left or _right){ image_xscale = sign(velh); } }
if cangrav = true { velv += grav; }


if state = Pstate.idle
{
	velh = lerp(velh,(_right - _left) * maxvelh,acel);
	dir = point_direction(x - 5,y - 45,mouse_x,mouse_y)
	
	if _left xor _right { state = Pstate.move; }
	else if _down { state = Pstate.crounch; }
	if _ladder and ((_up and _ground) or (_down and !_ground)) and aiming = false { state = Pstate.ladder;}
	if ((_door != noone) or (_doorequip != noone and equip = true)) and (_interact and aiming = false) {state = Pstate.transition}
	if ((_diag != noone) or (_doorequip != noone and equip = false)) and _interact and aiming = false{state = Pstate.dialogue; if _diag != noone { _diag.dialogo = true; _diag.pedinte = id} else if _doorequip != noone { _doorequip.dialogo = true; _doorequip.pedinte = id; }}
}
else if state = Pstate.move
{
	velh = lerp(velh,(_right - _left) * maxvelh,acel);
	dir = point_direction(x - 5,y - 45,mouse_x,mouse_y)
	
	
	if !(_left xor _right) { state = Pstate.idle; }
	else if _run { state = Pstate.run; }
	else if _down { state = Pstate.crounchmove; }
	
}
else if state = Pstate.run
{
	
	velh = lerp(velh,(_right - _left) * maxvelhr,acel);
	dir = point_direction(x - 5,y - 45,mouse_x,mouse_y)
	
	if !_run and (_left xor _right) { state = Pstate.move; }
	if !(_left xor _right) { state = Pstate.idle; }
	else if _down { state = Pstate.crounchmove; }

}
else if state = Pstate.crounch
{
	var _check = !collision_rectangle(x - 16 ,y - sprite_height - 20,x + 16, y - sprite_height,obj_block,false,true)
	
	velh = lerp(velh,(_right - _left) * maxvelh*.9,acel);
	dir = point_direction(x - 5,y - 36,mouse_x,mouse_y)
	
	if !_down and _check { state = Pstate.idle; }
	else if (_left xor _right) {state = Pstate.crounchmove;}

}
else if state = Pstate.crounchmove
{
	
		var _check = !collision_rectangle(x - 16 ,y - sprite_height - 20,x + 16, y - sprite_height,obj_block,false,true)
	
	velh = lerp(velh,(_right - _left)* maxvelh*.9,acel);
	dir = point_direction(x - 5,y - 36,mouse_x,mouse_y)
	
	if !_down and (_left xor _right) and _check { state = Pstate.move; }
	else if !_down and !(_left xor _right) and _check { state = Pstate.idle; }
	else if !(_left xor _right) {state = Pstate.crounch}
	
}
else if state = Pstate.ladder
{
	cangrav = false
	canshoot = false
	velh = lerp(velh,0,acel);
	if _ladder != noone
	{
		var _ladx = _ladder.x + 16
		x = _ladx
	}
	
	velv = (_down - _up) * 2
	if !(_down or _up) {image_speed = 0}
	else if _up and !_down {image_speed = 1}
	else if _down and !_up {image_speed = -1}
	
	if _down and _ground or (_ladder = noone){image_speed = 1; cangrav = true; state = Pstate.idle}
}
else if state = Pstate.transition
{
	velh = lerp(velh,0,acel);
	cangrav = false
	canturn = false
	canshoot = false
	canvisor = false
	if transmoment < 3 { audio_stop_sound(snd_dooropen); audio_play_sound(snd_doorclose,1,false,.5)}
	if transmoment < 10	{ transmoment = lerp(transmoment, 10,0.05) }
	else if transmoment > 8.5 { room_goto(_door.roomto) }
}
else if state = Pstate.dialogue
{
	
	velh = lerp(velh,0,acel);
	cangrav = false
	canturn = false
	canshoot = false
	canvisor = false
	
}
else if state = Pstate.died
{
	if audio = false
	{
	audio_play_sound(snd_terror03,1,false,.05)
	audio = true
	}
	instance_destroy(obj_ent_quimera)
	
	if keyboard_check_pressed(vk_escape) {room_goto(title)}	
	if keyboard_check_pressed(vk_space)	{room_restart()}
}

if equip = true {
	
	if canvisor = true {
		if _visor { 
			battery -= .015
			if filtromomentout <= 0 {
				lightsize = 1.5;
				global.filtro = true
				
			}
		}
		else if !_visor {
			if filtromomentin <= 0 {
				lightsize = 1;
				global.filtro = false
			}
		}
	}
	else { global.filtro = false }
	
	
		if _prepare {
			aiming = true;
			draw_aim_timer = 2
			if canshoot = true and global.filtro == false {		
				if _shot {
					audio_play_sound(snd_shot,1,false,.6)
					var _ld_x = lengthdir_x(32,dir)
					var _ld_y = lengthdir_y(32,dir)
					if state = Pstate.idle or state = Pstate.move or state = Pstate.run {
							var _instproj = instance_create_layer(x - (5 * image_xscale) + _ld_x,(y - 40) + _ld_y,layer,obj_cannonproj)
							_instproj.direction = dir;
							_instproj.image_angle = dir;
							_instproj.image_blend = #e0f0ff;
					}
					else {
							var _instproj = instance_create_layer(x - (5 * image_xscale) + _ld_x,(y - 21) + _ld_y,layer,obj_cannonproj)
							_instproj.direction = dir;
							_instproj.image_angle = dir;
							_instproj.image_blend = #e0f0ff;
						}
					cam.shake_length = 10
					battery = 0
				}
			}
		}
		else { aiming = false; }
		
	
	if battery < 1 and !_visor { canvisor = false }
	else if battery <= 0 { canvisor = false }
	else if battery >= 1 and !_visor{canvisor = true}
	if battery != maxbattery { canshoot = false; battery += 0.01 }
	else { canshoot = true }
	battery = clamp(battery,0,maxbattery)
}
else 
{
	battery = 0
	canshoot = false
	canvisor = false
	aiming = false
}

if global.filtro = true { if filtromomentin >= 0 { filtromomentin-- }; filtromomentout = 15 }
else { if filtromomentout >= 0 { filtromomentout-- }; filtromomentin = 15 }


if aiming = false and draw_aim_timer > 0
{
    draw_aim_timer--;
}


if aluc = 0
{
	
}
else if aluc = 1
{
	//quimera
	if alucspawn = false
	{
		if !place_meeting(x + 500 * image_xscale,y,obj_block)
		{
			var _inst = instance_create_layer(x + 500 * image_xscale,y - sprite_get_height(spr_monster_walk)/2,layer,obj_aluc1)
			_inst.image_xscale = -image_xscale
			_inst.alvo = id
			alucspawn = true
		}
	}
}
else if aluc = 2
{
	//stalker
	if alucspawn = false
	{
		if !place_meeting(x + 200 * image_xscale,y,obj_block)
		{
			var _inst = instance_create_layer(x + 200 * image_xscale,y,layer,obj_aluc2)
			_inst.alvo = id
			_inst.vir = image_xscale
			alucspawn = true
		}
	}
}
else if aluc = 3
{
	//barulho
	if alucspawn = false
	{
		audio_play_sound(
		choose (
		snd_agony01,
		snd_agony02,
		snd_clunks,
		snd_bite,
		snd_glassbreak,
		snd_knife,
		snd_knock,
		snd_roar,
		snd_metalslide,
		snd_metalbang,
		snd_metalclick,
		snd_metalroar,
		snd_metalrubbing,
		snd_laughts,
		snd_scream
		),1,false,0.1,0,.3)	
		alucspawn = true
	}
}
else if aluc = 4
{

	if alucspawn = false
	{
			
		for (var _i = 0; _i <= irandom_range(20,30); _i++)
		{
			var _spawn_x = random_range(0,room_width)
			var _spawn_y = random_range(0,room_height)
			var _cant = [obj_player,obj_aluc4]
			if collision_circle(_spawn_x,_spawn_y,100,_cant,false,false) = noone
			{
				var _inst = instance_create_layer(_spawn_x,_spawn_y,layer,obj_aluc4)
				_inst.alvo = id
			}
			show_debug_message(_i)
			
		}
		show_debug_message("A")
		alucspawn = true
	}
}
else if aluc = 5
{
	if alucspawn = false
	{
		
	
		var _inst = instance_create_layer(x,y,layer,obj_aluc5);
	
		alucspawn = true
	}
}

if !(state = Pstate.dialogue or state = Pstate.transition) and aluccooldown >= 0 { aluccooldown -- }
if aluccooldown < 0 { alucspawn = false; aluc = choose(0,0,0,1,2,2,4,4,5,5,5,5,5,3,3,3); aluccooldown = random_range(0,10) * 60;  }

