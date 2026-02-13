class_name Turret

extends Area2D

@onready var sight = get_node("Sight")

@export var scene_name = "res://red_attack.tscn"
@export var attack_speed = 0.5
@export var cost = 1
@export var colorName = "BLUE"
@export var sight_range = 0

var color
var attack_timer = 0
var target
var attackScene

func _ready() -> void:
	attackScene = load(scene_name)
	color = Globals.color[colorName]
	sight_range += Permanents.dict.turret_sight_modifier[color]
	attack_speed += Permanents.dict.turret_speed_modifier[color]
	if attack_speed <= 0.1: attack_speed = 0.1
	sight.get_child(0).shape.radius = sight_range
	#sight_range = sight.get_child(0).shape.radius

func _draw() -> void:
	draw_circle(position, sight_range, Color.BLACK, false, 1.0)

func _process(delta: float) -> void:
	attack_timer -= delta
	setTarget(getPossibleTargets())
	
	# If there is a target and it's time to attack, then attack the target
	if target != null && attack_timer <= 0:
		fireAtEnemy(target.global_position)

# Find a target enemy from all areas in range. Once a target is found, keep it
# until it's no longer in the area (either by leaving or getting killed), then
# find a new target in range. 
func setTarget(collisions):
	if not is_instance_valid(target):
		target = null
	if not collisions.has(target):
		target = null
		for area in collisions:
			if area.is_in_group("enemy"):
				target = area
				break	

# return an array of all entities in sight range
func getPossibleTargets() -> Array:
	return sight.get_overlapping_areas()

# keep separate for inheritors to modify
func modifyAttack(attack, pos):
	attack.setTarget(pos)
	attack.increaseDamage(Permanents.dict.turret_power_modifier[color])
	

func fireAtEnemy(pos):
	var player = Globals.playerNode
	if player == null:
		return
	if player.hasColor(cost, color):
		var attack = attackScene.instantiate()
		add_child(attack)
		modifyAttack(attack, pos)
		attack_timer = attack_speed
		player.decreaseColor(cost, color)
	pass
