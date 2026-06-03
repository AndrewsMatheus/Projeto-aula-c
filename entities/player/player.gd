extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@export var health := 3

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hud = $"../HUD"

var preparing_jump := false

func _ready() -> void:
	play_animation("idle")

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not preparing_jump:
		start_jump()

	var direction := Input.get_axis("left", "right")

	if not preparing_jump:
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true

	move_and_slide()

	if not preparing_jump:
		update_animation(direction)

func start_jump():

	preparing_jump = true

	play_animation("jump")

	await get_tree().create_timer(0.15).timeout

	velocity.y = JUMP_VELOCITY

	preparing_jump = false

func update_animation(direction: float) -> void:

	if not is_on_floor():
		play_animation("jump")
		return

	if direction != 0:
		play_animation("walk")
		return

	play_animation("idle")

func play_animation(anim_name: String) -> void:
	if sprite.animation != anim_name:
		sprite.play(anim_name)
