extends CharacterBody2D

signal personaje_muerto

#Variables publicas
@export var animacion: AnimatedSprite2D 
@export var area_2d: Area2D
@export var material_personaje_rojo: ShaderMaterial

#Variables privadas
var _velocidad: float = 100.0
var _velocidad_salto: float = -300.0
var _muerto: bool

#Shaders
func _ready():
	add_to_group("personajes")
	area_2d.body_entered.connect(_on_area_2d_body_entered)

#Shader de daño
func _physics_process(delta):
	if _muerto:
		return
	
	#Gravedad
	velocity += get_gravity() * delta
	
	#Salto
	if Input.is_action_just_pressed("saltar") and is_on_floor():
		velocity.y = _velocidad_salto
	
	#Movimiento lateral
	if Input.is_action_pressed("derecha"):
		velocity.x = _velocidad
		animacion.flip_h = true
	elif Input.is_action_pressed("izquierda"):
		velocity.x = -_velocidad
		animacion.flip_h = false
	else:
		velocity.x = 0
	move_and_slide()
	
	#Animacion
	if !is_on_floor():
		animacion.play("saltar")
	elif velocity.x != 0:
		animacion.play("correr")
	else:
		animacion.play("idle")

#Funcion de shader
func _on_area_2d_body_entered(_body: Node2D) -> void:
	animacion.material = material_personaje_rojo
	_muerto = true
	animacion.stop()
	
	#Timer
	var timer: Timer = Timer.new()
	add_child(timer)
	timer.start(0.50)
	await timer.timeout
	personaje_muerto.emit()
	
	#Poner el contador de muertes
	ControladorGlobal.sumar_muerte()
