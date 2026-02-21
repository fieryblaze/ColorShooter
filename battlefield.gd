extends Node2D

@onready var pipScene = preload("res://pip.tscn")
@onready var turretScene := preload("res://turret.tscn")
@onready var turretCostLabel = get_node("UI/LeftContainer/VBoxContainer/GridContainer/TurretCostLabel")
@onready var greyAmountLabel = $UI/LeftContainer/VBoxContainer/GridContainer/GreyAmountLabel
@onready var selectedTurretUI = $UI/LeftContainer/VBoxContainer/SelectedTurret
@onready var upgradesUI = $UI/LeftContainer/VBoxContainer/Upgrades
@onready var pipTimer = get_node("PipTimer")
@onready var enemiesKilledLabel = get_node("UI/RightContainer/ProgressContainer/EnemiesKilledLabel")
var progressBars = []
@onready var redProgress = get_node("UI/RightContainer/ProgressContainer/RedProgressBar")
@onready var greenProgress = get_node("UI/RightContainer/ProgressContainer/GreenProgressBar")
@onready var blueProgress = get_node("UI/RightContainer/ProgressContainer/BlueProgressBar")
@onready var permanentProgress = get_node("UI/RightContainer/ProgressContainer/PermanentProgressBar")
@onready var pipCollector = $PipCollector

@export var max_pips = 5
@export var min_pip_spawn = 1.0
@export var max_pip_spawn = 2.0
var player_damage = 1

var current_turret_cost = 0:
	set(value):
		current_turret_cost = value
		updateCostLabel()
var turret_cost_modifier = 1
var pips_collected = 0
var pips_per_grey = 5
var grey_amount = 0:
	set(value):
		grey_amount = value
		updateGreyAmountLabel()

func _enter_tree() -> void:
	Globals.battlefieldNode = self

func _ready() -> void:
	progressBars.append(redProgress)
	progressBars.append(greenProgress)
	progressBars.append(blueProgress)
	setProgress()
	permanentProgress.get_child(0).text = str(Permanents.resource)
	updateCostLabel()

func _process(delta: float) -> void:
	pipCollector.global_position = get_global_mouse_position()

func increase_pips():
	pips_collected += 1
	if pips_collected >= pips_per_grey:
		grey_amount += 1
		pips_collected -= pips_per_grey

func updateSelectedTurret(turret):
	selectedTurretUI.updateSelectedTurret(turret)
	upgradesUI.updateUpgrades(turret)

func updateGreyAmountLabel():
	greyAmountLabel.text = str(grey_amount)	

func updateCostLabel():
	turretCostLabel.text = str(current_turret_cost)

func increaseTurretCost():
	current_turret_cost += turret_cost_modifier
	turret_cost_modifier = turret_cost_modifier * 2
	pass

func playerKilled():
	Permanents.resource = int(permanentProgress.get_child(0).text)
	Globals.enemies_killed = 0
	for x in range(GameController.num_pips.size()):
		GameController.num_pips[x] = 0
	get_tree().call_deferred("change_scene_to_file", "res://upgrades.tscn")
	Permanents.total_upgrades = 0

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

func spendGrey(amount: int) -> bool:
	if grey_amount >= amount:
		grey_amount -= amount
		return true
	return false

func spendColor(amount: int, color: int) -> bool:
	var player = Globals.playerNode
	if amount <= player.health[color]:
		player.decreaseColor(amount, color)
		return true
	return false

func addTurret():
	var turret: Turret = turretScene.instantiate()
	add_child(turret)
	turret.pick_up()
	GameController.turret_to_set = turret
	pass

func _on_turret_button_pressed() -> void:
	if GameController.turret_to_set != null:
		return
	if spendGrey(current_turret_cost):
		addTurret()
		increaseTurretCost()


func _on_pip_collector_area_entered(area: Area2D) -> void:
	if area.is_in_group("pip"):
		area.move(Globals.playerNode.global_position)
	if area.is_in_group("enemy"):
		area.getDamaged(player_damage)
