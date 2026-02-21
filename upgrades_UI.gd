extends VBoxContainer

@onready var color_buttons = $Colors
@onready var color_label = $ColorLabel
@onready var red_upgrades = $RedUpgrades
@onready var green_upgrades = $GreenUpgrades
@onready var blue_upgrades = $BlueUpgrades

var upgrade_sections = []

func _ready() -> void:
	upgrade_sections.append(red_upgrades)
	upgrade_sections.append(green_upgrades)
	upgrade_sections.append(blue_upgrades)
	hide()

func updateUpgrades(turret: Turret):
	show()
	color_label.hide()
	var max_pips_set = false
	if turret.num_pips >= Permanents.dict.turret_pips_unlocked:
		max_pips_set = true
	
	for i in range(3):
		var button = color_buttons.get_child(i)
		if Permanents.dict.color_unlocked[i] == 1:
			color_label.show()
			button.show()
			button.disabled = false
			if max_pips_set or turret.has_pip[i]:
				button.disabled = true
			#upgrade_sections[i].updateAndShow(turret)
		else:
			button.hide()
	pass

func _on_button_pressed(index: int):
	if Globals.battlefieldNode.spendColor(5,index):
		var turret = Globals.selectedTurret
		Globals.upgradeTurret(turret, index)
		Globals.battlefieldNode.updateSelectedTurret(turret)
