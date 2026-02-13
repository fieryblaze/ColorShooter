extends Upgrade

func _ready() -> void:
	super()
	if Globals.color[color] <= Globals.color.GREEN:
		sprite.region_rect.position.y = Globals.color[color] * sprite.region_rect.size[1]
	else:
		sprite.region_rect.position.x -= sprite.region_rect.size[0]
		sprite.region_rect.position.y = (Globals.color[color] - 1) * sprite.region_rect.size[1]

func _modifyPermanents():
	Permanents.turret_unlocked[Globals.color[color]] = true
