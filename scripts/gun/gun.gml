function gun(gunName, damageByBullet, gunAmmo, bulletsByShot, drop) constructor 
{	
	name = gunName;
	damage = damageByBullet;
	speedBullet = 20;
	ammo = gunAmmo;
	bullets = bulletsByShot;
	took = false;
	equip = false;
	dropItem = drop;
}

function Uzi() : gun("Uzi", 1, irandom_range(16, 60), 1, false) constructor {};