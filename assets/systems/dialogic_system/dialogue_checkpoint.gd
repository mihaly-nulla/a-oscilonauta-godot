extends Area3D

@export var timeline_name : String
@export var should_verify_first_time : bool = false
var first_time : bool = true

func play_checkpoint_dialogue():
	Dialogic.start(timeline_name)
	first_time = false
	
func _on_player_entered_checkpoint(body : Node3D):
	if body.has_node("MovementController"):
		if should_verify_first_time:
			if first_time:
				play_checkpoint_dialogue()
		else:
			play_checkpoint_dialogue()
		
