if place_meeting(x,y,obj_player)
{
	if image_alpha != 0{
	image_alpha = lerp(image_alpha,0,.05)}
}
else
{
	if image_alpha != 1{
	image_alpha = lerp(image_alpha,1,.05)}
}