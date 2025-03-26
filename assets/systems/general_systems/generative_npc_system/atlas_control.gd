extends Node3D

@onready var frequency_component = $WaveOscilator/FrequencyComponent

func get_oscilator_frequency_component():
	return frequency_component
	
	
func _on_wave_changed(frequency, amplitude):
	frequency_component.set_frequency(frequency)
