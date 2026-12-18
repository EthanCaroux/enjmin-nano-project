extends Control

@export var Slide1 : Panel
@export var Slide2 : Panel
@export_file("*.tscn") var main_scene_path: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func slide1() -> void :
	Slide1.visible = true
	
func slide2() -> void :
	Slide2.visible = true
	
func settings() -> void :
	Slide2.visible = true
	
func startgame() -> void :
	get_tree().change_scene_to_file(main_scene_path)

func quitgame() -> void:
	get_tree().quit()
