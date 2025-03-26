extends Node



@export var player : CharacterBody3D
@export var player_floatable_component : RigidBody3D
@export var mesh_root : Node3D
@export var rotation_speed : float = 8

@export var animation_player : AnimationPlayer
@export var animation_tree : AnimationTree

@export_category("Jump Parameters")
@export var fall_gravity : float = 45
var jump_gravity : float = fall_gravity
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

var direction_vector : Vector3
var velocity_vector : Vector3
var acceleration : float
var speed : float
var y_speed : float
var isometric_vector : Vector3

var if_jump_pressed : bool = false

func _gravity_calculation(delta):
	var buoyancy_data = player_floatable_component.calculate_buoyancy()
	if not player.is_on_floor():
		if player.velocity.y >= 0:
			player.velocity.y -= jump_gravity * delta
		else:
			player.velocity.y -= fall_gravity * delta
	if buoyancy_data != null:
		if buoyancy_data[1]:
			player.velocity.y += buoyancy_data[0].y * delta
			player.velocity.y = clamp(player.velocity.y, -2.0, 9.8)
		
func _ready():
	animation_tree.active = true

func _process(delta):
	update_animation_parameters()

func _physics_process(delta):
	#Corrige a rotação do vetor diretor para um vetor isométrico
	isometric_vector = direction_vector.rotated(Vector3(0,1,0), deg_to_rad(-45))
	
	var horizontal_velocity = Vector3(
		speed * isometric_vector.normalized().x, 
		0,  # Mantém a componente Y separada
		speed * isometric_vector.normalized().z
	)
	
	velocity_vector.x = lerp(player.velocity.x, horizontal_velocity.x, acceleration * delta)
	velocity_vector.z = lerp(player.velocity.z, horizontal_velocity.z, acceleration * delta)
	
	player_floatable_component.global_transform = player.global_transform
	_gravity_calculation(delta)
	
	player.velocity = Vector3(velocity_vector.x, player.velocity.y, velocity_vector.z)

	#else:
		#player.velocity = Vector3(velocity_vector.x, 0, velocity_vector.z)
		
	mesh_root.rotation.y = lerp_angle(mesh_root.rotation.y, atan2(isometric_vector.x, isometric_vector.z), rotation_speed * delta)
	if Pause.paused:
		player.velocity = Vector3.ZERO
		
	player.move_and_slide()
	
func update_animation_parameters():
	if(player.velocity.length() < 0.7):
		animation_tree["parameters/conditions/idle"] = true
		animation_tree["parameters/conditions/is_moving"] = false
	else:
		animation_tree["parameters/conditions/idle"] = false
		animation_tree["parameters/conditions/is_moving"] = true

	animation_tree["parameters/conditions/is_jumping"] = not player.is_on_floor()
		
	#animation_tree["parameters/conditions/is_jumping"] = not player.is_on_floor()
		
	if(isometric_vector.normalized() != Vector3.ZERO):
		animation_tree["parameters/Idle/blend_position"] = isometric_vector.normalized()
		animation_tree["parameters/Walk/blend_position"] = isometric_vector.normalized()
		animation_tree["parameters/Jump/blend_position"] = isometric_vector.normalized()
	
func _on_set_movement_state(_movement_state : MovementState):
	#update_animation_parameters(_movement_state.id)
	speed = _movement_state.movement_speed
	acceleration = _movement_state.acceleration
	

func _on_set_jump_state(_jump_state : JumpState):
	player.velocity.y = 2*_jump_state.jump_height/_jump_state.apex_duration
	jump_gravity = player.velocity.y / _jump_state.apex_duration

func _on_set_movement_direction(_movement_direction : Vector3):
	direction_vector = _movement_direction
