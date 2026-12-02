extends CharacterBody2D

const SPEED: float = 400.0
const ACCELERATION: float = 3200.0
const DECELERATION: float = 4000.0

const JUMP_VELOCITY: float = -900.0
const FALL_GRAVITY_MULTIPLIER: float = 1.6
const MAX_FALL_SPEED: float = 1600.0
const COYOTE_TIME: float = 0.1
const JUMP_BUFFER_TIME: float = 0.12
const EJECT_SPEED: float = 1000.0
const EJECT_LIFT: float = 80.0
const EJECT_MAX_RETRIES: int = 5

var coyote_timer: float = 0.0
var jump_buffer_timer: float = 0.0
var active_shape: CollisionShape2D
var eject_pending: bool = false
var eject_retries: int = 0
var dead: bool = false

func play_death() -> void:
	dead = true
	velocity = Vector2.ZERO
	$AnimatedSprite2D.play("death")
	$AnimationPlayer.play("death")

func request_eject() -> void:
	eject_pending = true
	eject_retries = 0

func _ready() -> void:
	set_life_visual(4)

func set_life_visual(lives: int) -> void:
	if lives > 0:
		$AnimatedSprite2D.play(str(lives))
	for child in get_children():
		if child is CollisionShape2D:
			child.disabled = child.name != str(lives)
			if not child.disabled:
				active_shape = child

func _physics_process(delta: float) -> void:
	if dead:
		return
	if eject_pending:
		if _try_eject():
			eject_pending = false
		else:
			eject_retries += 1
			if eject_retries >= EJECT_MAX_RETRIES:
				eject_pending = false
	apply_gravity(delta)
	handle_jump(delta)
	handle_horizontal(delta)
	move_and_slide()

func _try_eject() -> bool:
	if active_shape == null:
		return false
	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = active_shape.shape
	query.transform = active_shape.global_transform
	query.collision_mask = collision_mask
	query.exclude = [get_rid()]
	if get_world_2d().direct_space_state.intersect_shape(query, 1).is_empty():
		return false
	global_position.y -= EJECT_LIFT
	velocity = Vector2.UP * EJECT_SPEED
	velocity.x = 0.0
	return true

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
