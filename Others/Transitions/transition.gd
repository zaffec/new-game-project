extends Node

@onready var fade_black: ColorRect = $CanvasLayer20/FadeBlack
@onready var animation_player: AnimationPlayer = $AnimationPlayer
	
signal fade_completed
	
func _ready() -> void:
	fade_black.hide()

func fade_in():
	fade_black.show()
	animation_player.play("Transition")
	await animation_player.animation_finished
	fade_black.hide()

func fade_out():
	fade_black.show()
	animation_player.play_backwards("Transition")
	await animation_player.animation_finished
	fade_black.hide()
	fade_completed.emit()
