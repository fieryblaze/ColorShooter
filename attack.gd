class_name Attack
extends Node2D

signal damage_dealt(node, damage, node_signalling)

@onready var sprite: Sprite2D = $Sprite2D

@onready var explosionAttackScene = preload("res://explosion_attack_scene.tscn")

@export var damage = 1
@export var speed = 800
var attacked := false #Whether all of the attacks have been used up or not.
var target := Vector2(0,0)
var color: int:
	set(value):
		sprite.frame = value + 1

func setTarget(pos):
	target = pos

func increaseDamage(dam):
	damage += dam

func _ready() -> void:
	damage_dealt.connect(SignalController._on_attack_damage_dealt)
		
func _physics_process(delta: float) -> void:
	#don't process movement if there's no speed. Used for non-moving attacks
	if speed == 0:
		return
	global_position = global_position.move_toward(target, delta * speed)
	if global_position == target or attacked:
		destroy()
	pass

func destroy():
	queue_free()

func dealDamage(node):
	if not attacked:
		if node.is_in_group("enemy"):
			node.getDamaged(damage)
			if is_in_group("singleAttack"):
				attacked = true

func _on_area_2d_area_entered(node: Area2D) -> void:
	dealDamage(node)

func _on_time_alive_timeout() -> void:
	destroy()
