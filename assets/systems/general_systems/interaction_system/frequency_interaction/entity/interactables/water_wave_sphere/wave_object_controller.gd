extends Node3D

@onready var obj_mesh = $ObjectMesh
@export var water_plane : MeshInstance3D
var water_plane_material : ShaderMaterial
var frequency_wave_material : ShaderMaterial
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frequency_wave_material = obj_mesh.get_surface_override_material(0)
	water_plane_material = water_plane.get_surface_override_material(0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_wave_changed(frequency, amplitude):
	var converted_frequency = 100 - frequency
	frequency_wave_material.set_shader_parameter("frequency", frequency/10)
	frequency_wave_material.set_shader_parameter("amplitude", amplitude/60)
	water_plane_material.set_shader_parameter("noise_amplitude", amplitude)
	water_plane_material.set_shader_parameter("noise_frequency", converted_frequency)
	
	if water_plane.has_method("update_parameters"):
		water_plane.update_parameters()
	
