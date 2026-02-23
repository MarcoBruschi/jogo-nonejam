if (!this) return;

if (this.took && instance_exists(oPlayerMedic)) {
	x = oPlayerMedic.x;
	y = oPlayerMedic.y - 25;
	
	
	var _dir = point_direction(x, y, mouse_x, mouse_y);
	
	image_angle = _dir;
	
	if (_dir > 90 && _dir < 270) {
		image_yscale = -1;	
	} else image_yscale = 1;
	
	if (this.ammo > 0 && mouse_check_button(mb_left)) {
		if (cooldown <= 0) {
			var _inst = instance_create_layer(x, y, layer, oBullet);
			_inst.direction = image_angle;
			_inst.image_angle = image_angle;
			_inst.speed = this.speedBullet;
			this.ammo -= 1;	
			cooldown = 10;
		}
	}
	
	if (cooldown > 0) cooldown--;
	
}
