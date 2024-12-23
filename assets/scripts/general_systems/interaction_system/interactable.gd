extends Area3D

class_name Interactable

#Sinal emitido quando um objeto olha na minha direção
signal focused(interactor : Interactor)
#Sinal emitido quando um objeto deixa de olhar na minha direção
signal unfocused(interactor : Interactor)
#Sinal emitido quando um objeto interage comigo
signal interacted(interactor : Interactor)
