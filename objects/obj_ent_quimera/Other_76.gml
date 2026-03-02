scr_broadcast(id,"footstep",function()
{
	audio_play_sound(snd_step05,1,false,stepvol - .2,0,random_range(.95,1.05))
	scr_screenshake(screens,1)
}) 