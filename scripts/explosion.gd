extends Area2D

func _ready() -> void:
	$ExplosionAfter.start()

func _on_body_entered(body: Node2D) -> void:
	body.health -= 50

func _on_explosion_after_timeout() -> void:
	queue_free()
