extends StaticBody2D

@export var door_id = 00

func _process(delta: float) -> void:
	if GameManager.key_touched == door_id:
		hide()
		$CollisionShape2D.set_deferred("disabled", true)
