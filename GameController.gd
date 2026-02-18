extends Node

@onready var playerAttackScene = preload("res://player_attack.tscn")

var num_pips = [0,0,0]
var turret_to_set: Turret = null

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			mouseClick(event.position)
			
func mouseClick(pos: Vector2):
	if turret_to_set != null:
		turret_to_set.set_down()
		turret_to_set = null
		return
	var playerAttack = playerAttackScene.instantiate()
	add_child(playerAttack)
	playerAttack.position = pos
	playerAttack.visible = true
	pass

func collectPip(pip):
	Globals.battlefieldNode.increase_pips()
	if pip.color != Globals.color.GREY:
		var amount = 1
		amount += Permanents.dict.pip_strength_modifier[pip.color]
		Globals.playerNode.addColor(amount,pip.color)
	pip.destroy()

func increasePips(color, amount = 1):
	num_pips[color] += amount

func decreasePips(color, amount = 1):
	num_pips[color] -= amount
	if num_pips[color] < 0: num_pips[color] = 0

func increaseEnemiesKilled(amount = 1):
	Globals.enemies_killed += amount
	Globals.battlefieldNode.updateEnemiesKilled()
