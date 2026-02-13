extends Node2D

func _process(delta: float) -> void:
	get_node("Label").text = "Resource: " + str(Permanents.resource)

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://battlefield.tscn")
	
func _on_unlock(node):
	get_node(node).getUnlocked()
