audio_stop_all()
audio_play_sound(snd_ambient03,1,true,.3)
txtb_width = 700;
txtb_height = 200;
border = 20;
line_step = 25;
line_width = txtb_width - border * 2

txtb_spr = spr_txtbox
txtb_img = 0
txtb_img_spd = 0

page = 0;
pagenumber = 0;
text[0] = "você sobreviveu ao Vale Carmesim, agora resta saber se saiu dele...";
text[1] = "ou se ele saiu de voce..."
text[1] = "THE END"

text_length[0] = string_length(text[0]);
draw_char = 0;
text_spd = 1;

setup = false;