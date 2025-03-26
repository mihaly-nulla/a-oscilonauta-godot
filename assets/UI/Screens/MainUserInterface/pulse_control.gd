extends Control

@onready var frequency_slider : HSlider = $FrequencySlider/HSlider
@onready var osciloscope : NinePatchRect = $Osciloscope
@onready var frequency_label : Label = $FrequencySlider/Value

var osciloscope_material

func _process(delta):
	if osciloscope_material == null:
		osciloscope_material = osciloscope.material as ShaderMaterial
	else:
		osciloscope_material.set_shader_parameter("freq", frequency_slider.get_value())
		frequency_label.text = str(frequency_slider.get_value())
	
