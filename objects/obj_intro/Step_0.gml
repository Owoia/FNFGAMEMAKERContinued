if fadein = true {
	
	
}



if booted = true {
	booted = false;	
	audio_play_sound(mus_gslice_intro,0,0,1,0,1)
	alarm[0] = 485;
	image_alpha = 0.2;
	alarm[2] = 156
	alarm[3] = 350
}

if fade = true {
image_alpha -= 0.01;	
}

