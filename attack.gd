class_name Attack
extends Node2D

signal damage_dealt(node, damage, node_signalling)

@export var damage = 1
var attacked = false #Whether all of the attacks have been used up or not.
var target = Vector2(0,0)

func setTarget(pos):
	target = pos

func increaseDamage(dam):
	damage += dam

func _ready() -> void:
	damage_dealt.connect(SignalController._on_attack_damage_dealt)

func _process(delta: float) -> void:
	if attacked:
		destroy()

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
