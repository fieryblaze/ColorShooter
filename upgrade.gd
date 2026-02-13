class_name Upgrade
extends Area2D

signal unlock(node)

@export var color = "RED"
@onready var sprite = get_node("Sprite2D")
@onready var popup = get_node("Popup")
@export var cost = 10
@export_multiline() var text = "Unlock Red Mine"
@export var node_unlocks = [""]
@export var num_unlocks = 1 #unlocks needed before the upgrade is actually unlocked
@export var num_upgrades = 1
@export var perm_to_modify = ""
@export var mod_value = 0.0
var ID = 0
var upgrades_bought = 0

var bought = false
var can_buy = true

func _modifyPermanents():
	Permanents.dict[perm_to_modify][Globals.color[color]] += mod_value

func getUnlocked():
	num_unlocks -= 1
	checkUnlocked()

func checkUnlocked():
	if num_unlocks <= 0:
		visible = true
		input_pickable = true
	else:
		visible = false
		input_pickable = false

func buyUpgrade():
	if Permanents.resource >= cost:
		Permanents.resource -= cost
		setAsBought()
		_modifyPermanents()

func setAsBought(resetting = false):
	upgrades_bought += 1
	if upgrades_bought == num_upgrades:
		bought = true
		setUnbuyable()
	updateText()
	if not resetting:
		Permanents.upgrades_bought[ID] += 1
	for x in range(node_unlocks.size()):
		emit_signal("unlock",node_unlocks[x])

func updateText():
	var added_text = "\nCost: " + str(cost) + "\n" + str(upgrades_bought) + "/" + str(num_upgrades)
	if bought:
		added_text += "\nBOUGHT"
	popup.get_child(0).text = text + added_text

func _enter_tree() -> void:
	ID = Permanents.total_upgrades
	Permanents.total_upgrades += 1

func _ready() -> void:
	updateText()
	for i in range(Permanents.upgrades_bought[ID]):
		setAsBought(true)
	checkUnlocked()

func _process(delta: float) -> void:
	if cost > Permanents.resource:
		setUnbuyable()

func setUnbuyable():
	can_buy = false
	modulate = Color.DIM_GRAY

func _on_mouse_entered() -> void:
	popup.visible = true

func _on_mouse_exited() -> void:
	popup.visible = false

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if bought or not can_buy:
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			buyUpgrade()
