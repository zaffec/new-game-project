extends Area2D

@export var sprite_2d: AnimatedSprite2D


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		GameManager.respawn_pos = body.global_position
		print(GameManager.respawn_pos)
		sprite_2d.play("On")
