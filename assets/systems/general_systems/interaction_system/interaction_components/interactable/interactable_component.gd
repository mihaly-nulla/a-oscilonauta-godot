extends Area3D


class_name InteractableComponent

#Sinal emitido quando um objeto olha na minha direção
signal _on_area_(interactor : InteractorComponent)
#Sinal emitido quando um objeto deixa de olhar na minha direção
signal _off_area_(interactor : InteractorComponent)
#Sinal emitido quando um objeto interage comigo
signal _interacted_(interactor : InteractorComponent)
#Sinal emitido quando um objeto quer cancelar a interação
signal _cancel_interaction_(interactor : InteractorComponent)
