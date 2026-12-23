extends StaticBody2D

@export var door_id = 00

func _process(delta: float) -> void:
	if GameManager.key_touched == door_id:
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(0.4,0.4), 0.2)
		tween.parallel().tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.2)
		$CollisionShape2D.set_deferred("disabled", true)
