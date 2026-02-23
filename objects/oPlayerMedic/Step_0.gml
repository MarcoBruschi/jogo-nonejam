var _gun = instance_place(x, y, oGun);
if (_gun && equip) {
	_gun.this.took = true;	
}

equip = keyboard_check_pressed(ord("E"));

script_execute(scripts_player);

switch (state) {
	case States.IDLE:
	
		changeSprite(sPlayerMedicIdle);
		
	break;
	
	case States.RUN:
	
		changeSprite(sPlayerMedicRun);
		
	break;
	
	case States.JUMP:
	
		changeSprite(sPlayerMedicJump);
		
	break;
}	