extends MeshInstance3D

var has_moved = false

func move_up_smoothly():
	await get_tree().create_timer(0.5).timeout
	var tween = create_tween()
	
	var target_y = position.y + 5.0

	tween.tween_property(self, "position:y", target_y, 2.0) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)

func fade_out():
	var tween = create_tween()
	tween.tween_property(material_override, "albedo_color:a", 0.0, 2.0)
	await get_tree().create_timer(2.0).timeout

func _process(delta: float) -> void:
	if not has_moved and Global.level == 1:
		has_moved = true
		move_up_smoothly()
		fade_out()
