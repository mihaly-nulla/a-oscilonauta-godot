extends Node3D

@onready var frequency_component = $WaveOscilator/FrequencyComponent
@onready var wave_interactor = $WaveOscilator/WaveInteractorComponent

func get_oscilator_frequency_component():
	return frequency_component
	
func get_wave_interactor():
	return wave_interactor
	
	
func _on_wave_changed(frequency, amplitude):
	frequency_component.set_frequency(frequency)
	
func _on_pulse_toggled():
	wave_interactor.expanding = not wave_interactor.expanding
