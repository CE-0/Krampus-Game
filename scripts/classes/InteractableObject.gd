class_name InteractableObject extends Node3D

@export var obj_name : String 

@onready var area = $Area3D

var has_been_clicked : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#mouse_entered.connect(on_mouse_hover)
	has_been_clicked = false 
	area.mouse_entered.connect(on_mouse_hover)
	print("Ret-2-Go")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_outline():
	pass 

func on_mouse_hover():
	#get_node("/root/Krampus").tb.text = "Click to interact" 
	print("Hovered")#get_node("../Krampus").tb.text)

func on_mouse_exit():
	Krampus.tb.text = "" 

func _input(event: InputEvent) -> void: 
	if event is InputEventMouseButton:
		if event.button_index == 1 and event.pressed:
			Krampus.tb.text += " Click to interact"
