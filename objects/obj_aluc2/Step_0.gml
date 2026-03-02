if collision_circle(x,y,50,obj_player,false,true)
{
	vanish = true
}
if timer > 0 { timer -- }
else { vanish = true }
if vanish = true
{
	image_alpha = lerp(image_alpha,0,.05)	
	if image_alpha = 0 {instance_destroy()}
}
else
{
	if image_alpha != 1 {image_alpha = lerp(image_alpha,1,.05)}
}




var _left = false
var _right = false
var _dist = point_distance(x,y,alvo.x ,alvo.y)


show_debug_message(_dist)
if _dist < 160
{
	if vir = 1{	_left = true }
	else { _right = true }
}
else if _dist > 170
{
	if vir = 1{ _right = true }
	else { _left = true }
}

velh = lerp(velh,(_left - _right) * maxvelh,acel)
velv += grav
