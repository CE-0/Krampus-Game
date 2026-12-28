extends Node 

var default_score = 0 

var naughty_points : Dictionary
var interaction_data : Dictionary 
var room_data : Dictionary

func load_data(filePath : String):
	if not FileAccess.file_exists(filePath):
		# raise error
		return

	var dataFile = FileAccess.open(filePath, FileAccess.READ)
	var parsed = JSON.parse_string(dataFile.get_as_text()) 
	return parsed 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interaction_data = load_data("res://data/interaction_data.json") 
	room_data = load_data("res://data/room_music.json")
	naughty_points = {
		"Gruntle": default_score, 
		"Charwick": default_score, 
		"Skeel": default_score, 
		"Glow": default_score
	}


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
