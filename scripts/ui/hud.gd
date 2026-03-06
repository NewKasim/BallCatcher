extends Control

#left button singal
signal leftbuttonpressed
signal  leftbuttonrelesed

#right button singal
signal rightbuttonpressed
signal rightbuttonrelesed





func _on_left_pressed() -> void:
	emit_signal("leftbuttonpressed")




func _on_left_released() -> void:
	emit_signal("leftbuttonrelesed")
	


func _on_right_pressed() -> void:
	emit_signal("rightbuttonpressed")


func _on_right_released() -> void:
	emit_signal("rightbuttonrelesed")
