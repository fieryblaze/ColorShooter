extends Node

var color = {"GREY" = -1, "RED" = 0, "GREEN" = 1, "BLUE" = 2, "YELLOW" = 3,
			 "MAGENTA" = 4, "CYAN" = 5, "WHITE" = 6}
var playerNode
var battlefieldNode
var enemies_killed = 0
var pips_collected = 0
var selectedEnemy: Area2D:
	set(value):
		if is_instance_valid(selectedEnemy):
			selectedEnemy.selected = false
		selectedEnemy = value
var selectedTurret: Turret:
	set(value):
		if is_instance_valid(selectedTurret):
			selectedTurret.selected = false
		selectedTurret = value

func getPointOnCircle(degree: int, radius: int, centerPoint: Vector2) -> Vector2:
	var x = (radius * cos(deg_to_rad(degree))) + centerPoint.x
	var y = (-1 * (radius * sin(deg_to_rad(degree)))) + centerPoint.y
	return Vector2(x,y)

# returns GREY if no color is unlocked, otherwise returns a random color
# if with_grey is true, can also randomly return the color GREY, otherwise
# it will only return RED, GREEN, or BLUE
func getRandomUnlockedColor(with_grey: bool = false) -> int:
	var start = color.RED
	if with_grey:
		start = color.GREY
	var c = randi_range(start, Globals.color.BLUE)
	if with_grey && c == color.GREY:
		return -1
	for i in range(3):
		var next = (c+i) % 3
		if Permanents.dict.color_unlocked[next] == 1:
			return next
	return -1

func getColorName(c: int) -> String:
	var s = ""
	match c:
		-1: s = "Grey"
		0: s = "Red"
		1: s = "Green"
		2: s = "Blue"
		3: s = "Yellow"
		4: s = "Magenta"
		5: s = "Cyan"
		6: s = "White"
	return s

func upgradeTurret(turret: Turret, c: int):
	turret.add_color(c)
	match c:
		1: upgradeTurretGreen(turret)
		2: upgradeTurretBlue(turret)

func upgradeTurretGreen(turret: Turret):
	turret.special_attack = "res://damage_over_time.gd"
	turret.special_attack_name = "Poison"
	turret.sight_range += 10

func upgradeTurretBlue(turret: Turret):
	turret.special_attack = "res://slow.gd"
	turret.special_attack_name = "Slow"
	turret.attack_speed -= 0.1
