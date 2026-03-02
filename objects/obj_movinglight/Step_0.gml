if dono = noone { size = lerp(size,-1,.05); if size <= 0 { instance_destroy(); } }
else
{
	if instance_exists(dono)
	{
		x = dono.x + diferx
		y = dono.y + difery
	}
	else { dono = noone }
}