extends Node

const BG_DARK := Color("1e1e1e")
const BG_LIGHT := Color("f3f3f3")

var lives: int = 4
var dark_active: bool = true

@onready var dark: TileMap = $Dark
@onready var light: TileMap = $Light
@onready var player = $CharacterBody2D

func _ready() -> void:
	_set_active(dark_active)
	player.set_life_visual(lives)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("switch"):
		_swap()
	elif event.is_action_pressed("ui_cancel"):
		GameState.go_to_selector()

func _swap() -> void:
	if lives <= 0:
		return
	lives -= 1
	dark_active = not dark_active
	_set_active(dark_active)
	player.set_life_visual(lives)
	if lives <= 0:
		player.play_death()
		await get_tree().create_timer(1.0).timeout
		get_tree().reload_current_scene()
		return
	player.request_eject()

func _set_active(dark_on: bool) -> void:
	dark.visible = dark_on
	dark.set_layer_enabled(0, dark_on)
	light.visible = not dark_on
	light.set_layer_enabled(0, not dark_on)
	RenderingServer.set_default_clear_color(BG_DARK if dark_on else BG_LIGHT)
