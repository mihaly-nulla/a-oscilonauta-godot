extends Node3D

func _on_interacted(interactor):
	print("Oi, sou eu")
	Dialogic.start("opened_the_gate")
