extends InteractableComponent


class_name InteractableUIComponent

@onready var ui_control = $Sliders
@onready var amplitude_slider = $Sliders/AmplitudeControl/HSlider
@onready var frequency_slider = $Sliders/FrequencyControl/HSlider

@export var wave_ressonance_component : WaveRessonanceComponent

var active_slider : bool
var frequency : float 
var amplitude : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func interact(interactable : InteractableComponent) -> void:
	interactable._interacted_.emit(self)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if ui_control.visible:
		wave_ressonance_component._frequency_interacted_.emit(
		 	frequency_slider.get_value(),
			amplitude_slider.get_value()
		)
		if Input.is_action_just_pressed("ui_cancel"):
			interact(self)

func _on_interacted(interactor):
	ui_control.visible = not ui_control.visible
	if ui_control.visible:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		Pause.paused = true
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		Pause.paused = false
