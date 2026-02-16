extends Area2D

@onready var sprite = $Sprite2D

var health = [0,0,0]
var maxHealth = [50,50,50]

func _enter_tree() -> void:
	Globals.playerNode = self

func _ready() -> void:
	for i in range(health.size()):
		maxHealth[i] +=int(Permanents.dict.max_health_modifier[i])
		health[i] = int(clamp(Permanents.dict.starting_health_modifier[i], 0, maxHealth[i]))
	modulate()

func modulate():
	var percent = []
	for i in health:
		percent.append(float(i)/100.0)
	sprite.modulate = Color(percent[0], percent[1], percent[2]) 

func getDamaged(amount: int):
	decreaseColor(amount, getHighestHealth())

func getHighestHealth() -> int:
	var maxValue = 0
	var maxColor = Globals.color.BLUE
	for x in range(health.size()):
		if health[x] > maxValue:
			maxValue = health[x]
			maxColor = x 
	return maxColor

func kill():
	visible = false
	Globals.battlefieldNode.playerKilled()
	#queue_free()

func addColor(amount: int, c = Globals.color.BLUE):
	health[c] += amount 
	if health[c] > maxHealth[c]:
		health[c] = maxHealth[c]
	Globals.battlefieldNode.updateColorProgress(c)
	modulate()

func decreaseColor(amount: int, c = Globals.color.BLUE):
	checkDeath()
	health[c] -= amount
	if health[c] <= 0:
		health[c] = 0
	Globals.battlefieldNode.updateColorProgress(c)
	modulate()

func hasColor(amount: int, c = Globals.color.BLUE) -> bool:
	return health[c] >= amount

func checkDeath():
	if health.all(func isZero(num): return num == 0):
		kill()
