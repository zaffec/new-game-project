extends Area2D


@export var key_id = 0

func _ready() -> void:
	show()

func _on_body_entered(body: Node2D) -> void:
	print("key gotten", key_id)
	if body is CharacterBody2D:
		GameManager.key_touched = key_id
		var tween = create_tween()
		tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.2 )
		tween.parallel().tween_property(self, "position", Vector2(0, -7), 0.2).as_relative().set_trans(Tween.TRANS_QUAD)
