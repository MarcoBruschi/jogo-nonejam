if (!onTransition && keyboard_check_pressed(vk_right)) {
	onTransition = true;
	if (room == Room1) transitionPos.destinationRoom = Room2;
	if (room == Room2) transitionPos.destinationRoom = Room1;
}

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
					onTransition = false;
				}
			}
		}		
	}


transitionPos.cooldown = clamp(transitionPos.cooldown, 0, transitionPos.maxCooldown);
show_debug_message({"transicao":onTransition, "cooldown": transitionPos.cooldown});