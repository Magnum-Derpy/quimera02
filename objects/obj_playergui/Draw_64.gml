if global.filtro == true {
	if dono.filtromomentin > 0 { draw_sprite_ext(spr_static,image_index,0,0,1,1,0,c_white,dono.filtromomentin/15 - .05) }
	else if dono.filtromomentin <= 1 { draw_sprite_ext(spr_static,image_index,0,0,1,1,0,c_white,.1) }
}
else {
	if dono.filtromomentout > 0	{ draw_sprite_ext(spr_static,image_index,0,0,1,1,0,c_white,dono.filtromomentout/15 - .05) }	
}

var _velh = dono.velh
var _velv = dono.velv
var _x = dono.x
var _y = dono.y
var _state = dono.state
var _stringstate = ""


if _state = Pstate.idle {_stringstate = "idle"}
else if _state = Pstate.move {_stringstate = "move"}
else if _state = Pstate.run {_stringstate = "run"}
else if _state = Pstate.crounch {_stringstate = "crounch"}
else if _state = Pstate.crounchmove {_stringstate = "crounchmove"}
else if _state = Pstate.ladder {_stringstate = "ladder climb"}
else if _state = Pstate.transition {_stringstate = "transition"}

var _cor = c_white
if dono.equip = true
{
	if dono.battery = 3 { _cor = #84ff1f }
	else if dono.battery > 2.5 { _cor = #c6ff42 }
	else if dono.battery > 1.5 { _cor = #ffff00 }
	else if dono.battery > 1 { _cor = #ff8000 }
	else {_cor = #ff0000}
	draw_set_colour(_cor)
	draw_text(20,80,"batery = " + string(dono.battery));
	draw_set_colour(c_white)
}
if _state = Pstate.transition
{
	draw_sprite_ext(spr_vinheta,0,0,0,1,1,0,c_white,dono.transmoment/10)
}

if _state = Pstate.died
{
	draw_sprite_ext(spr_vinheta,0,0,0,1,1,0,c_white,1)
	draw_text(400,400,"pressione 'Esc' para desistir ou 'Espaço' para tentar novamente")
}