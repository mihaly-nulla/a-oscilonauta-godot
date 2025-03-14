extends InteractorComponent

class_name BuoyancyAreaComponent

@export var water_plane : MeshInstance3D


func send_water_position():
	var list : Array[Area3D] = get_overlapping_areas()
	for interactable in list:
		pass
