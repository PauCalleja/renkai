extends CharacterBody2D

@export var speed: float = 300.0
@export var jump_velocity: float = -450.0

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var animated_sprite: AnimatedSprite2D = $Sprite


func _physics_process(delta: float) -> void:

	# Gravedad
	if not is_on_floor():
		velocity.y += gravity * delta

	# Movimiento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	# Salto
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# Aplicar movimiento
	move_and_slide()

	# Animaciones
	update_animation(direction)


func update_animation(direction: float) -> void:

	# Orientación
	if direction != 0:
		animated_sprite.flip_h = direction < 0

	# En el aire
	if not is_on_floor():
		if velocity.y < 0:
			animated_sprite.play("jump")

	# En el suelo
	elif direction != 0:
		animated_sprite.play("walk")

	else:
		animated_sprite.play("idle")
