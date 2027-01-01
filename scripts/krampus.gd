extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5 

@onready var head = $Head 
@onready var cam : Camera3D = $"Head/Camera3D" 
@onready var tb = $"Head/Camera3D/Text box"

@export var mouse_sensitivity = 0.01

func interact(obj):
	if(obj.interactable):
		get_node("../text box").text = Global.interaction_data["interactions"][obj.name]["text"][0]
	pass

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backwards")
	var direction := (cam.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction: 
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide() 

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var relative = event.relative * 0.001
		head.rotate_y(-relative.x)
		cam.rotate_x(-relative.y) 
		cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(-40), deg_to_rad(40))
