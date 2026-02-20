# A node that damages it's parent node consistently for a set amount of time

extends Node

var damage: int
var time_alive: float
var tick_time: float
var time_since_damage: float = 0.0

func _ready():
	get_parent().sprite.modulate = Color.GREEN

func _process(delta: float) -> void:
	time_since_damage += delta
	if time_since_damage >= tick_time:
		get_parent().getDamaged(damage)
		time_since_damage -= tick_time
	time_alive -= delta
	if time_alive <= 0:
		queue_free()

func _init(dam:int = 1, life:float = 1.0, tick: float = 1.0) -> void:
	damage = dam
	time_alive = life
	tick_time = tick

func _exit_tree() -> void:
	get_parent().sprite.modulate = Color.WHITE
