extends Area2D

@export var sign_id = 0


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print(GameManager.signs[sign_id])
		$Label.text = GameManager.signs[sign_id]
		var tween  = create_tween()
		tween.tween_property($Label, "position", Vector2(0, 20), 0.3).as_relative()
		tween.parallel().tween_property($Label, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.3)
		
		

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		var tween = create_tween()
		tween.tween_property($Label, "position", Vector2(0, -20), 0.3).as_relative()
		tween.parallel().tween_property($Label, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.3)
