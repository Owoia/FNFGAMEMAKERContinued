function drainhealth(_value,_hold){
	if (global.healthdrain = true) {
		if (_hold == true) {	
			_value = _value/20;
		}
		if (global.hp >= 15) {
			global.hp -= _value;
			clamp(global.hp,1,100);
		}
	}
}