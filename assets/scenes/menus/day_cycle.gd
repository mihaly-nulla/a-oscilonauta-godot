extends DirectionalLight3D

var timer = 0
var rotation_interval = 10.0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	rotate(Vector3(-1,0,0), 0.002)
