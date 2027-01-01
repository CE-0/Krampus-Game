extends Control

@onready var main_menu = $"Main Menu"
@onready var settings_menu = $Settings 
@onready var audioPlayer = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass 

func to_game(): 
	get_tree().change_scene_to_file("res://scenes/game/game.tscn") 

func to_settings(): 
	settings_menu.process_mode = Node.PROCESS_MODE_ALWAYS 
	settings_menu.visible = true
	#get_tree().change_scene_to_file("res://scenes/game/settings_menu.tscn")
	
