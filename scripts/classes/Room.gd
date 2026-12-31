class_name Room extends Area3D 

@export var dragon : String

var music_path : String 

var alignment : String 
var naughtiness_score = 0
var versions = ["nice", "naughty"] 

signal on_naughtiness_toggle

# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	alignment = versions[randi()%2]
	music_path = "res://assets/music/" + str(Global.room_data[dragon]["nice"])
	get_node(alignment).process_mode = Node.PROCESS_MODE_ALWAYS

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (naughtiness_score < -1):
		on_naughtiness_toggle.emit()
