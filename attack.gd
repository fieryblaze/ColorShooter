class_name Attack
extends Node2D

@onready var sprite: Sprite2D = $Sprite2D

@onready var explosionAttackScene = preload("res://explosion_attack_scene.tscn")

@export var damage = 1
@export var speed = 800
var isExplosionAttack = false
var attacked := false #Whether all of the attacks have been used up or not.
var special_attack: String = ""
var target := Vector2(0,0)
var special_life := 3.0
var color: int:
	set(value):
		sprite.frame = value + 1

func setTarget(pos):
	target = pos

func increaseDamage(dam):
	damage += dam
		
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

func explode():
	
	pass

func dealDamage(node):
	if not attacked:
		if node.is_in_group("enemy"):
			if isExplosionAttack:
				explode()
			node.getDamaged(damage)
			attacked = true
			if special_attack != "":
				var special = load(special_attack).new(damage, special_life)
				node.add_child(special)

func _on_area_2d_area_entered(node: Area2D) -> void:
	dealDamage(node)

func _on_time_alive_timeout() -> void:
	destroy()
