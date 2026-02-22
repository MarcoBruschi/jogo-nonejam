right = keyboard_check(ord("D"));
left = keyboard_check(ord("A"));
up = keyboard_check_pressed(ord("W"));

move = (right - left)  * vel;
onFloor = place_meeting(x, y + 1, oSolid);

if (onFloor) {
	if (up) {
		vsp = 0;
		vsp -= vel*2;
	}
}  else {
	vsp += grv;	
}

hsp = clamp(hsp, -maxHsp, maxHsp);
vsp = clamp(vsp, -maxVsp, maxVsp);

switch (state) {
	
	case States.IDLE:
		
		hsp = 0;
		vsp = 0;
		
		if (right || left) {
			state = States.RUN;	
		} else if (up && onFloor) {
			vsp = 0;
			vsp -= vel * 2;
			state = States.JUMP;	
		}
	
	break;
	
	case States.RUN:
	
		hsp = approach(hsp, move, acel);
		
		if  (hsp = 0) {
			if  (onFloor) state = States.IDLE;
		} else if (up && onFloor) {
			vsp = 0;
			vsp -= vel * 2;
			state = States.JUMP;	
		}
	
	break;
	
	case States.JUMP:
		
		hsp = approach(hsp, move, acel);
		
		if (onFloor) {
			if (right || left) state = States.RUN;
			else state = States.IDLE;
		}
	
	break;
	
}