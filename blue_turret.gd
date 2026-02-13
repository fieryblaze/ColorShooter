extends Turret

var attack_length  = 20
var attack_width = 2

func modifyAttack(attack, pos):
	super(attack, pos)
	attack.setSize(attack_length, attack_width)
	attack.look_at(pos)
