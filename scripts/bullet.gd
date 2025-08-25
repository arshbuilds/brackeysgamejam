extends Area2D

var direction: Vector2
@export var speed = 120
const power_up_scene= preload("res://scenes/game_elements/powerUp.tscn")
const power_spawn_chance := 0.2

func _physics_process(delta: float) -> void:
	rotation = direction.angle()
	global_position += direction * speed * delta

func _on_body_entered(body: Node2D) -> void:
	spawn_impact_particles(body.position)
	if body.health <= 0:
		body.queue_free()
		queue_free()
		spawn_powerUp(body.position)
	else:
		body.health -= 20
		queue_free()

func spawn_powerUp(pos):
	if randf() < power_spawn_chance:
		var power = power_up_scene.instantiate()
		power.global_position = pos
		get_parent().add_child(power)
		

func spawn_impact_particles(pos):
	var particles = preload("res://scenes/particles/bloodScatter.tscn").instantiate()
	particles.global_position = pos
	get_tree().current_scene.add_child(particles)
	#get_tree().current_scene.add_child(particles)
