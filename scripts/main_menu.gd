extends Node

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		$PlayAnimation.speed_scale = 1.0
		$PlayAnimation.play("PlayAnimation", -1, -1.0, true)
	

func _on_play_pressed() -> void:
	$PlayAnimation.speed_scale = 1.0
	$PlayAnimation.play("PlayAnimation")
	#get_tree().change_scene_to_file("res://scenes/levelSelector.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
