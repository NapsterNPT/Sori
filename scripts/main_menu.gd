extends Control

@onready var play_button: Button = $PanelContainer/Play
@onready var quit_button: Button = $Quit


func _ready() -> void:
	play_button.pressed.connect(GameState.go_to_selector)
	quit_button.pressed.connect(_on_quit_pressed)


func _on_quit_pressed() -> void:
	get_tree().quit()
