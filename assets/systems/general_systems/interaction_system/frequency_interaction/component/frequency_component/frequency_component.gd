extends Node

class_name FrequencyComponent

@export var frequency : float

func get_frequency() -> float:
	return frequency
	
func increment_by_5() -> void:
	frequency+=5
	print(frequency)
func decrement_by_5() -> void:
	frequency-=5
	print(frequency)
