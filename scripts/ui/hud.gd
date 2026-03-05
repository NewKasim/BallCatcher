extends Control

signal leftbuttonpressed
signal  leftbuttonrelesed





func _on_left_pressed() -> void:
	emit_signal("leftbuttonpressed")




func _on_left_released() -> void:
	emit_signal("leftbuttonrelesed")
	
