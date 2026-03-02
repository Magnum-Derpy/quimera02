var step_height = 6;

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
else if place_meeting(x,y + 1,obj_ladder_top) and state != Pstate.ladder and velv > 0
{
	velv = 0;
}
y += velv

if (place_meeting(x,y,obj_block))
{
	for (var _i = 0; _i < 100; ++_i)
	{
		//right
		if !(place_meeting(x + _i, y, obj_block)) { x += _i; break;}
		//left
		if !(place_meeting(x - _i, y, obj_block)) { x -= _i; break;}
		//down
		if !(place_meeting(x, y + _i, obj_block)) { y += _i; break;}
		//up
		if !(place_meeting(x, y - _i, obj_block)) { y -= _i; break;}
		//top right
		if !(place_meeting(x + _i, y - _i, obj_block)) { x += _i; y -= _i; break;}
		//top left
		if !(place_meeting(x - _i, y - _i, obj_block)) { x -= _i; y -= _i; break;}
		//bottom right
		if !(place_meeting(x + _i, y + _i, obj_block)) { x += _i; y += _i; break;}
		//bottom left
		if !(place_meeting(x - _i, y + _i, obj_block)) { x -= _i; y += _i; break;}
	}
}


mylight.size = lightsize;
mylight.color = lightcolor;
mylight.alpha = lightalpha;

if place_meeting(x,y,obj_ent_quimera) { state = Pstate.died }