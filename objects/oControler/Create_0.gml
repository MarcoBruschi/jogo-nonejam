onTransition = false;
transitionPos = {
	maxCooldown: 60,
	cooldown: 60,
	transY0Initial: 0,
	transY0Final: display_get_gui_height()/2,
	transY1Initial: display_get_gui_height(),
	transY1Final: display_get_gui_height()/2,
	transitionStart: true,
	initialRoom: room,
	destinationRoom: noone
}
transY0 = transitionPos.transY0Initial;
transY1 = transitionPos.transY1Initial;