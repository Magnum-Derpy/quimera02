if dialogo = true
{
	var _inst = instance_create_layer(x,y,layer,obj_textbox)
	_inst.dono = pedinte
	if text0 != ""	{ _inst.text[0] = text0 }
	if text1 != ""	{ _inst.text[1] = text1 }
	if text2 != ""	{ _inst.text[2] = text2 }
	if text3 != ""	{ _inst.text[3] = text3 }
	if text4 != ""	{ _inst.text[4] = text4 }
	
	
	if sound != noone and soundplay = false
	{ 
		audio_play_sound(sound,1,false,vol)
		soundplay = true
	}
	
	
	
	if equiphold = true {pedinte.equip = true}
	if unico = true {instance_destroy()}
	
	dialogo = false
	pedinte = noone
	soundplay = false
	
}