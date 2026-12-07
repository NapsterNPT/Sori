extends Node

const LEVELS := [
	"res://scenes/levels/level_0.tscn",
	"res://scenes/levels/level_1.tscn",
	"res://scenes/levels/level_2.tscn",
	"res://scenes/levels/level_3.tscn",
	"res://scenes/levels/level_4.tscn",
	"res://scenes/levels/level_5.tscn",
	"res://scenes/levels/level_6.tscn",
	"res://scenes/levels/level_7.tscn",
	"res://scenes/levels/level_8.tscn",
	"res://scenes/levels/level_9.tscn",
	"res://scenes/levels/level_10.tscn",
	"res://scenes/levels/level_11.tscn",
]

var currentLevelIndex: int = 0
var unlockedLevel: int = 0
var menuRevealed: bool = false
var menuPoint: int = -1

func level_count() -> int:
	return LEVELS.size()


func is_unlocked(index: int) -> bool:
	return index >= 0 and index < level_count() and index <= unlockedLevel


func load_level(index: int) -> void:
	if index < 0 or index >= LEVELS.size():
		return
	currentLevelIndex = index
	get_tree().call_deferred("change_scene_to_file", LEVELS[index])


func complete_level(index: int) -> void:
	var next := index + 1
	if next < LEVELS.size() and next > unlockedLevel:
		unlockedLevel = next
	go_to_main_menu()


func go_to_main_menu() -> void:
	menuRevealed = true
	get_tree().call_deferred("change_scene_to_file", "res://scenes/mainMenu.tscn")
