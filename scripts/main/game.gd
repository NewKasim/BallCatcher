extends Node


@onready var levelcontainer:Node2D=$levelcontainer
@onready var player:CharacterBody2D=$Hero
@onready var ballSwaningposition:Marker2D = $Hero/ballswaning
@onready var hud=$ui/hud

#ball path
var ballpath:String = "res://scens/hero/ball.tscn"
var isballdead:bool=false
var level_instance=null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loadlevel(GameManger.allLevelpath[1])
	hud.leftbuttonpressed.connect(player._on_left_start_move)
	hud.leftbuttonrelesed.connect(player._on_left_end_move)
	hud.rightbuttonpressed.connect(player._on_right_start_move)
	hud.rightbuttonrelesed.connect(player._on_right_end_move)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if isballdead:
		ballSwan()
		isballdead=false
		
		

func _GameStart():
	pass

func loadlevel(path):
	# scen load
	var level_scene = load(path)
	var ball_scenes = load(ballpath)
	#instance
	level_instance = level_scene.instantiate()
	levelcontainer.add_child(level_instance)
	level_instance.position = Vector2.ZERO
	#install
	var ball_instance = ball_scenes.instantiate()
	ball_instance.position = ballSwaningposition.global_position+Vector2(0,-30)
	level_instance.add_child(ball_instance)
	ball_instance.ballisfall.connect(lifecounter)
	


func ballSwan()->void:
	var ball_scenes = load(ballpath)
	var ball_instance = ball_scenes.instantiate()
	ball_instance.position = ballSwaningposition.global_position+Vector2(0,-30)
	level_instance.add_child(ball_instance)
	ball_instance.ballisfall.connect(lifecounter)

func lifecounter()->void:
	GameManger.life -=1
	isballdead=true
	
