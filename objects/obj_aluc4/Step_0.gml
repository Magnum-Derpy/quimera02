if collision_circle(x,y - sprite_get_height(alvo.sprite_index)/2,150,obj_player,false,true) { hide = true }
else { hide = false }

if timer > 0 { timer -- }
else { vanish = true }
if vanish = true
{
	hide = true
	if image_alpha < 0.1 {instance_destroy()}
}
if hide = true { if image_alpha != 0 { image_alpha = lerp(image_alpha,0,.1) }}
else { if image_alpha != 1 { image_alpha = lerp(image_alpha,1,.1) }}