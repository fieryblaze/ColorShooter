extends Node2D

@onready var pipScene = preload("res://pip.tscn")
@onready var redTurretScene = preload("res://red_turret.tscn")
#####Green turret scene
@onready var blueTurretScene = preload("res://blue_turret.tscn")
#####Yellow turret scene
#####Cyan turret scene
#####Magenta turret scene
#####White turret scene
var turretScenes = []
@onready var turretOption = get_node("UI/LeftContainer/VBoxContainer/GridContainer/TurretOption")
@onready var turretCostLabel = get_node("UI/LeftContainer/VBoxContainer/GridContainer/TurretCostLabel")
@onready var pipTimer = get_node("PipTimer")
@onready var enemiesKilledLabel = get_node("UI/RightContainer/ProgressContainer/EnemiesKilledLabel")
var progressBars = []
@onready var redProgress = get_node("UI/RightContainer/ProgressContainer/RedProgressBar")
@onready var greenProgress = get_node("UI/RightContainer/ProgressContainer/GreenProgressBar")
@onready var blueProgress = get_node("UI/RightContainer/ProgressContainer/BlueProgressBar")
@onready var permanentProgress = get_node("UI/RightContainer/ProgressContainer/PermanentProgressBar")
var mineButtons = []
@onready var redMineButton = get_node("UI/LeftContainer/VBoxContainer/MineGridContainer/REDMineButton")
@onready var greenMineButton = get_node("UI/LeftContainer/VBoxContainer/MineGridContainer/GREENMineButton")
@onready var blueMineButton = get_node("UI/LeftContainer/VBoxContainer/MineGridContainer/BLUEMineButton")

@export var max_pips = 5
@export var min_pip_spawn = 1.0
@export var max_pip_spawn = 2.0

func _enter_tree() -> void:
	Globals.battlefieldNode = self

func _ready() -> void:
	progressBars.append(redProgress)
	progressBars.append(greenProgress)
	progressBars.append(blueProgress)
	turretScenes.append(redTurretScene)
	####green turret scene
	turretScenes.append("")
	turretScenes.append(blueTurretScene)
	####yellow turret scene
	turretScenes.append("")
	####cyan turret scene
	turretScenes.append("")
	####magenta turret scene
	turretScenes.append("")
	####white turret scene
	turretScenes.append("")
	setProgress()
	permanentProgress.get_child(0).text = str(Permanents.resource)
	
	mineButtons.append(redMineButton)
	mineButtons.append(greenMineButton)
	mineButtons.append(blueMineButton)
	for x in range(Permanents.dict.mine_unlocked.size()):
		if Permanents.dict.mine_unlocked[x] == 1:
			mineButtons[x].disabled = false
	for x in range(Permanents.dict.turret_unlocked.size()):
		if Permanents.dict.turret_unlocked[x] == 1:
			var key = Globals.color.find_key(x)
			turretOption.add_item(str(key),x)
	updateCost()

func updateCost():
	var ID = turretOption.get_selected_id()
	print(ID)
	if ID != -1:
		var cost = Permanents.dict.turret_cost_modifier[ID] + 1
		cost += Permanents.dict.turret_power_modifier[ID]
		turretCostLabel.text = str(cost)

func playerKilled():
	Permanents.resource = int(permanentProgress.get_child(0).text)
	Globals.enemies_killed = 0
	for x in range(GameController.num_pips.size()):
		GameController.num_pips[x] = 0
	get_tree().call_deferred("change_scene_to_file", "res://upgrades.tscn")
	Permanents.total_upgrades = 0
	#get_tree().change_scene_to_file("res://upgrades.tscn")

func setProgress():
	for x in progressBars.size():
		progressBars[x].max_value = Globals.playerNode.maxHealth[x]
		updateColorProgress(x)

func updateEnemiesKilled():
	enemiesKilledLabel.text = "Enemies Killed: " + str(Globals.enemies_killed)
	permanentProgress.value = Globals.enemies_killed % int(permanentProgress.max_value)
	var resource = Permanents.resource
	resource += int(Globals.enemies_killed / permanentProgress.max_value)
	permanentProgress.get_child(0).text = str(resource)
	
func updateColorProgress(color):
	var amount = Globals.playerNode.health[color]
	var maxAmount = Globals.playerNode.maxHealth[color]
	progressBars[color].value = amount
	progressBars[color].get_child(0).text = str(amount) + "/" + str(maxAmount)
	pass

func addTurret(pos, color):
	var turret = turretScenes[color].instantiate()
	get_node("Turrets/TurretSpot" + str(pos)).add_child(turret)
	pass

#returns -1 if no color is unlocked or unlocked color is full, otherwise returns a random color
func getRandomUnlockedColor() -> int:
	var c = randi_range(Globals.color.RED, Globals.color.BLUE)
	for i in range(3):
		c = (c+i) % 3
		if Permanents.dict.color_unlocked[c] == 1:
			if GameController.num_pips[c] < max_pips:
				return c
	return -1

func _on_pip_timer_timeout() -> void:
	var color = getRandomUnlockedColor()
	#if no colors unlocked or have already spawned max pips, return
	if color == -1:
		return
	#if GameController.num_pips >= max_pips:
		#return
	var pip = pipScene.instantiate()
	add_child(pip)
	GameController.increasePips(color)
	pip.setColor(color)
	var pos = Vector2(randi_range(252,900), randi_range(0,648))
	pip.global_position = pos
	pipTimer.start(randf_range(min_pip_spawn,max_pip_spawn))

func _on_mine_button_pressed(color: String) -> void:
	if Globals.playerNode.hasColor(5, Globals.color[color]):
		Globals.playerNode.decreaseColor(5, Globals.color[color])
		get_node("Mines/" + color + "MineSpot").visible = true
		get_node("Mines/" + color + "MineSpot").process_mode = Node.PROCESS_MODE_INHERIT
		get_node("UI/LeftContainer/VBoxContainer/MineGridContainer/" + color + "MineButton").disabled = true


func _on_turret_button_pressed(number: int) -> void:
	#don't allow buying if no turrets unlocked
	if Permanents.dict.turret_unlocked.all(func unlocked(b): return (b == 0)):
		return
	var cost = int(turretCostLabel.text)
	var color = turretOption.get_selected_id()
	if Globals.playerNode.hasColor(cost, color):
		Globals.playerNode.decreaseColor(cost, color)
		addTurret(number, color)
		get_node("UI/LeftContainer/VBoxContainer/TurretGridContainer/TurretButton" + str(number)).disabled = true


func _on_turret_option_item_selected() -> void:
	updateCost()
