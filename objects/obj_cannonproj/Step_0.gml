if timer >= 1 { timer --; }
else { instance_destroy(); }
var _inst = instance_create_layer(x,y,layer,obj_cannontrail)
_inst.image_alpha = .2
_inst.image_angle = image_angle
if place_meeting(x,y,obj_block){ instance_create_layer(x,y,layer,obj_cannonimpact); instance_destroy(); }