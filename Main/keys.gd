extends Area2D


@export var key_id = 0
signal key_touched

func _ready() -> void:
	show()

func _on_body_entered(body: Node2D) -> void:
	print("key gotten", key_id)
	if body is CharacterBody2D:
		key_touched.emit(key_id)
