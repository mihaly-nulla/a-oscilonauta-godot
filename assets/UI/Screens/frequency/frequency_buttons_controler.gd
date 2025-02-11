extends Control

@export var frequency_component : FrequencyComponent
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_increment_pressed() -> void:
	print("Incrementando")
	frequency_component.increment_by_5()
	
func _on_decrement_pressed() -> void:
	print("Decrementando")
	frequency_component.decrement_by_5()
