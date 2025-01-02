extends Area3D

@export var max_radius = 10.0
@export var expansion_speed = 2.0
@export var contraction_speed = 5.0

var current_radius = 0.0
var AreaColisionShape : CollisionShape3D
var expanding = false
var contracting = false

# Called when the node enters the scene tree for the first time.
func _ready():
	AreaColisionShape = $CollisionComponent

func _input(event):
	if event.is_action_pressed("interact"):
		expanding = !expanding
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if expanding:
		current_radius += expansion_speed * delta
		if current_radius > max_radius:
			current_radius = max_radius
			expanding = false
			contracting = true
	elif contracting:
		current_radius -= contraction_speed * delta
		if current_radius < 0.0:
			current_radius = 0.0
			contracting = false
	AreaColisionShape.shape.radius = current_radius
