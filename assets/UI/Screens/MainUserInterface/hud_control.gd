extends Control
@export var atlas_instance : Node3D

@onready var frequency_slider = $PulseControl/FrequencySlider/HSlider
@onready var pulse_hud = $PulseControl
@onready var interact_button = $HUD/F

var atlas_frequency_component = null
var atlas_wave_interactor = null

signal _frequency_interacted_(frequency : float, amplitude : float)
signal _pulse_triggered_()

func _process(delta):
	if pulse_hud.visible:
		_frequency_interacted_.emit(
		 	frequency_slider.get_value(),
			1.0
		)
		
func _input(event):
	if event.is_action_pressed("configure_pulse"):
		if Dialogic.current_timeline == null:
			pulse_hud.visible = not pulse_hud.visible	
			if pulse_hud.visible:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
				Pause.paused = true
			
			else:
				Pause.paused = false
			
	if event.is_action_pressed("ui_cancel") and pulse_hud.visible:
		pulse_hud.visible = not pulse_hud.visible
		Pause.paused = false


func _on_pulse_trigger():
	if pulse_hud.visible:
		_pulse_triggered_.emit()
		
func show_interact_button():
	interact_button.visible = true
	
func hide_interact_button():
	interact_button.visible = false
