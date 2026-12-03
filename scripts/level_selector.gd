extends Control

const LOCKED_MODULATE := Color(0.4, 0.4, 0.4)

@onready var back_button: Button = $Back


func _ready() -> void:
	back_button.pressed.connect(GameState.go_to_main_menu)
	_setup_level_buttons()


func _setup_level_buttons() -> void:
	for child in get_children():
		if child is Button:
			_setup_level_button(child)


func _setup_level_button(button: Button) -> void:
	var button_name := String(button.name)
	if not button_name.begins_with("Level"):
		return
	var index := button_name.trim_prefix("Level").strip_edges().to_int() - 1
	if index < 0:
		return
	var unlocked := GameState.is_unlocked(index)
	button.disabled = not unlocked
	button.modulate = Color.WHITE if unlocked else LOCKED_MODULATE
	if unlocked:
		button.pressed.connect(func() -> void: GameState.load_level(index))
