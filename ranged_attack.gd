extends Attack

@export var speed = 400

func _physics_process(delta: float) -> void:
	global_position = global_position.move_toward(target, delta * speed)
	if global_position == target:
		destroy()
	pass
