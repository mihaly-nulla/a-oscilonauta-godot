extends InteractableComponent


class_name InteractableLightComponent
@export var lamp_light : OmniLight3D
@export var wave_sphere : Node3D
	
func toggle_light() -> void:
	if lamp_light:
		if lamp_light.is_visible_in_tree():
			lamp_light.hide()
		else:
			lamp_light.show()
	
func _on_interacted(interactor):
	print("tentando ligar lampada")
	if wave_sphere.oscilating:
		print("ligando lampada")
		toggle_light()
