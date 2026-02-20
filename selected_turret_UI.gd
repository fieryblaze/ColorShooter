extends VBoxContainer

@onready var color_label = $GridContainer/Color
@onready var sight_label = $GridContainer/SightRange
@onready var speed_label = $GridContainer/AttackSpeed
@onready var damage_label = $GridContainer/Damage
@onready var special_label = $GridContainer/Special

func _ready() -> void:
	hide()

func updateSelectedTurret(turret):
	color_label.text = Globals.getColorName(turret.color)
	sight_label.text = str(turret.sight_range)
	speed_label.text = str(turret.attack_speed)
	damage_label.text = str(turret.damage)
	special_label.text = turret.special_attack_name
	show()
	pass
