extends RigidBody3D

@export var float_force := 10.0
@export var water_drag := 0.05
@export var water_angular_drag := 0.05

@onready var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
@export var water : MeshInstance3D = null

@export var submerged := false
@export var damping_factor : float = 0.05

var float_linear_velocity
var float_angular_velocity

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

#func _physics_process(delta):
	#submerged = false
	#var depth = water.get_height(global_position) - global_position.y 
	#if depth > 0:
		#submerged = true
		#apply_force(Vector3.UP * float_force * gravity * depth)

func _integrate_forces(state: PhysicsDirectBodyState3D):
	if submerged:
		state.linear_velocity *=  1 - water_drag
		state.angular_velocity *= 1 - water_angular_drag 
		
func calculate_buoyancy():
	if water != null:
		var buoyancy_force = Vector3.ZERO
		submerged = false
		#var equilibrium_level = water.get_height(global_position) - expected_depth
		var depth = water.get_height(global_position) - global_position.y 
		#var depth = equilibrium_level - global_position.y
		if depth > 0:
			submerged = true
			var buoyancy = Vector3.UP * float_force * gravity * depth
			var damping = -linear_velocity.y * damping_factor
			#buoyancy_force += Vector3.UP * float_force * gravity * depth
			buoyancy_force += buoyancy * Vector3.UP * damping
		return [buoyancy_force, submerged]
	else:
		return null
