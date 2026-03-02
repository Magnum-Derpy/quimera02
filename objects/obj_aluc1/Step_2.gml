
x += velh;

velv += grav
if place_meeting(x ,y + velv,obj_block)
{
	while (!place_meeting(x ,y+ sign(velv),obj_block)){y += sign(velv);}
	velv = 0;
}
if y < alvo.y{ y = alvo.y - sprite_get_height(spr_monster_walk)/2}
y += velv