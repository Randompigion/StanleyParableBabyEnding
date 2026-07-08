extends CharacterBody3D
@onready var neck := %"Pivot Point"
@onready var camera := $"Pivot Point/Camera3D"
var sensitivity = 100

const SPEED = 4.0
const JUMP_VELOCITY = 4.5

#this code is just so i can reuse it later if i want to make a first person thing. Onekey only allows 1 key.
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event: InputEvent) -> void:
	#hahaha your mouse is mine!!!
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		#nooo you can have your mouse :(
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x/sensitivity
		$"Pivot Point".rotation.x -= event.relative.y/sensitivity
		$"Pivot Point".rotation.x -= clamp($"Pivot Point".rotation.x, deg_to_rad(-45),deg_to_rad(90))
