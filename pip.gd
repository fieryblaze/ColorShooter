extends Area2D

@onready var sprite = get_node("Sprite2D")
@onready var collision

var color
var moving = false
var move_to = Vector2()
var speed = 300

func _ready() -> void:
	sprite.frame = color + 1

func _process(delta: float) -> void:
	if moving:
		position = global_position.move_toward(move_to, delta * speed)
		if global_position == move_to:
			GameController.collectPip(self)

func setColor(c):
	color = c

func destroy():
	queue_free()

func move(target):
	moving = true
	move_to = target
	set_deferred("monitorable", false)

func _on_timer_timeout() -> void:
	#only destroy if it hasn't been collected already
	if not moving:
		destroy()
