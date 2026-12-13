if !(global.dead) {
	
// bpm code
if (bpmTimer >= 118) {
	iconBopVsp = 0;
	iconBop = 0.2;
	bpmTimer = 0 + (bpmTimer - 118);
}
bpmTimer += (global.bpm / 60) * global.deltaMultiplier;

if !(global.flashlight) {
	global.hp = clamp(global.hp, 0, 100)
	var hpWidthPRE = (global.hp / hpMax) * healthXOff; 
	hpWidth = lerp(hpWidthPRE,hpWidth,0.2);
	draw_rectangle_color(x + outlineWidth, y - outlineWidth, x - healthXOff - outlineWidth, y + healthYOff + outlineWidth, c_black, c_black, c_black, c_black, false);
	draw_rectangle_color(x, y, x - healthXOff, y + healthYOff, c_red, c_red, c_red, c_red, false);
	draw_rectangle_color(x, y, x - hpWidth, y + 10, c_lime, c_lime, c_lime, c_lime, false);

	var boyHpLow = (global.hp <= 15) or (global.fragile);
	var enemyHpLow = (global.hp >= 85);

	enem = global.enemy;
	bf = 0;
	enemyIconSpr = sIcons;
	bfIconSpr = sIcons;

	special_icons(global.enemy);

	var enemyIcon = (enem + 1) * 2;
	var bfIcon = bf * 2;

	//if (global.combo >= 100) bfIconSpr = sIconsBFEpic;
	
	draw_sprite_ext(enemyIconSpr,enemyIcon + enemyHpLow, x - hpWidth , y, 1 + iconBop, 1 + iconBop, 0, c_white, 1); // enemy icon
	draw_sprite_ext(bfIconSpr,bfIcon + boyHpLow,x - hpWidth, y, -1 + -iconBop, 1 + iconBop, 0, c_white, 1); // boy icon
}

// score
draw_set_font(global.comboNumberFont);
if (global.enemy = 8) or (global.enemy = 9) or (global.enemy = 10) draw_set_font(global.comboNumberFontPixel);
draw_set_halign(fa_right);
hiddenScore = lerp(hiddenScore, global.curScore, 0.2);
//draw_text_transformed(1270, 5, round(hiddenScore), 0.3, 0.3, 0);
//draw_text_transformed(1270, 35, "x" + string(global.combo), 0.3, 0.3, 0);
draw_set_halign(fa_left);
font_enable_effects(fntDefaultOutline, true, {
    outlineEnable: true,
    outlineDistance: 2,
    outlineColour: c_black,
    outlineAlpha: 1
});
draw_set_font(fntDefaultOutline);
draw_text_transformed(751,677,"Score: " + string(global.curScore),0.8,0.8,0);
draw_set_font(fntDefault);

if (global.advancedHud) or (global.auto) {
	// timer
	var curTime = audio_sync_group_get_track_pos(global.musicSync);
	var leng = audio_sound_length(global.song) - 0.1;

	draw_pie(1242, 675, curTime, leng, c_white, 30, 0.8);
	
	draw_set_halign(fa_center);
	draw_set_font(fntDefaultOutline);
	
	var str = "HP: " + string(round(global.hp)) + "%" + "          " + "MISSES: " + string(missCount) + "          " + "ACCURACY: " + string(round(100 - ((missCount / (hitCount + missCount)) * 100))) + "%";
	if (global.auto) str = "! AUTO MODE !";
	draw_text_transformed(640, 670, str, 1, 1, 0);	
	draw_text_transformed(640, 690, string(lastFrameWindow) + "ms", 1, 1, 0);
	
	draw_set_font(fntDefault);
	draw_set_halign(fa_left);
}

}