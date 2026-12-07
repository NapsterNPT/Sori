extends Node

const SETTINGS_PATH := "user://settings.cfg"
const AUDIO_BUSES: Array[String] = ["Music", "SFX"]

var fullscreen: bool = false
var volumes: Dictionary = {
	"Master": 1.0,
	"Music": 1.0,
	"SFX": 1.0,
}


func _ready() -> void:
	_ensure_audio_buses()
	load_settings()


func _ensure_audio_buses() -> void:
	for bus_name: String in AUDIO_BUSES:
		if AudioServer.get_bus_index(bus_name) != -1:
			continue
		var idx := AudioServer.bus_count
		AudioServer.add_bus(idx)
		AudioServer.set_bus_name(idx, bus_name)
		AudioServer.set_bus_send(idx, "Master")


func load_settings() -> void:
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) == OK:
		fullscreen = bool(config.get_value("display", "fullscreen", fullscreen))
		for bus_name: String in volumes.keys():
			volumes[bus_name] = clampf(float(config.get_value("audio", bus_name, volumes[bus_name])), 0.0, 1.0)
	apply_all()


func save() -> void:
	var config := ConfigFile.new()
	config.set_value("display", "fullscreen", fullscreen)
	for bus_name: String in volumes.keys():
		config.set_value("audio", bus_name, volumes[bus_name])
	config.save(SETTINGS_PATH)


func apply_all() -> void:
	apply_fullscreen()
	for bus_name: String in volumes.keys():
		apply_volume(bus_name)


func apply_fullscreen() -> void:
	if DisplayServer.get_name() == "headless":
		return
	var mode := DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED
	DisplayServer.window_set_mode(mode)


func set_fullscreen(value: bool) -> void:
	fullscreen = value
	apply_fullscreen()
	save()


func get_volume(bus_name: String) -> float:
	return clampf(float(volumes.get(bus_name, 1.0)), 0.0, 1.0)


func set_volume(bus_name: String, value: float) -> void:
	volumes[bus_name] = clampf(value, 0.0, 1.0)
	apply_volume(bus_name)


func apply_volume(bus_name: String) -> void:
	var idx := AudioServer.get_bus_index(bus_name)
	if idx == -1:
		return
	var value := get_volume(bus_name)
	AudioServer.set_bus_mute(idx, value <= 0.0)
	AudioServer.set_bus_volume_db(idx, linear_to_db(maxf(value, 0.0001)))


func reset_progress() -> void:
	GameState.reset_progress()
