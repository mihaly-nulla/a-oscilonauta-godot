extends InteractableComponent


class_name InteractableLightComponent
@export var lamp_light : OmniLight3D
@export var wave_fx : MeshInstance3D
@export var wave_sphere : Node3D
@export var can_toggle : bool = false
	
func toggle_light() -> void:
	if lamp_light:
		if not can_toggle:
			if not lamp_light.is_visible_in_tree():
				lamp_light.show()
				wave_fx.show()
		else:
			if not lamp_light.is_visible_in_tree():
				lamp_light.show()
				wave_fx.show()
			else:
				lamp_light.hide()
				wave_fx.hide()
	
func _on_interacted(interactor):
	if check_if_oscilating():
		toggle_light()
		
func check_if_oscilating() -> bool:
	return wave_sphere.oscilating
