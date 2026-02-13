extends Area2D

@onready var pipScene = preload("res://pip.tscn")

@onready var timer = get_node("Timer")
@onready var sprite = get_node("Sprite2D")
@onready var progress = get_node("Progress")

@export var color = "BLUE"

var time_to_mine = 4
var sprite_size = 12

func _ready() -> void:
	sprite.region_rect.position.y = Globals.color[color] * sprite_size
	setTime(time_to_mine + Permanents.dict.mine_time_modifier[Globals.color[color]])

func setTime(time):
	if time <= 0.1: time = 0.1
	timer.start(time)

func _on_timer_timeout() -> void:
	var pip = pipScene.instantiate()
	add_child(pip)
	pip.setColor(Globals.color[color])
	pip.move(Globals.playerNode.global_position)
	pip.monitorable = false

# Only update progress bar every second
func _on_update_timer_timeout() -> void:
	var percentage_done = 1.0 - ((timer.time_left) / time_to_mine)
	progress.size.x = percentage_done * sprite_size
