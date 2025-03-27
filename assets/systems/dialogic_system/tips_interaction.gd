extends InteractableComponent

class_name TipsInteractableComponent

@export var timeline_name : String = ""

func _on_player_interacted(interactor):
	if Dialogic.current_timeline == null:
		Dialogic.start(timeline_name)
