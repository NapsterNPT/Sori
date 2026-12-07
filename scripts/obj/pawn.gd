extends Node2D

const SPEED: float = 400.0

var pathPoints: Array[Vector2] = []
var pathIndex: int = 0
var pathTargetIndex: int = -1
var pathStart: Vector2 = Vector2.ZERO
var pathProgress: float = 0.0


func _ready() -> void:
	set_physics_process(false)


func setup(line: Line2D) -> void:
	pathPoints.clear()
	for point in line.points:
		pathPoints.append(line.global_transform * point)
	pathIndex = _nearest_index(global_position)
	pathTargetIndex = -1
	pathProgress = 0.0


func set_active(active: bool) -> void:
	set_physics_process(active)


func is_moving() -> bool:
	return pathTargetIndex != -1


func reset_to_point(idx: int) -> void:
	if idx < 0 or idx >= pathPoints.size():
		return
	pathIndex = idx
	pathTargetIndex = -1
	pathProgress = 0.0
	global_position = pathPoints[idx]


func _physics_process(delta: float) -> void:
	handle_path_move(delta)


func handle_path_move(delta: float) -> void:
	if pathTargetIndex == -1:
		if Input.is_action_just_pressed("right"):
			_step_path(1.0)
		elif Input.is_action_just_pressed("left"):
			_step_path(-1.0)
	if pathTargetIndex == -1:
		return
	var target := pathPoints[pathTargetIndex]
	var segment := maxf(pathStart.distance_to(target), 0.001)
	pathProgress = minf(pathProgress + SPEED * delta / segment, 1.0)
	global_position = pathStart.lerp(target, smoothstep(0.0, 1.0, pathProgress))
	if pathProgress >= 1.0:
		global_position = target
		pathIndex = pathTargetIndex
		pathTargetIndex = -1


func _step_path(direction: float) -> void:
	var target := pathIndex - int(direction)
	if target < 0 or target >= pathPoints.size():
		return
	pathStart = global_position
	pathProgress = 0.0
	pathTargetIndex = target


func _nearest_index(pos: Vector2) -> int:
	var best := 0
	for i in pathPoints.size():
		if pathPoints[i].distance_squared_to(pos) < pathPoints[best].distance_squared_to(pos):
			best = i
	return best
