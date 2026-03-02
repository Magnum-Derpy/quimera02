
//move var
velh = 0;
maxvelh = 1;
maxvelhr = 3;
velv = 0;
maxvelv = 5;
grav = .2;
acel = .4;

//equip var
equip = false;
maxbattery = 3;
battery = maxbattery;
canvisor = true;
canshoot = true;
aiming = false;
dir = 0;

//light var
lightsize = 1;
lightcolor = #ffe8bf;
lightalpha = .6;

//ctrl var
filtromomentin = 15;
filtromomentout = 0;
state = Pstate.idle;
draw_aim_timer = 2;
canturn = true;
canjump = true;
cangrav = true;
transmoment = 0;
dialoguemoment = 0;
 audio = false;

//aluc var
aluc = 0;
aluctime = 0;
aluccooldown = random_range(5,10) * 60;
alucspawn = false;

//subinst
mylight = instance_create_layer(x,y,"player",obj_movinglight)
mylight.dono = id;
mylight.difery = -32;
mylight.size = lightsize;
mylight.color = lightcolor;
mylight.alpha = lightalpha;

mygui = instance_create_layer(x,y,"guinsys",obj_playergui)
mygui.dono = id

cam = instance_create_layer(0,0,"guinsys",obj_cam)

ladders = [obj_ladder,obj_ladder_top]