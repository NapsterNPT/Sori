extends Control

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().paused = true
		%pausePanel.show()

func _on_resume_pressed() -> void:
	get_tree().paused = false
	%pausePanel.hide()

func _on_quit_pressed() -> void:
	get_tree().paused = false
	GameState.go_to_main_menu()
