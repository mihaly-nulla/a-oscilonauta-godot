extends InteractableComponent

class_name WaveRessonanceComponent

@export var should_not_interact_with_pulse : bool = false
#Sinal emitido quando algum pulso com a informação de frequência e amplitude é disparado na minha direção
signal _frequency_interacted_(frequency : float, amplitude : float)
