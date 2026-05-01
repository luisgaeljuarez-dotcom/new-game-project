extends RigidBody2D

# Variables publicas
@export var raycast: RayCast2D

#Funcion para que el bloque caiga por gravedad
func _physics_process(_delta: float) -> void:
	if raycast.get_collider() != null:
		freeze = false
