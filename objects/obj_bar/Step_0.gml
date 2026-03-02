var _inst = instance_place(x,y,obj_trainpiece)
if _inst.image_alpha < .5
{
	image_alpha = lerp(image_alpha,1,.2)
}
else if _inst.image_alpha > .3
{
	image_alpha = lerp(image_alpha,0,.2)
}