extends Area2D

@onready var pipScene = preload("res://pip.tscn")

signal killed(node_signalling)
signal damage_dealt(area, damage, node_signalling)

@onready var sprite := $Sprite2D
@onready var health_bar := $ProgressBar
@onready var selected_sprite := $SelectedSprite

var speed = 20
var target
var health = 5
var damage = 1
var worth = 1
var color = Globals.color.RED
var selected := false:
	set(value):
		selected = value
		selected_sprite.visible = value

func _ready() -> void:
	color = Globals.getRandomUnlockedColor(true)
	killed.connect(SignalController._on_enemy_killed)
	damage_dealt.connect(SignalController._on_enemy_damage_dealt)
	target = get_viewport_rect().size/2
	sprite.region_rect.position.y = ((color + 1) * sprite.region_rect.size.y)
	if target.x <= global_position.x:
		sprite.flip_h = true
	pass
	health_bar.max_value = health

func _physics_process(delta: float) -> void:
	global_position = global_position.move_toward(target, delta * speed)
	pass

func getDamaged(amount: int):
	if !health_bar.visible:
		health_bar.show()
	health -= amount
	health_bar.value = health
	if health <= 0:
		kill()
	pass

func spawnPip():
	var pip = pipScene.instantiate()
	pip.position = position
	pip.setColor(color)
	get_parent().call_deferred("add_child", pip)

func kill():
	emit_signal("killed", self)
	spawnPip()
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


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Globals.selectedEnemy = self
			selected = true
