extends Area3D

class_name InteractorComponent

var controller: Node3D

func interact(interactable : InteractableComponent) -> void:
	interactable._interacted_.emit(self)
	
func focus(interactable : InteractableComponent) -> void:
	interactable._on_area_.emit(self)
	
func unfocus(interactable : InteractableComponent) -> void:
	interactable._off_area_.emit(self)
	
func cancel_interaction(interactable : InteractableComponent) -> void:
	interactable._cancel_interaction_.emit(self)
	
func get_closest_interactable_object() -> InteractableComponent:
	var list : Array[Area3D] = get_overlapping_areas()
	#print("list of areas", list)
	var distance : float
	var closest_distance : float = INF
	var closest : InteractableComponent = null
	
	for interactable in list:
		distance = interactable.global_position.distance_to(self.global_position)
		
		if distance < closest_distance:
			closest = interactable as InteractableComponent
			closest_distance = distance
	
	return closest
	
func get_interactable_object_list_on_area() -> Array[Area3D]:
	var list : Array[Area3D] = get_overlapping_areas()
	return list
