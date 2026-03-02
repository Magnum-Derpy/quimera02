// Inherit the parent event
event_inherited();

velh = 0
maxvelh = 1
maxvelhr = 2
velv = 0
grav = .1

timer_choice = random_range(3,5) * 60
choice = 0
timer_giveup = 60
giveup = false
state = Estate.search
spot = 15

mylight = instance_create_layer(x,y,layer,obj_movinglight)

mylight.dono = id
mylight.size = 1;
mylight.color = #a60000;
mylight.alpha = 0.4

stepvol = 0
screens = 0

sndcooldown = 0
sndplay = false