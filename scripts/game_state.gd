extends Node

const LEVELS := [
	"res://scenes/levels/level_1.tscn",
	"res://scenes/levels/level_2.tscn",
]

var current_level_index: int = 0
var unlocked_level: int = 0

func level_count() -> int:
	return LEVELS.size()


func is_unlocked(index: int) -> bool:
	return index >= 0 and index < level_count() and index <= unlocked_level


func load_level(index: int) -> void:
	if index < 0 or index >= LEVELS.size():
		return
	current_level_index = index
	get_tree().call_deferred("change_scene_to_file", LEVELS[index])


func complete_level(index: int) -> void:
	var next := index + 1
	if next < LEVELS.size():
		if next > unlocked_level:
			unlocked_level = next
		load_level(next)
	else:
		get_tree().call_deferred("change_scene_to_file", "res://scenes/levelSelector.tscn")
