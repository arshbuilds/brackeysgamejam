extends Area2D

@onready var player = get_node("../Player")
@export var float_speed := 2.0
@export var float_amplitude := 4.0
var drop_chance := 0.2
var float_timer := 0.0
var powers = ["HEALTH", "SPEED", "FIRERATE"]


func _physics_process(delta: float) -> void:
	float_timer += delta * float_speed
	position.y += sin(float_timer) * float_amplitude * delta
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.apply_powerup(powers.pick_random(), 10)
		queue_free()


		
		
		
		
		
		
		
		
