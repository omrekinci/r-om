extends MeshInstance3D

var has_moved = false

func move_up_smoothly():
	var tween = create_tween()
	
	var target_y = position.y + 7.0

	tween.tween_property(self, "position:y", target_y, 2.0) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)

func _process(delta: float) -> void:
	if not has_moved and Global.level == 1:
		has_moved = true
		move_up_smoothly()
