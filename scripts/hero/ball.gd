extends RigidBody2D

signal ballisfall

@onready var sensor:RayCast2D = $RayCast2D

var hero_touch:bool = false
var fall_start:bool = false

func _process(_delta: float) -> void:
	
	sensor.force_raycast_update()   # RayCast को तुरंत update करो
	
	var touching_now = false
	
	if sensor.is_colliding():
		var obj = sensor.get_collider()
		
		if obj.name == "Hero":
			touching_now = true
			hero_touch = true
	
	if hero_touch and not touching_now and not fall_start:
		fall_start = true
		start_fall_and_delete()


func start_fall_and_delete() -> void:
	await get_tree().create_timer(3.0).timeout
	queue_free()
	emit_signal("ballisfall")
	print("hey object is free now ok")
