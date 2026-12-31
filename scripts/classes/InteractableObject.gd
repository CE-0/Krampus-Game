class_name InteractableObject extends StaticBody3D

@export var obj_name : String 
var has_been_clicked : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mouse_entered.connect(on_mouse_hover)
	has_been_clicked = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_outline():
	pass 

func on_mouse_hover():
	if has_been_clicked:
		pass
	else:
		show_outline()
