extends Area2D

@export var menu = "res://scenes/Menu.tscn"

	
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var beetles = get_tree().get_nodes_in_group("beetle")
		
		if beetles.size() == 0:
			Global.unlocked_levels += 1
			await get_tree().create_timer(0.4).timeout
			get_tree().change_scene_to_file(menu)
