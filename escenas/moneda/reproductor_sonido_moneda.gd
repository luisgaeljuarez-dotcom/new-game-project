extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	finished.connect(_eliminar)

# Funcion para que la ukltima moneda suene y no se elimine
func _eliminar():
	queue_free()
