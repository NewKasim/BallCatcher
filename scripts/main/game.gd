extends Node


@onready var levelcontainer:Node2D=$levelcontainer
@onready var player:CharacterBody2D=$Hero
@onready var hud=$ui/hud
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(levelcontainer.position)
	loadlevel(GameManger.allLevelpath[1])
	hud.leftbuttonpressed.connect(player._on_left_start_move)
	hud.leftbuttonrelesed.connect(player._on_left_end_move)
	hud.rightbuttonpressed.connect(player._on_right_start_move)
	hud.rightbuttonrelesed.connect(player._on_right_end_move)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _GameStart():
	pass

func loadlevel(path):
	# scen load
	var level_scene = load(path)
	#instance
	var level_instance = level_scene.instantiate()
	levelcontainer.add_child(level_instance)
	level_instance.position = Vector2.ZERO
	
	
		
