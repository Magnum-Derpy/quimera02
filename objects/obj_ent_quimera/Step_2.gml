var step_height = 10;

if (place_meeting(x + velh, y, obj_block))
{
	var moved = false;
	
	for (var i = 1; i <= step_height; i++)
	{
		if (!place_meeting(x + velh, y - i, obj_block))
		{
			y -= i;
			x += velh;
			moved = true;
			timer_giveup = 60;
			break;
		}
	}
	
	if (!moved)
	{
		while (!place_meeting(x + sign(velh), y, obj_block))
		{
			x += sign(velh);
		}
		velh = 0;
	}
}
else
{
	x += velh;
}
if place_meeting(x ,y + velv,obj_block)
{
	while (!place_meeting(x ,y+ sign(velv),obj_block)){y += sign(velv);}
	velv = 0;
}
y += velv