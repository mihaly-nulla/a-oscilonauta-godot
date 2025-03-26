extends Control
@export var atlas_instance : Node3D

@onready var frequency_slider = $PulseControl/FrequencySlider/HSlider
@onready var pulse_hud = $PulseControl
var atlas_frequency_component = null

signal _frequency_interacted_(frequency : float, amplitude : float)

func _process(delta):
	if pulse_hud.visible:
		_frequency_interacted_.emit(
		 	frequency_slider.get_value(),
			1.0
		)
		
func _input(event):
	if event.is_action_pressed("configure_pulse"):
		pulse_hud.visible = not pulse_hud.visible	
		if pulse_hud.visible:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			Pause.paused = true
			
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			Pause.paused = false
