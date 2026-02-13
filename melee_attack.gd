extends Attack

@onready var collision = get_node("Area2D/CollisionShape2D")
@onready var sprite = get_node("Sprite2D")

func setSize(length, width):
	collision.shape.height = length
	collision.shape.radius = width/2.0
	sprite.set_scale(Vector2(width/2.0,length/2.0)) #wanted_size/sprite_size
