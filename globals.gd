extends Node

var color = {"GREY" = -1, "RED" = 0, "GREEN" = 1, "BLUE" = 2, "YELLOW" = 3,
			 "CYAN" = 4, "MAGENTA" = 5, "WHITE" = 6}
var playerNode
var battlefieldNode
var enemies_killed = 0

func getPointOnCircle(degree: int, radius: int, centerPoint: Vector2) -> Vector2:
	var x = (radius * cos(deg_to_rad(degree))) + centerPoint.x
	var y = (-1 * (radius * sin(deg_to_rad(degree)))) + centerPoint.y
	return Vector2(x,y)

#returns -1 if no color is unlocked, otherwise returns a random color
func getRandomUnlockedColor() -> int:
	var c = randi_range(Globals.color.RED, Globals.color.BLUE)
	for i in range(3):
		var next = (c+i) % 3
		if Permanents.dict.color_unlocked[next] == 1:
			return next
	return -1
