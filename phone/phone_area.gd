extends Area3D

@onready var phonering = $phonering
@onready var phonelabel = $CanvasLayer/Label

var is_ringing = true
var in_area = false
var has_been_pressed = false

func _ready() -> void:
	phonelabel.hide()
	phonering.finished.connect(_on_finished)
	phonering.play()

func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_E) and in_area == true:
		Global.button_pressed = true
		if not has_been_pressed:
			Global.level += 1
			is_ringing = false
			print(Global.level)
			has_been_pressed = true

func _on_finished() -> void:
	if is_ringing == true:
		await get_tree().create_timer(0.8).timeout
		phonering.play()
	elif is_ringing == false:
		phonering.stop()


func _on_area_entered(area: Area3D) -> void:
	if area.name == "BodyArea":
		phonelabel.show()
		in_area = true


func _on_area_exited(area: Area3D) -> void:
	if area.name == "BodyArea":
		phonelabel.hide()
		in_area = false
