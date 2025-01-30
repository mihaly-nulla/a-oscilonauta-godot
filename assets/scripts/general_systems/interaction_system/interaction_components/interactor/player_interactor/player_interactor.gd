extends InteractorComponent

@export var player: CharacterBody3D
@export var interaction_states : Dictionary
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
			#set_interaction_state.emit(interaction_states["interact"])
			interact(cached_closest)
			
func _on_area_exited(area : InteractableComponent) -> void:
	if cached_closest == area:
		unfocus(area)
