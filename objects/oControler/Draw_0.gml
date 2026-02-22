if (onTransition) {
	draw_set_colour(c_black);
	draw_rectangle(0, -display_get_gui_height()/2, display_get_gui_width(), transY0, false);	
	draw_rectangle(0, display_get_gui_height(), display_get_gui_width(), transY1, false);
	draw_set_colour(c_white);
}