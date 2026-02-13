extends Area2D

@onready var sprite = get_node("Sprite2D")

var color
var moving = false
var move_to = Vector2()
var speed = 200

func _process(delta: float) -> void:
	if moving:
		global_position = global_position.move_toward(move_to, delta * speed)
		if global_position == move_to:
			GameController.collectPip(self, true)

func setColor(c):
	color = c
	sprite.region_rect.position.y = c * sprite.region_rect.size[1]

func destroy():
	queue_free()

func move(target):
	move_to = target
	moving = true
