extends Node

@onready var pawn = $Node2D/Pawn
@onready var line: Line2D = $Node2D/Line2D

var selectionActive := false
var revealing := false

func _ready() -> void:
	$PlayAnimation.animation_finished.connect(_on_play_finished)
	pawn.setup(line)
	if GameState.menuRevealed:
		_reveal_instantly()
	else:
		pawn.set_active(false)

func _reveal_instantly() -> void:
	$PlayAnimation.play("PlayAnimation")
	$PlayAnimation.seek($PlayAnimation.current_animation_length, true)
	$PlayAnimation.pause()
	_restore_point()
	revealing = true
	selectionActive = true
	pawn.set_active(true)
	_update_selection()

func _restore_point() -> void:
	var idx: int = GameState.menuPoint
	if idx < 0 or idx >= line.points.size():
		return
	pawn.reset_to_point(idx)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		_pan_to_title()
	if selectionActive:
		_update_selection()

func _on_play_pressed() -> void:
	revealing = true
	selectionActive = false
	pawn.set_active(false)
	$PlayAnimation.speed_scale = 1.0
	$PlayAnimation.play("PlayAnimation")

func _on_settings_pressed() -> void:
	_leave_to("res://scenes/menu/settings.tscn")

func _on_credits_pressed() -> void:
	_leave_to("res://scenes/menu/credits.tscn")

func _leave_to(path: String) -> void:
	selectionActive = false
	pawn.set_active(false)
	GameState.save_progress()
	get_tree().change_scene_to_file(path)

func _on_quit_pressed() -> void:
	get_tree().quit()

func _pan_to_title() -> void:
	if not revealing and not selectionActive:
		return
	revealing = false
	selectionActive = false
	pawn.set_active(false)
	$PlayAnimation.speed_scale = 1.0
	$PlayAnimation.play("PlayAnimation", -1, -1.0, true)

func _on_play_finished(animName: StringName) -> void:
	if animName != "PlayAnimation":
		return
	if revealing:
		selectionActive = true
		pawn.set_active(true)
		_update_selection()
	else:
		selectionActive = false

func _update_selection() -> void:
	var idx: int = pawn.pathIndex
	var levelIndex := _level_index_for_point(idx)
	if levelIndex < 0:
		return
	var unlocked := GameState.is_unlocked(levelIndex)
	if Input.is_action_just_pressed("interact") and not pawn.is_moving() and unlocked:
		_start_level(levelIndex)

func _level_index_for_point(pointIndex: int) -> int:
	return line.points.size() - 2 - pointIndex

func _start_level(levelIndex: int) -> void:
	GameState.menuPoint = pawn.pathIndex
	GameState.save_progress()
	selectionActive = false
	GameState.load_level(levelIndex)
