extends Control

# Variables publicas
@export var label: Label

#Inicio
func _ready() -> void:
	ControladorGlobal.muertes_actualizado.connect(_actualizar_texto)
	_actualizar_texto()

func _actualizar_texto():
	label.text = str(ControladorGlobal.muertes)
