extends Node3D

const max_limit = 57.838
const min_limit = 0.0
@onready var elevator = $old_elevator/Elevator
@onready var elevator_animation = $AnimationPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_elevator_interacted(interactor):
	if elevator.position.y == 0.0:
		elevator_animation.play("down_to_up")
	elif elevator.position.y >= 57:
		elevator_animation.play("up_to_down")
		
	
