var _player = instance_place(x,y,obj_player)
if _player != noone
{
	if spawn = 1
	{
		var _inst = instance_create_layer(1700,1028 - 40 ,layer,obj_ent_quimera)	
		_inst.state = Estate.chase
		_inst.alvo = _player
		instance_destroy()
	}
	else if spawn = 2
	{
		audio_play_sound(snd_terror03,1,true,.05)
		var _inst = instance_create_layer(135,500 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 4 
		_inst.state = Estate.chase
		_inst.alvo = _player
		instance_destroy()
	}
	else if spawn = 3
	{
		var _inst = instance_create_layer(3355,569 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 4 
		_inst.state = Estate.chase
		_inst.alvo = _player
		instance_destroy()
	}
	else if spawn = 4
	{
		var _inst = instance_create_layer(2952,544 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 4 
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(3891,570 ,layer,obj_ent_quimera)
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		instance_destroy()
	}
	else if spawn = 5
	{
		var _inst = instance_create_layer(4104,561 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 4 
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(4290,561 ,layer,obj_ent_quimera)
		_inst.state = Estate.chase
		_inst.alvo = _player
		instance_destroy()
	}
	else if spawn = 6
	{
		var _inst = instance_create_layer(5160,574 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 4
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(4467,574 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 3.3
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(4343,574 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 3.3
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(4260,572 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 3.3
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(4166,572 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 3.3
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		var _inst = instance_create_layer(4086,572 ,layer,obj_ent_quimera)
		_inst.maxvelhr = 3.3
		_inst.state = Estate.chase
		_inst.alvo = _player
		
		instance_destroy()
	}

} 