extends Node

@export var initial_position : Vector3
@export var final_position : Vector3
@export var object_mesh : MeshInstance3D
var free_to_move : bool = false
var already_moved : bool = false

func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if free_to_move and not already_moved:
		pass
