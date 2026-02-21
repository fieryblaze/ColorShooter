# Turret class which will draw its range, pick a target, and fire.
# NEEDS CHILDREN: Sprite2D, CollisionShape2D, Sight:Area2D with a CollisionShape2D, 
#      Pips:Node2D with Pip[1..3]:Sprite2Ds

class_name Turret

extends Area2D

@onready var sight:Area2D = get_node("Sight")
@onready var sprite:Sprite2D = $Sprite2D
@onready var pips:Node = $Pips
@onready var selected_sprite:Sprite2D = $SelectedSprite

@export var scene_name = "res://attack.tscn"
@export var attack_speed:float = 1.5
@export var colorName = "GREY"
@export var sight_range = 40:
	set(value):
		sight_range = value
		sight.get_child(0).shape.radius = sight_range
		queue_redraw()

var damage: int = 1
var color: int:
	set(value):
		color = value
		sprite.frame = value + 1
var attack_timer:float = 0.0
var target
var attackScene
var following_mouse := false
var enemies_in_range := []
var special_attack: String = ""
var special_attack_name: String = ""
var selected := false:
	set(value):
		selected = value
		selected_sprite.visible = value
		Globals.battlefieldNode.updateSelectedTurret(self)
var num_pips = 0
var has_pip = [false,false,false]

func _ready() -> void:
	attackScene = load(scene_name)
	color = Globals.color[colorName]
	sight_range += Permanents.dict.turret_sight_modifier[color]
	attack_speed += Permanents.dict.turret_speed_modifier[color]
	if attack_speed <= 0.1: attack_speed = 0.1
	sight.get_child(0).shape.radius = sight_range
	for x in range(Permanents.dict.turret_pips_unlocked):
		if x > 2:
			break
		pips.get_child(x).visible = true
		
func _draw() -> void:
	draw_circle(Vector2.ZERO, sight_range, Color.BLACK, false, 1.0)

func _process(delta: float) -> void:
	if following_mouse:
		global_position = get_global_mouse_position()
		return
	attack_timer -= delta
	setTarget(getPossibleTargets())
	
	# If there is a target and it's time to attack, then attack the target
	if target != null && attack_timer <= 0:
		fireAtEnemy(target.global_position)

func pick_up():
	following_mouse = true

func set_down():
	following_mouse = false
	
func add_color(c: int) -> bool:
	for pip in pips.get_children():
		if pip.visible and pip.frame == 0:
			has_pip[c] = true
			pip.frame = c + 1
			update_color()
			return true
	return false

func update_color():
	num_pips = 0
	var combined_color = 0
	for pip in pips.get_children():
		if pip.visible && pip.frame != 0:
			num_pips += 1
			combined_color += pip.frame - 1
	if num_pips == 1:
		color = combined_color
	else:
		color = num_pips + combined_color
			

# Find a target enemy from all areas in range, or the selected enemy if it's in range.
# Once a target is found, keep it until it's no longer in the area 
# (either by leaving or getting killed), then find a new target in range. 
func setTarget(collisions: Array):
	if not is_instance_valid(target):
		target = null
	if collisions.has(Globals.selectedEnemy):
		target = Globals.selectedEnemy
		return
	if not collisions.has(target):
		target = null
		for area in collisions:
			if area.is_in_group("enemy"):
				target = area
				break

# return an array of all entities in sight range
func getPossibleTargets() -> Array:
	return enemies_in_range

# keep separate for inheritors to modify
func modifyAttack(attack: Attack, pos):
	attack.setTarget(pos)
	attack.increaseDamage(Permanents.dict.turret_power_modifier[color])
	attack.color = color
	attack.damage = damage
	if special_attack != "":
		attack.special_attack = special_attack
	

func fireAtEnemy(pos):
	var attack = attackScene.instantiate()
	add_child(attack)
	modifyAttack(attack, pos)
	attack_timer = attack_speed


func _on_sight_area_entered(area: Area2D) -> void:
	if not enemies_in_range.has(area):
		enemies_in_range.append(area)


func _on_sight_area_exited(area: Area2D) -> void:
	enemies_in_range.erase(area)


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if following_mouse:
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Globals.selectedTurret = self
			selected = true
