extends Node3D

var object_mesh : MeshInstance3D
var frequency_wave_material
# Called when the node enters the scene tree for the first time.
func _ready():
	frequency_wave_material = ResourceLoader.load("res://assets/vfx/materials/obj_wave_shader_material.tres")
	object_mesh = self.get_node_or_null("ObjectMesh")
	if object_mesh:
		object_mesh.set_surface_override_material(0, null)
		print("ObjectMesh encontrado e material removido.")
	else:
		print("ObjectMesh não encontrado!")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_wave_pulse_frequency_interacted(frequency, amplitude):
	print("Interagido")
	if has_node("FrequencyComponent") and has_node("AmplitudeComponent"):
		var frequency_component = get_node("FrequencyComponent")
		var amplitude_component = get_node("AmplitudeComponent")
		
		if frequency_component.has_method("get_frequency") and amplitude_component.has_method("get_amplitude"):
			if frequency_component.get_frequency() == frequency and amplitude_component.get_amplitude() == amplitude:
				object_mesh.set_surface_override_material(0, frequency_wave_material)
				print("Pisca pisca estrelinha")
			else:
				print("Valores errados")
		else:
			print("Nao e objeto de frequencia")
	else:
		print("ERRO")
		
