extends InteractableComponent


class_name InteractableLightComponent
@export var lamp_light : OmniLight3D
@export var wave_sphere : Node3D
@export var can_toggle : bool = false
	
func toggle_light() -> void:
	if lamp_light:
		if not can_toggle:
			if not lamp_light.is_visible_in_tree():
				lamp_light.show()
		else:
			if not lamp_light.is_visible_in_tree():
				lamp_light.show()
			else:
				lamp_light.hide()
	
func _on_interacted(interactor):
	if wave_sphere.oscilating:
		toggle_light()
