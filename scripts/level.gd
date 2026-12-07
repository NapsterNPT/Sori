extends Node

const BG_DARK := Color("1e1e1e")
const BG_LIGHT := Color("f3f3f3")

var lives: int = 4
var darkActive: bool = true

@onready var dark: TileMapLayer = $Dark
@onready var light: TileMapLayer = $Light
@onready var player = $CharacterBody2D
@onready var hintLabel: Label = $CanvasLayer/Label

func _ready() -> void:
	_set_active(lives)
	player.set_life_visual(lives)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("switch"):
		_swap()

func _swap() -> void:
	if lives <= 0:
		return
	lives -= 1
	darkActive = not darkActive
	_set_active(darkActive)
	player.set_life_visual(lives)
	if lives <= 0:
		player.play_death()
		await get_tree().create_timer(1.0).timeout
		get_tree().reload_current_scene()
		return
	player.request_eject()

func _set_active(darkOn: bool) -> void:
	dark.enabled = darkOn
	light.enabled = not darkOn
	RenderingServer.set_default_clear_color(BG_DARK if darkOn else BG_LIGHT)
	if hintLabel != null:
		hintLabel.add_theme_color_override("font_color", BG_LIGHT if darkOn else BG_DARK)
