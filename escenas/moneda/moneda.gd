extends Node2D

# Variables publicas
@export var area_2d: Area2D
@export var reproductor: AudioStreamPlayer2D

var contenedor_monedas: ContenedorMonedas #Llamo al script de contenedor

# funcion de ejecucion
func _ready() -> void:
	area_2d.body_entered.connect(_recogida)
	
	_iniciar_animacion()
	
#funcion para recoger moneda
func _recogida(_body):
	contenedor_monedas.moneda_recogida()
	reproductor.reparent(get_parent().get_parent().get_parent())
	reproductor.play()
	queue_free()

#Funcion para animacion de moneda
func _iniciar_animacion():
	var tween: Tween = create_tween()
	tween.set_loops(0)
	tween.tween_property(self, "position:y", position.y -5, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position:y", position.y +5, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	
