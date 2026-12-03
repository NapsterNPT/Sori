extends Area2D

var reached: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if reached or not body.is_in_group("player"):
		return
	reached = true
	GameState.complete_level(GameState.current_level_index)
