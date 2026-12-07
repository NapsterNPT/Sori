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

const SAVE_PATH := "user://save.cfg"


func _ready() -> void:
	load_progress()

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
	save_progress()
	go_to_main_menu()

func go_to_main_menu() -> void:
	menuRevealed = true
	get_tree().call_deferred("change_scene_to_file", "res://scenes/menu/mainMenu.tscn")

func save_progress() -> void:
	var config := ConfigFile.new()
	config.set_value("progress", "unlockedLevel", unlockedLevel)
	config.set_value("progress", "menuPoint", menuPoint)
	config.set_value("progress", "currentLevelIndex", currentLevelIndex)
	config.save(SAVE_PATH)

func load_progress() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	unlockedLevel = clampi(int(config.get_value("progress", "unlockedLevel", unlockedLevel)), 0, level_count() - 1)
	menuPoint = int(config.get_value("progress", "menuPoint", menuPoint))
	currentLevelIndex = clampi(int(config.get_value("progress", "currentLevelIndex", currentLevelIndex)), 0, level_count() - 1)

func reset_progress() -> void:
	unlockedLevel = 0
	menuPoint = -1
	currentLevelIndex = 0
	save_progress()
