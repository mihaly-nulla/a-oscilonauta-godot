extends InteractableComponent


class_name ActivationInteractableComponent
@export var animation_player : AnimationPlayer
@export var needed_interactors : int
var interactable_list : Array[ActivationInteractorComponent]
var activated : bool = false


func _process(delta):
	if not activated and interactable_list.size() == needed_interactors:
		animation_player.play("bridge_activation")
		activated = true

func _on_interacted(interactor):
	if interactor is ActivationInteractorComponent:
		interactable_list.append(interactor)
