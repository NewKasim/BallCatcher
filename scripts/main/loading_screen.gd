extends  Control

@export var next_secen_path :String = "res://scens/main/game.tscn"
var progress :Array  = []


func _ready() -> void:
	var err = ResourceLoader.load_threaded_request(next_secen_path)
	if err!=OK:
		$loadingAlert.dialog_text = "Load request failed"
		$loadingAlert.popup_centered()

func _process(_delta: float) -> void:
	var status = ResourceLoader.load_threaded_get_status(next_secen_path,progress)
	if status==ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		if progress.size()>0:
			$ProgressBar.value = progress[0]*100
	elif status==ResourceLoader.THREAD_LOAD_LOADED:
		var packed_scene = ResourceLoader.load_threaded_get(next_secen_path)
		get_tree().change_scene_to_packed(packed_scene)
	elif status==ResourceLoader.THREAD_LOAD_FAILED:
		$FaildAlert.dialog_text = "Load Faild"
		$FaildAlert.popup_centered()
