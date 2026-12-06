extends Node3D

@onready var dlight = $DirectionalLight3D

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.level == 0:
		dlight.hide()
	elif Global.level == 1:
		dlight.show()
	elif Global.level == 2:
		next_level()
		
func next_level() -> void:
	get_tree().change_scene_to_file("res://Level1/Level1.tscn")
