extends Upgrade

var sprite_size = 12

func _ready() -> void:
	super()
	sprite.region_rect.position.y = Globals.color[color] * sprite_size

func _modifyPermanents():
	Permanents.mine_unlocked[Globals.color[color]] = true
