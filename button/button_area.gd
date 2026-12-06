extends Area3D

@onready var button = $ButtonClick
@onready var buttonlabel = $CanvasLayer/Label

var player_in_area = false
var has_been_pressed = false

func _ready() -> void:
	buttonlabel.hide()

func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_E) and player_in_area == true:
		Global.button_pressed = true
		if not has_been_pressed:
			button.play()
			Global.level += 1
			print(Global.level)
			has_been_pressed = true
			buttonlabel.hide()
			
		await get_tree().create_timer(2.0).timeout
		Global.button_pressed = false


func _on_area_entered(area: Area3D) -> void:
	if area.name == "BodyArea":
		player_in_area = true
		if not has_been_pressed:
			buttonlabel.show()


func _on_area_exited(area: Area3D) -> void:
	if area.name == "BodyArea":
		player_in_area = false
		buttonlabel.hide()
