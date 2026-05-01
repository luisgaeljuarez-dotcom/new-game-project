extends Node

# Señal para que las muertes se actualicen
signal muertes_actualizado

#Variable publicas
var nivel: int
var muertes: int

# Funcion para sumar muerte
func sumar_muerte():
	muertes +=1
	muertes_actualizado.emit()
