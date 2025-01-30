extends Node

@export var player : CharacterBody3D
@export var mesh_root : Node3D
@export var rotation_speed : float = 8

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@export var animation_player : AnimationPlayer
var direction_vector : Vector3
var velocity_vector : Vector3
var acceleration : float
var speed : float
var grounded_movement_state : bool = true

func is_airbone(state_grounded_flag : bool):
	if state_grounded_flag:
		velocity_vector.y = speed
		
func _physics_process(delta):
	
	if not grounded_movement_state:
		velocity_vector.y = speed
	else:
		if not player.is_on_floor():
			velocity_vector.y -= gravity * delta
		else:
			velocity_vector.y = 0
	var isometric_vector : Vector3 = direction_vector.rotated(Vector3(0,1,0), deg_to_rad(-45))
	velocity_vector.x = speed * isometric_vector.normalized().x
	velocity_vector.z = speed * isometric_vector.normalized().z
	player.velocity = player.velocity.lerp(velocity_vector, acceleration * delta)

	if player.velocity.length() > speed:
		player.velocity = player.velocity.normalized() * speed
	player.move_and_slide()
	mesh_root.rotation.y = lerp_angle(mesh_root.rotation.y, atan2(isometric_vector.x, isometric_vector.z), rotation_speed * delta)
	
	
func _on_set_movement_state(_movement_state : MovementState):
	speed = _movement_state.movement_speed
	acceleration = _movement_state.acceleration
	animation_player.play(_movement_state.id,-1, _movement_state.animation_speed)
	
func _on_set_movement_direction(_movement_direction : Vector3):
	direction_vector = _movement_direction
