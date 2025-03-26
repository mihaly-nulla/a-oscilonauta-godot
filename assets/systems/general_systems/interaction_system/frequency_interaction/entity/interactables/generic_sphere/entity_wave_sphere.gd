extends Node3D

var oscilating : bool = false
var object_mesh : MeshInstance3D
var frequency_wave_material
@export var is_resonance : bool = false
@export var material_key : String
# Called when the node enters the scene tree for the first time.
func _ready():
	frequency_wave_material = ResourceLoader.load("res://assets/vfx/shaders/vertex/frequency/wavy_materials/"+material_key+".tres")
	object_mesh = self.get_node_or_null("ObjectMesh")
	if object_mesh and is_resonance:
		object_mesh.set_surface_override_material(0, null)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func get_frequency_component():
	if has_node("FrequencyComponent"):
		return get_node("FrequencyComponent")
		
func get_amplitude_component():
	if has_node("AmplitudeComponent"):
		return get_node("AmplitudeComponent")

func _on_wave_pulse_frequency_interacted(frequency, amplitude):
	print("Interagido")
	if has_node("FrequencyComponent") and has_node("AmplitudeComponent"):
		var frequency_component = get_node("FrequencyComponent")
		var amplitude_component = get_node("AmplitudeComponent")
		
		if frequency_component.has_method("get_frequency") and amplitude_component.has_method("get_amplitude"):
			if frequency_component.get_frequency() == frequency and amplitude_component.get_amplitude() == amplitude and not oscilating:
				object_mesh.set_surface_override_material(0, frequency_wave_material)
				oscilating = true
		
