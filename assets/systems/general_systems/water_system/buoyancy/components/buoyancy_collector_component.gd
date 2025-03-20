extends InteractableComponent

class_name BuoyancyCollector

@onready var floatable_component = get_parent()

func _on_interacted(water_plane : MeshInstance3D):
	if floatable_component.has_method("calculate_buoyancy"):
		floatable_component.water = water_plane
	
