extends Node2D

@onready var enemyScene = preload("res://enemy.tscn")
@onready var timer = get_node("Timer")

@export var maxSpawnTime = 16.0
@export var minSpawnTime = 8.0
@export var minAngle = 0
@export var maxAngle = 0
@export var upgrade_time = 30.0

var radius = 920
var time_ran = 0.0

func _process(delta: float) -> void:
	time_ran += delta
	if time_ran > upgrade_time:
		maxSpawnTime = maxSpawnTime / 2.0
		minSpawnTime = minSpawnTime / 2.0
		time_ran = 0.0

func _ready() -> void:
	resetTimer(4)

func resetTimer(low = minSpawnTime, high = maxSpawnTime):
	var time = randf_range(low, high)
	timer.start(time)

func spawnEnemy():
	var enemy = enemyScene.instantiate()
	get_parent().add_child(enemy)
	enemy.position = getPosition()
	pass
	
func getPosition() -> Vector2:
	var degree = randi_range(minAngle,maxAngle)
	var center = Vector2i(576,324)
	return Globals.getPointOnCircle(degree, radius, center)

func _on_timer_timeout() -> void:
	spawnEnemy()
	resetTimer()
