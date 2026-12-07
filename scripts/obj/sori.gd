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

var coyoteTimer: float = 0.0
var jumpBufferTimer: float = 0.0
var activeShape: CollisionShape2D
var ejectPending: bool = false
var ejectRetries: int = 0
var dead: bool = false

func play_death() -> void:
	dead = true
	velocity = Vector2.ZERO
	$AnimatedSprite2D.play("death")
	$AnimationPlayer.play("death")

func request_eject() -> void:
	ejectPending = true
	ejectRetries = 0

func _ready() -> void:
	set_life_visual(4)

func set_life_visual(lives: int) -> void:
	if lives > 0:
		$AnimatedSprite2D.play(str(lives))
	for child in get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", child.name != str(lives))
			if child.name == str(lives):
				activeShape = child

func _physics_process(delta: float) -> void:
	if dead:
		return
	if ejectPending:
		if _try_eject():
			ejectPending = false
		else:
			ejectRetries += 1
			if ejectRetries >= EJECT_MAX_RETRIES:
				ejectPending = false
	apply_gravity(delta)
	handle_jump(delta)
	handle_horizontal(delta)
	move_and_slide()

func _try_eject() -> bool:
	if activeShape == null:
		return false
	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = activeShape.shape
	query.transform = activeShape.global_transform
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
		coyoteTimer = COYOTE_TIME
	else:
		coyoteTimer = maxf(coyoteTimer - delta, 0.0)

	if Input.is_action_just_pressed("jump"):
		jumpBufferTimer = JUMP_BUFFER_TIME
	else:
		jumpBufferTimer = maxf(jumpBufferTimer - delta, 0.0)

	if jumpBufferTimer > 0.0 and coyoteTimer > 0.0:
		velocity.y = JUMP_VELOCITY
		jumpBufferTimer = 0.0
		coyoteTimer = 0.0

func handle_horizontal(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	var targetSpeed := direction * SPEED
	var accel := DECELERATION if is_zero_approx(direction) else ACCELERATION
	velocity.x = move_toward(velocity.x, targetSpeed, accel * delta)
