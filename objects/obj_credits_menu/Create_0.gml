function leave_room() {
	
	o = instance_create_depth(0, 0, -10000, oFade);
	o.roomTo = MainMenu;
	
}