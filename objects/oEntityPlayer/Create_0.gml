hsp = 0;
vsp = 0;
vel = 6;
maxHsp = vel;
maxVsp = vel * 2;
grv = 0.4;
acel = 1;


enum States {
	IDLE,
	RUN,
	SHOOT,
	AIM,
	JUMP,
}

state = States.IDLE;