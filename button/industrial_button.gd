extends Node3D

@onready var button = $"Sketchfab_model/Button_fbx/RootNode/Cylinder/1"

@onready var initial_z: float = button.position.z
var is_animating: bool = false

func _ready() -> void:
	if button:
		initial_z = button.position.z

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_E:
		press_button()

func press_button():
	if is_animating:
		return
	is_animating = true
	
	var tween = create_tween()
	
	var pressed_z = initial_z - 0.25
	tween.tween_property(button, "position:z", pressed_z, 0.08) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
	
	tween.tween_property(button, "position:z", initial_z, 0.08) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_IN)
