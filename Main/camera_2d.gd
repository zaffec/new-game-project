extends Camera2D

const SHAKE_STRENGTH = 30
const SHAKE_TIME = 0.2

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("dash"):
		cam_shake()

func cam_shake():
	create_tween().tween_property(self, "offset",Vector2(SHAKE_STRENGTH, SHAKE_STRENGTH), SHAKE_TIME )
	create_tween().tween_property(self, "offset",Vector2.ZERO, SHAKE_TIME )
	create_tween().tween_property(self, "offset",Vector2(-SHAKE_STRENGTH,-SHAKE_STRENGTH), SHAKE_TIME )
	create_tween().tween_property(self, "offset",Vector2.ZERO, SHAKE_TIME )
