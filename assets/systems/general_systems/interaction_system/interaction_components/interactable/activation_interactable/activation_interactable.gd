extends InteractableComponent


class_name ActivationInteractableComponent
@export var animation_player : AnimationPlayer
#Deve ser obrigatoriamente uma quantidade par
@export var needed_interactors : int
@export var order : Array = []
#1 - Quantidade, 2 - Por n par de frequência, 3 - Por ordem de pares de frequência
@export var activation_type : int
#0 - Frequência, 1 - Amplitude
@export var type_of_value : bool = 0

var interactors_list : Array[ActivationInteractorComponent]
var activated : bool = false
var should_activate : bool = false
var current_value_list : Array = []

func _ready():
	current_value_list.resize(needed_interactors)
func clear_lists():
	current_value_list.clear()
	interactors_list.clear()
	
func create_current_activated_list():
	for interactor in interactors_list:
		if not type_of_value:
			current_value_list.append(
				interactor.oscilating_object.
				get_frequency_component().get_frequency()
			)
		else:
			current_value_list.append(
				interactor.oscilating_object.
				get_amplitude_component().get_amplitude()
			)

func add_value_to_activated_list(index : int, added_interactor : ActivationInteractorComponent):
	if index >= 0 and index < interactors_list.size():
		if not type_of_value:
			current_value_list.insert(
				index, 
				added_interactor.
				oscilating_object.get_frequency_component().
				get_frequency()
			)
		else:
			current_value_list.insert(
				index, 
				added_interactor.
				oscilating_object.get_amplitude_component().
				get_amplitude()
			)
		


func _process(delta):
	if not activated and interactors_list.size() == needed_interactors:
		if activation_type == 1:
			should_activate = true
		if activation_type == 3:
			current_value_list = current_value_list.filter(
				func(element):
					return element != null
			)
			print("Lista atual:", current_value_list)
			print("Ordem:", order)
			if current_value_list == order:
				should_activate = true
			clear_lists()
			print("Lista atual:", current_value_list)
			print("Ordem:", order)
	
	if should_activate and not activated:
		animation_player.play("activation")
		activated = true
		print("activate")
			
			

func _on_interacted(interactor):
	if interactor is ActivationInteractorComponent:
		interactors_list.append(interactor)
		var inserted_position = interactors_list.find(interactor)
		add_value_to_activated_list(inserted_position, interactor)
		
func _cancel_interaction(interactor):
	if interactors_list.has(interactor):
		print(interactors_list.size())
		var index = interactors_list.find(interactor)
		interactors_list.remove_at(index)
		current_value_list.remove_at(index)
		print("value_list", current_value_list)
