extends Area2D

@onready var node: Node = $"../.."

const MAX_LIVES: int = 4

func _on_body_entered(_body: Node2D) -> void:
	if node.lives >= MAX_LIVES:
		return
	node.lives += 1
	node.player.set_life_visual(node.lives)
	queue_free()
