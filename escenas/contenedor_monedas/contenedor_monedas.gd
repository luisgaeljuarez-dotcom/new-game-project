class_name ContenedorMonedas
extends Node

#Variables privadas
var _total_monedas: int
var _monedas_recogidas: int

#Funcion de ejecucion
func _ready() -> void:
	var monedas := get_children()
	_total_monedas = monedas.size()
	
	#Recorre array de monedas
	for moneda in monedas:
		moneda.contenedor_monedas = self
	
# Funcion de alerta para recoger monedas
func moneda_recogida():
	_monedas_recogidas += 1
	
	#Condicion para superar el nivel
	if _monedas_recogidas == _total_monedas:
		get_parent().get_parent().siguiente_nivel()
