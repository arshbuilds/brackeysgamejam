extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print("bullet hit")
	body.queue_free()
