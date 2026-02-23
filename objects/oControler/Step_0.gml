if (!onTransition && keyboard_check_pressed(vk_space)) {
	onTransition = true;
	if (room == Room1) transitionPos.destinationRoom = Room2;
	if (room == Room2) transitionPos.destinationRoom = Room1;
}

if (onTransition) {
	Transition();
}	


transitionPos.cooldown = clamp(transitionPos.cooldown, 0, transitionPos.maxCooldown);
show_debug_message(transitionPos);


if (instance_exists(oPlayerMedic)) {
	window_set_cursor(cr_none);
}

if (!instance_exists(oCrosshair)) instance_create_layer(x, y, layer, oCrosshair);