extends Node2D

var did_press_any_button: bool = false


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		did_press_any_button = true
	
	if event is InputEventMouseButton:
		did_press_any_button = true
	
	if event is InputEventJoypadButton:
		did_press_any_button = true
	
	if event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton:
		did_press_any_button = true
	
	if event.is_released() and (event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton):
		did_press_any_button = true
