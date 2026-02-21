# A node that slows it's parent node for a set amount of time

extends Node

var damage: int
var time_alive: float
var slow_amount: int = 5

func _ready():
	get_parent().slowDown(slow_amount)

func _process(delta: float) -> void:
	time_alive -= delta
	if time_alive <= 0:
		get_parent().speed += slow_amount
		queue_free()

func _init(_dam:int = 1, life:float = 1.0, _tick: float = 1.0) -> void:
	time_alive = life

func _exit_tree() -> void:
	get_parent().speedUp(slow_amount)
