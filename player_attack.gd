extends Attack

func dealDamage(node):
	super(node)
	
	if node.is_in_group("pip"):
		GameController.collectPip(node)
		GameController.decreasePips(node.color)
