extends Node

var resource = 10
var dict = {
	color_unlocked = [0,0,0],
	mine_unlocked = [0,0,0],
	turret_unlocked = [0,0,0,0,0,0,0],

	# All modifiers are added to their respective stat, so needs to be negative if 
	# it's a negative modifier
	mine_time_modifier = [0,0,0],
	turret_pips_unlocked = 0,
	turret_sight_modifier = [0,0,0,0,0,0,0],
	turret_speed_modifier = [0,0,0,0,0,0,0],
	turret_cost_modifier = [0,0,0,0,0,0,0],
	turret_power_modifier = [0,0,0,0,0,0,0], #will also increase cost by the same amount
	starting_health_modifier = [5,0,0],
	max_health_modifier = [0,0,0],
	pip_strength_modifier = [0,0,0]
	}
var total_upgrades = 0

var upgrades_bought = []

func _enter_tree() -> void:
	for x in range(25):
		upgrades_bought.append(0)
