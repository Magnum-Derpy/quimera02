if xylocate = false
{
	xtext = random_range(0, 1280)
	ytext = random_range(0, 720)
	xylocate = true	
}
if copy = false
{
	fala = falaindex[random_range(0,41)]
	copy = true
}


if timer > 0 { timer-- }
else { vanish = true }
if vanish = true
{
	if image_alpha = 0 {instance_destroy()}
	else {image_alpha = lerp(image_alpha,0,.05)}
}
else
{
	if image_alpha != 1 { image_alpha = lerp(image_alpha,1,.05) }
}





