extends Area2D

signal killed(node_signalling)
signal damage_dealt(area, damage, node_signalling)

@onready var sprite = $Sprite2D

var speed = 100
var target
var health = 1
var damage = 1
var worth = 1

func _ready() -> void:
	killed.connect(SignalController._on_enemy_killed)
	damage_dealt.connect(SignalController._on_enemy_damage_dealt)
	target = get_viewport_rect().size/2
	sprite.region_rect.position.y = (randi_range(0,2) * sprite.region_rect.size.y)
	if target.x <= global_position.x:
		sprite.flip_h = true
	pass

func _physics_process(delta: float) -> void:
	target = get_viewport_rect().size/2
	global_position = global_position.move_toward(target, delta * speed)
	pass

func getDamaged(amount: int):
	health -= amount
	if health <= 0:
		kill()
	pass

func kill():
	emit_signal("killed", self)
	destroy()
	pass

func destroy():
	queue_free()

func damageNode(node, amount: int):
	node.getDamaged(amount)
	pass

func _on_area_entered(area: Area2D) -> void:
	emit_signal("damage_dealt", area, damage, self)
	pass # Replace with function body.
