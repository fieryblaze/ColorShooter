extends Attack

func dealDamage(node):
	super(node)
	
	if node.is_in_group("pip"):
		#GameController.collectPip(node)
		node.move(Globals.playerNode.global_position)
		GameController.decreasePips(node.color)
