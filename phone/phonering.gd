extends AudioStreamPlayer3D

func _ready() -> void:
	finished.connect(_on_finished)
	play()

func _on_finished() -> void:
	await get_tree().create_timer(0.8).timeout
	play()
