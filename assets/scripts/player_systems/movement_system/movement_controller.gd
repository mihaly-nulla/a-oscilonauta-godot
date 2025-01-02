extends Node

@export var player : CharacterBody3D
@export var mesh_root : Node3D
@export var rotation_speed : float = 8

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

var direction_vector : Vector3
var velocity_vector : Vector3
var acceleration : float
var speed : float

func _physics_process(delta):
	if not player.is_on_floor():
		velocity_vector.y -= gravity * delta
	var isometric_vector : Vector3 = direction_vector.rotated(Vector3(0,1,0), deg_to_rad(-45))
	velocity_vector.x = speed * isometric_vector.normalized().x
	velocity_vector.z = speed * isometric_vector.normalized().z
	player.velocity = player.velocity.lerp(velocity_vector, acceleration * delta)
	player.move_and_slide()
	mesh_root.rotation.y = lerp_angle(mesh_root.rotation.y, atan2(isometric_vector.x, isometric_vector.z), rotation_speed * delta)
	
	
func _on_set_movement_state(_movement_state : MovementState):
	speed = _movement_state.movement_speed
	acceleration = _movement_state.acceleration
	print("mudando movement state. Aceleracao: ", acceleration)
	
func _on_set_movement_direction(_movement_direction : Vector3):
	direction_vector = _movement_direction
