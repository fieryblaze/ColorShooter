extends Upgrade

func _ready() -> void:
	super()
	sprite.region_rect.position.y = Globals.color[color] * sprite.region_rect.size[1]

func _modifyPermanents():
	Permanents.color_unlocked[Globals.color[color]] = true
