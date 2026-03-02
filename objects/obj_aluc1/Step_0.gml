velh = maxvelh * image_xscale
if timer > 0 { timer -- }
else { vanish = true }

if place_meeting(x,y,obj_player)
{
	vanish = true
	
}

if vanish = true
{
	image_alpha = lerp(image_alpha,0,.05)
	if image_alpha = 0 {instance_destroy()}
	stepvol = 0
	screens = 0
}
else
{
	var _dist = point_distance(x,y,alvo.x,alvo.y - 32)
	stepvol = (100/_dist  )
	screens = 100/_dist
}


