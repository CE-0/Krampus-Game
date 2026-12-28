extends Area3D 

@export var dragon : String

var music_path : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	music_path = "res://assets/music/" + str(Global.room_data[dragon])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
