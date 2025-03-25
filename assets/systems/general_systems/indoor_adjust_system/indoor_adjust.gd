extends MeshInstance3D

func _on_player_entered(body : Node3D):
	if body.has_node("MovementController"):
		var tween : Tween = create_tween().set_ease(Tween.EASE_IN)
		tween.tween_method(set_dissolve, 1.0, 0.0, 0.7)
	
func _on_player_exited(body : Node3D):
	if body.has_node("MovementController"):
		var tween : Tween = create_tween().set_ease(Tween.EASE_OUT)
		tween.tween_method(set_dissolve, 0.0, 1.0, 0.7)

func set_dissolve(dissolve : float):
	(get_surface_override_material(0) as ShaderMaterial).set_shader_parameter("opacity",dissolve)
	
