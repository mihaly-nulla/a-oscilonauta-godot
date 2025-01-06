extends InteractorComponent

@export var max_radius = 10.0
@export var contraction_speed = 5.0

var expansion_speed
var current_radius = 0.0
var AreaColisionShape : CollisionShape3D
var expanding = false
var contracting = false

var parent_frequency_component : Node
var parent_amplitude_component : Node
var interactables_on_area : Array[Area3D]

# Called when the node enters the scene tree for the first time.
func _ready():
	var root_parent = get_parent()
	if root_parent:
		if root_parent.has_node("FrequencyComponent") and root_parent.has_node("AmplitudeComponent"):
			parent_frequency_component = root_parent.get_node("FrequencyComponent")
			parent_amplitude_component = root_parent.get_node("AmplitudeComponent")
	AreaColisionShape = $CollisionComponent

func _physics_process(delta):
	if expanding:
		var expansion_speed_by_frequency = parent_frequency_component.get_frequency() / 64
		if expansion_speed_by_frequency > 2.0:
			expansion_speed = expansion_speed_by_frequency
		else:
			expansion_speed = 2.0
				
		current_radius += expansion_speed * delta
		if current_radius > max_radius:
			current_radius = max_radius
			expanding = false
			contracting = true
	elif contracting:
		current_radius = 0.0
		contracting = false
		#current_radius -= contraction_speed * delta
		#if current_radius < 0.0:
			#current_radius = 0.0
			#contracting = false
	AreaColisionShape.shape.radius = current_radius
	
func _input(event):
	if event.is_action_pressed("interact"):
		expanding = !expanding
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	interactables_on_area = get_interactable_object_list_on_area()
	
	if interactables_on_area.size() > 0:
		if current_radius >= max_radius:
			for interactable in interactables_on_area:
				if interactable is WaveInteractableComponent:
					interactable._frequency_interacted_.emit(
																parent_frequency_component.get_frequency(), 
																parent_amplitude_component.get_amplitude()
															)
