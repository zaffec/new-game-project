extends Area2D
	
func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		GameManager.mushroom_touched = true
		print(GameManager.mushroom_touched)
		create_tween().tween_property(self, "scale", Vector2(1,0.7), 0.1)
		create_tween().tween_property(self, "scale", Vector2(1,1),0.1)
		
