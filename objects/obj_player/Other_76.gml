scr_broadcast(id ,"footstep" , function() 
{ 
	var _inst = instance_place(x,y+1,obj_block)
	if _inst != noone
	{
		if _inst.material = "stone"
		{
			audio_play_sound(snd_step02,10,false,.5,0,random_range(.95 , 1.05)) 
		}
		else if _inst.material = "metal"
		{
			audio_play_sound(snd_step01,10,false,.5,0,random_range(.95 , 1.05))	
		}
		else if _inst.material = "concrete"
		{
			audio_play_sound(snd_step06,10,false,.5,0,random_range(.95 , 1.05))	
		}
		else if _inst.material = "train"
		{
			audio_play_sound(snd_step05,10,false,.5,0,random_range(.95 , 1.05))		
		}
	}
	
}) 

scr_broadcast(id,"climb",function(){audio_play_sound(snd_step01,1,false,1,0,random_range(.95,1.05))})