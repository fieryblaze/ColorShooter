extends Node

func _on_attack_damage_dealt(node, damage, node_signalling):
	if node.is_in_group("enemy"):
		node.getDamaged(damage)
		if node_signalling.is_in_group("singleAttack"):
			node_signalling.attacked = true
	if node.is_in_group("pip"):
		Globals.playerNode.addColor(1,node.color)
		node.destroy()

func _on_enemy_damage_dealt(node, damage, node_signalling):
	if node.is_in_group("character"):
		node.getDamaged(damage)
		node_signalling.destroy()
	pass

func _on_enemy_killed(node):
	GameController.increaseEnemiesKilled(1)
