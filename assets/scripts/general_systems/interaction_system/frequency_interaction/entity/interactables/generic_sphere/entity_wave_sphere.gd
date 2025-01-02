extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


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
				print("Pisca pisca estrelinha")
			else:
				print("Valores errados")
		else:
			print("Nao e objeto de frequencia")
	else:
		print("ERRO")
		
