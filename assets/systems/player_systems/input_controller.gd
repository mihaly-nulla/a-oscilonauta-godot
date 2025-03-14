extends CharacterBody3D

signal set_movement_state(_movement_state : MovementState)
signal set_movement_direction(_movement_direction : Vector3)
signal set_jump_state(_jump_state : JumpState)

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var _camera_pivot: Node3D = $CameraPivot
@export var jump_value : float = 6.0 
@export var movement_states : Dictionary
@export var jump_states : Dictionary
@export_group("Camera")
@export_range(0.0, 1.0) var mouse_sensitivity := 0.25
@onready var floatable_component : RigidBody3D = $FloatableComponent

var _camera_input_direction := Vector2.ZERO
var direction_vector : Vector3

func is_movement_ongoing() -> bool:
	return abs(direction_vector.x) > 0 or abs(direction_vector.z) > 0 
	
func _ready():
	set_movement_state.emit(movement_states["stand"])
	
	
func _unhandled_input(event):
	var is_camera_motion := (
		event is InputEventMouseMotion and 
		Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)
	
	if is_camera_motion:
		_camera_input_direction = event.screen_relative * mouse_sensitivity	
		
func _input(event):
	if event.is_action_pressed("toggle_camera_lock") and !Pause.paused:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	if !Pause.paused:
		if event.is_action("movement"):
			direction_vector.x = Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
			direction_vector.z = Input.get_action_strength("move_foward") - Input.get_action_strength("move_back")
			set_movement_state.emit(movement_states["walk"])
			if !is_movement_ongoing():
				set_movement_state.emit(movement_states["stand"])

			
func _physics_process(delta):
	_camera_pivot.rotation.y -= _camera_input_direction.x * delta
	_camera_input_direction = Vector2.ZERO
	if is_movement_ongoing():
		var rotated_direction = direction_vector.rotated(Vector3.UP, _camera_pivot.rotation.y)
		set_movement_direction.emit(rotated_direction)
	

	if Input.is_action_just_pressed("jump") and !Pause.paused:
		if is_on_floor() and not floatable_component.submerged:
			set_jump_state.emit(jump_states["jump"])
		elif floatable_component.submerged:
			print("Subindo na agua")
			set_jump_state.emit(jump_states["jump"])
		
		
func get_floatable_component():
	return floatable_component
