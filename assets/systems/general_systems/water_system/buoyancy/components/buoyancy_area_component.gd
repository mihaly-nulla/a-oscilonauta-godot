extends InteractorComponent

class_name BuoyancyAreaComponent

@onready var water_plane : MeshInstance3D = get_parent()

func send_water_position():
	var list : Array[Area3D] = get_overlapping_areas()
	for interactable in list:
		if interactable is BuoyancyCollector:
			print("FoundObject")
			if water_plane.has_method("update_parameters"):
				interactable._interacted_.emit(water_plane)

func _on_area_entered(interactable):
	send_water_position()
