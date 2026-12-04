extends Node

const BG_DARK := Color("1e1e1e")
const BG_LIGHT := Color("f3f3f3")

var lives: int = 4
var dark_active: bool = true

@onready var dark: TileMapLayer = $Dark
@onready var light: TileMapLayer = $Light
@onready var player = $CharacterBody2D
@onready var hint_label: Label = $CanvasLayer/Label

func _ready() -> void:
	_set_active(dark_active)
	player.set_life_visual(lives)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("switch"):
		_swap()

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
	dark.enabled = dark_on
	light.enabled = not dark_on
	RenderingServer.set_default_clear_color(BG_DARK if dark_on else BG_LIGHT)
	if hint_label != null:
		hint_label.add_theme_color_override("font_color", BG_LIGHT if dark_on else BG_DARK)
