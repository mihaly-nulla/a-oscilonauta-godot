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


func _process(delta):
	if not activated and interactors_list.size() == needed_interactors:
		if activation_type == 1:
			should_activate = true
		if activation_type == 3:
			create_current_activated_list()
			print("Lista de valores:", current_value_list)
			print("Ordem:", order)
			if current_value_list == order:
				should_activate = true
			clear_lists()
	
	if should_activate:
		animation_player.play("activation")
		activated = true
			
			

func _on_interacted(interactor):
	if interactor is ActivationInteractorComponent:
		interactors_list.append(interactor)
		print("Tamanho da lista: ", interactors_list.size())
