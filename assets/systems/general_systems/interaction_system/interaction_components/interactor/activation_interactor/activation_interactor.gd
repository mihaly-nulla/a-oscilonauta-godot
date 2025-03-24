extends InteractorComponent

class_name ActivationInteractorComponent

#Armazena o objeto que pode ser interagido mais próximo a todo momento
@export var light : OmniLight3D
@export var oscilating_object : Node3D

var cached_closest : ActivationInteractableComponent
var already_tried_to_activate : bool = false

			
func _physics_process(delta):
	var list_of_objects : Array[Area3D] = get_interactable_object_list_on_area()
	if not already_tried_to_activate:
		for area in list_of_objects:
			if area is ActivationInteractableComponent:
				cached_closest = area

		
func _process(delta):
	if oscilating_object:
		if light.visible and not already_tried_to_activate:
			if cached_closest:
				already_tried_to_activate = true
				interact(cached_closest)
		elif not light.visible:
			already_tried_to_activate = false
			if cached_closest:
				cancel_interaction(cached_closest)
	#if not already_tried_to_activate:
		#if oscilating_object.oscilating and light.visible:
			#if cached_closest:
				#already_tried_to_activate = true
				#interact(cached_closest)
		
