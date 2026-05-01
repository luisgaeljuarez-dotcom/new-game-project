extends Node2D

#Variables privadas
@export var niveles: Array[PackedScene]
@export var controlador_partida: ControladorPartida

#Variables publicas
var _nivel_actual: int = 1
var _nivel_instanciado: Node

#Funcion de ejecutar
func _ready() -> void:
	if ControladorGlobal.nivel > 1:
		_cargar_nivel()
	else:	
		_crear_nivel(_nivel_actual)

#Funcion de crear nivell
func _crear_nivel(numero_nivel: int):
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)
	
	#Devolvera un array con todos los hijos del nivel instanciadoo
	var hijos = _nivel_instanciado.get_children() 
	for i in hijos.size():
		if hijos[i].is_in_group("personajes"):
			hijos[i].personaje_muerto.connect(_reiniciar_nivel)
			break
			
		# Guardar y cargar partida
		ControladorGlobal.nivel = numero_nivel
		controlador_partida.guardar_partida()
	
# Funcion de eliminar nivel
func _eliminar_nivel():
	_nivel_instanciado.queue_free()
	
# Funcion de reiniciar nivel
func _reiniciar_nivel():
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)

func siguiente_nivel():
	_nivel_actual +=1
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
	
func _cargar_nivel():
	_nivel_actual = ControladorGlobal.nivel
	_crear_nivel.call_deferred(_nivel_actual)
