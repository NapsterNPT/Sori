extends Node2D

@onready var levelButtons: Array[Button] = [
	$"Control/Level 0",
	$"Control/Level 1",
	$"Control/Level 2",
	$"Control/Level 3",
	$"Control/Level 4",
	$"Control/Level 5",
	$"Control/Level 6",
	$"Control/Level 7",
	$"Control/Level 8",
	$"Control/Level 9",
	$"Control/Level 10",
	$"Control/Level 11",
]

@onready var line: Line2D = $Line2D


func _ready() -> void:
	for i in levelButtons.size():
		levelButtons[i].disabled = not GameState.is_unlocked(i)


func _on_level_0_pressed() -> void:
	var point: int = line.points.size() - 2
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(0)


func _on_level_1_pressed() -> void:
	var point: int = line.points.size() - 3
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(1)


func _on_level_2_pressed() -> void:
	var point: int = line.points.size() - 4
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(2)


func _on_level_3_pressed() -> void:
	var point: int = line.points.size() - 5
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(3)


func _on_level_4_pressed() -> void:
	var point: int = line.points.size() - 6
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(4)


func _on_level_5_pressed() -> void:
	var point: int = line.points.size() - 7
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(5)


func _on_level_6_pressed() -> void:
	var point: int = line.points.size() - 8
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(6)


func _on_level_7_pressed() -> void:
	var point: int = line.points.size() - 9
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(7)


func _on_level_8_pressed() -> void:
	var point: int = line.points.size() - 10
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(8)


func _on_level_9_pressed() -> void:
	var point: int = line.points.size() - 11
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(9)


func _on_level_10_pressed() -> void:
	var point: int = line.points.size() - 12
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(10)


func _on_level_11_pressed() -> void:
	var point: int = line.points.size() - 13
	if point >= 0 and point < line.points.size():
		GameState.menuPoint = point
	GameState.load_level(11)
