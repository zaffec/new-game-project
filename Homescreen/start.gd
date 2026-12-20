extends Button

const hover_size : Vector2 = Vector2(1.1,1.1)
const clicked_size : Vector2 = Vector2(0.9,0.9)
const animation_time = 0.1


func _ready() -> void:
	mouse_entered.connect(button_hover)
	mouse_exited.connect(button_exit)
	pressed.connect(button_clicked)
	call_deferred("pivot_point")
	
func pivot_point():
	pivot_offset = size / 2

	
func button_hover():
	create_tween().tween_property(self, "scale", hover_size, animation_time).set_trans(Tween.TRANS_SINE)
	

func button_exit():
	create_tween().tween_property(self, "scale", Vector2(1,1), animation_time).set_trans(Tween.TRANS_SINE)

func button_clicked():
	var button_press_tween: Tween = create_tween()
	button_press_tween.tween_property(self, "scale", clicked_size, 0.06).set_trans(Tween.TRANS_SINE)
	button_press_tween.tween_property(self, "scale", hover_size, 0.12).set_trans(Tween.TRANS_SINE)
	get_tree().change_scene_to_file("res://Main/Main.tscn")
	
