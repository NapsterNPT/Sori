extends CharacterBody2D

const SPEED: float = 400.0
const ACCELERATION: float = 3200.0
const DECELERATION: float = 4000.0

const JUMP_VELOCITY: float = -900.0
const FALL_GRAVITY_MULTIPLIER: float = 1.6
const MAX_FALL_SPEED: float = 1600.0
const COYOTE_TIME: float = 0.1
const JUMP_BUFFER_TIME: float = 0.12

var coyote_timer: float = 0.0
var jump_buffer_timer: float = 0.0

func _ready() -> void:
	set_life_visual(4)

func set_life_visual(lives: int) -> void:
	if lives > 0:
		$AnimatedSprite2D.play(str(lives))
	for child in get_children():
		if child is CollisionShape2D:
			child.disabled = (child.name != str(lives))

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	handle_jump(delta)
	handle_horizontal(delta)
	move_and_slide()

func apply_gravity(delta: float) -> void:
	if is_on_floor():
		return
	var gravity := get_gravity().y
	if velocity.y >= 0.0:
		gravity *= FALL_GRAVITY_MULTIPLIER
	velocity.y = minf(velocity.y + gravity * delta, MAX_FALL_SPEED)

func handle_jump(delta: float) -> void:
	if is_on_floor():
		coyote_timer = COYOTE_TIME
	else:
		coyote_timer = maxf(coyote_timer - delta, 0.0)

	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = JUMP_BUFFER_TIME
	else:
		jump_buffer_timer = maxf(jump_buffer_timer - delta, 0.0)

	if jump_buffer_timer > 0.0 and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer_timer = 0.0
		coyote_timer = 0.0

func handle_horizontal(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	var target_speed := direction * SPEED
	var accel := DECELERATION if is_zero_approx(direction) else ACCELERATION
	velocity.x = move_toward(velocity.x, target_speed, accel * delta)
