extends CharacterBody2D

@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D
@onready var animation_player: AnimatedSprite2D = $"./AnimatedSprite2D"
@onready var player = get_node("../Player")

const explosionTscn = preload("res://scenes/particles/explosion.tscn")

var is_elite := false
var speed := 1.0
var health = 20

func _ready() -> void:
	if randf() < 0.05:
		speed = 2
		health = 50
		is_elite = true
		modulate = Color(1, 0.5, 0.5) 

func _physics_process(delta: float) -> void:
	var dir = to_local(nav_agent.get_next_path_position())
	move_and_slide()
	velocity = dir * speed
	
	if velocity != Vector2.ZERO:
		animation_player.play("running")
		animation_player.flip_h = dir.x < 0
		
	for i in range(get_slide_collision_count()):
		var col= get_slide_collision(i)
		if health <= 0:
			explode()
			break 
			
		if col and col.get_collider().is_in_group("player"):
			if is_elite: 
				player.take_damage(40)
				break
			else:
				player.take_damage(20)
				break
				

func explode():
	var explosion = explosionTscn.instantiate()
	explosion.global_position = global_position
	get_parent().add_child(explosion)
	queue_free()

func make_path() -> void:
	nav_agent.target_position = player.global_position

func _on_nav_timer_timeout() -> void:
	make_path()
