enum Pstate
{
	idle,
	move,
	run,
	crounch,
	crounchmove,
	ladder,
	transition,
	dialogue,
	died
}

enum Estate
{
	search,
	chase
}

function scr_screenshake (shakelen,shakedec)
{
	if instance_exists(obj_cam)
	{
		obj_cam.shake_length = shakelen	
		obj_cam.shake_decease = shakedec	
	}
}