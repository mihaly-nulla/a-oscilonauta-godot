extends InteractorComponent

@export var player: CharacterBody3D
@export var interaction_states : Dictionary
@export var player_hud : Control

var _objects_in_area = 0

signal set_interaction_state(_interaction_state : MovementState)
#Armazena o objeto que pode ser interagido mais próximo a todo momento
var cached_closest : InteractableComponent

func _ready() -> void:
	controller = player
	
func _physics_process(delta : float) -> void:
	var new_closest : InteractableComponent = get_closest_interactable_object()
	if new_closest != cached_closest:
		if is_instance_valid(cached_closest):
			unfocus(cached_closest)
		if new_closest:
			focus(new_closest)
			
		cached_closest = new_closest
		
func _input(event : InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if cached_closest:
			print("Interact")
			interact(cached_closest)
			
func _on_area_exited(area) -> void:
	#if area is InteractableComponent:
		#player_hud.hide_interact_button()
	if area is InteractableComponent:
		if area is InteractableLightComponent:
			if area.check_if_oscilating():
				_objects_in_area = max(0, _objects_in_area - 1)
		else:
			_objects_in_area = max(0, _objects_in_area - 1)
			
		if _objects_in_area == 0:
			player_hud.hide_interact_button()
		

func _on_area_entered(area):
	if area is InteractableComponent and area is not ActivationInteractableComponent:
		if area is InteractableLightComponent:
			if area.check_if_oscilating():
				_objects_in_area += 1
		else:
			_objects_in_area += 1
			
		if _objects_in_area > 0:
			player_hud.show_interact_button()
