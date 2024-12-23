extends CharacterBody3D

signal set_movement_state(_movement_state : MovementState)
signal set_movement_direction(_movement_direction : Vector3)

@export var movement_states : Dictionary
var direction_vector : Vector3

func is_movement_ongoing() -> bool:
	return abs(direction_vector.x) > 0 or abs(direction_vector.z) > 0 
	
func _ready():
	set_movement_state.emit(movement_states["stand"])
	
func _input(event):
	if event.is_action("movement"):
		direction_vector.x = Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
		direction_vector.z = Input.get_action_strength("move_foward") - Input.get_action_strength("move_back")
		set_movement_state.emit(movement_states["walk"])
		if !is_movement_ongoing():
			set_movement_state.emit(movement_states["stand"])
			
func _physics_process(delta):
	if is_movement_ongoing():
		set_movement_direction.emit(direction_vector)
		
