extends Control

@onready var fullscreen: CheckButton = $Panel/MarginContainer/VBox/Fullscreen

@onready var masterSlider: HSlider = $Panel/MarginContainer/VBox/MasterRow/Slider
@onready var masterValue: Label = $Panel/MarginContainer/VBox/MasterRow/Value

@onready var musicSlider: HSlider = $Panel/MarginContainer/VBox/MusicRow/Slider
@onready var musicValue: Label = $Panel/MarginContainer/VBox/MusicRow/Value

@onready var sfxSlider: HSlider = $Panel/MarginContainer/VBox/SfxRow/Slider
@onready var sfxValue: Label = $Panel/MarginContainer/VBox/SfxRow/Value

@onready var resetOverlay: Panel = $Control

func _ready() -> void:
	resetOverlay.hide()
	fullscreen.set_pressed_no_signal(Settings.fullscreen)
	
	_init_slider(masterSlider, masterValue, Settings.get_volume("Master"))
	_init_slider(musicSlider, musicValue, Settings.get_volume("Music"))
	_init_slider(sfxSlider, sfxValue, Settings.get_volume("SFX"))

func _init_slider(slider: HSlider, value_label: Label, volume: float) -> void:
	slider.set_value_no_signal(volume * 100.0)
	value_label.text = str(roundi(volume * 100.0)) + " %"

func _on_fullscreen_toggled(pressed: bool) -> void:
	Settings.set_fullscreen(pressed)

func _on_master_changed(value: float) -> void:
	Settings.set_volume("Master", value / 100.0)
	masterValue.text = str(int(value)) + " %"

func _on_music_changed(value: float) -> void:
	Settings.set_volume("Music", value / 100.0)
	musicValue.text = str(int(value)) + " %"

func _on_sfx_changed(value: float) -> void:
	Settings.set_volume("SFX", value / 100.0)
	sfxValue.text = str(int(value)) + " %"

func _on_slider_released(_value_changed: bool) -> void:
	Settings.save()

func _on_reset_pressed() -> void:
	resetOverlay.show()

func _on_confirm_pressed() -> void:
	Settings.reset_progress()
	resetOverlay.hide()

func _on_cancel_pressed() -> void:
	resetOverlay.hide()

func _on_dim_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		resetOverlay.hide()

func _unhandled_input(event: InputEvent) -> void:
	if resetOverlay.visible and event.is_action_pressed("ui_cancel"):
		resetOverlay.hide()
		get_viewport().set_input_as_handled()

func _on_back_pressed() -> void:
	Settings.save()
	get_tree().change_scene_to_file("res://scenes/menu/mainMenu.tscn")
