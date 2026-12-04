extends Control

@onready var level_buttons: Array[Button] = [
	$"VBoxContainer/HBoxContainer/Level 1",
	$"VBoxContainer/HBoxContainer/Level 2",
	$"VBoxContainer/HBoxContainer/Level 3",
	$"VBoxContainer/HBoxContainer2/Level 4",
	$"VBoxContainer/HBoxContainer2/Level 5",
	$"VBoxContainer/HBoxContainer2/Level 6",
]


func _ready() -> void:
	for i in level_buttons.size():
		level_buttons[i].disabled = not GameState.is_unlocked(i)


func _on_level_1_pressed() -> void:
	GameState.load_level(0)


func _on_level_2_pressed() -> void:
	GameState.load_level(1)


func _on_level_3_pressed() -> void:
	GameState.load_level(2)


func _on_level_4_pressed() -> void:
	GameState.load_level(3)


func _on_level_5_pressed() -> void:
	GameState.load_level(4)


func _on_level_6_pressed() -> void:
	GameState.load_level(5)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mainMenu.tscn")
