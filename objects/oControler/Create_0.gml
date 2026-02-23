onTransition = false;
transitionPos = {
	maxCooldown: 60,
	cooldown: 60,
	transY0Initial: 0,
	transY0Final: display_get_gui_height()/2,
	transY1Initial: display_get_gui_height(),
	transY1Final: display_get_gui_height()/2,
	transitionStart: true,
	destinationRoom: noone
}
transY0 = transitionPos.transY0Initial;
transY1 = transitionPos.transY1Initial;

function Transition() {
	if (onTransition && transitionPos.destinationRoom != noone) {
		if (transY0 == transitionPos.transY0Final && transY1 == transitionPos.transY1Final) transitionPos.transitionStart = false; 
	
		if (transitionPos.transitionStart) {
			transY0 = approach(transY0, transitionPos.transY0Final, 20);
			transY1 = approach(transY1, transitionPos.transY1Final, 20);
		} else {
			transitionPos.cooldown--;
			if (transitionPos.cooldown <= 0) {
				if (room != transitionPos.destinationRoom) room_goto(transitionPos.destinationRoom);
				transY0 = approach(transY0, transitionPos.transY0Initial, 10);
				transY1 = approach(transY1, transitionPos.transY1Initial, 10);	
				if (transY0 == transitionPos.transY0Initial && transY1 == transitionPos.transY1Initial) {
					transitionPos.cooldown = transitionPos.maxCooldown;
					transitionPos.transY0 = transitionPos.transY0Initial;
					transitionPos.transY1 = transitionPos.transY1Initial;
					transitionPos.transitionStart = true;
					onTransition = false;
				}
			}
		}		
	}	
}