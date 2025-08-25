extends CharacterBody2D

@onready var animatePlayer: AnimatedSprite2D = $AnimatedSprite2D
@onready var gun: Node2D = $Gun
@export var gunDist: float = 12
@export var speed := 200.0
@export var dash_speed = 2


const BULLET = preload("res://scenes/game_elements/bullet.tscn")
var last_direction := "down"  # Default facing
var health = 100

#Flags
var canShoot:= true
var canTakeDamage := true
var canDash := true

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	var gunDir = (get_global_mouse_position() - global_position).normalized()
	
	#Gun rotation
	gun.position = gunDir * gunDist
	gun.look_at(get_global_mouse_position())
	
	#Movement
	playAnimations(direction)
	move_and_slide()
	velocity = direction * speed
	 
	#shooting
	if Input.is_action_just_pressed("shoot") && canShoot:
		shoot(gunDir)
	
	#Dashing
	if Input.is_action_just_pressed("dash") && canDash:
		dash(direction)

func apply_powerup(type, duration):
	print(type)
	match type:
		"SPEED":
			speed *= 2
			await get_tree().create_timer(duration).timeout
			speed /= 2
		"FIRERATE":
			$Timer.wait_time /= 2
			await get_tree().create_timer(duration).timeout
			$Timer.wait_time *= 2
		"HEALTH":
			health=100

func dash(dir):
	canDash= false
	speed *= dash_speed
	$CollisionShape2D.disabled = true
	$DashTimer.start()

func take_damage(damage):
	if canTakeDamage:
		canTakeDamage = false
		health -= damage
		print(health)
		if health <= 0:
			get_tree().reload_current_scene()
		$DamageTimer.start()

func shoot(direction):
	canShoot = false
	var bullet = BULLET.instantiate()
	bullet.global_position = $Gun/shootyPart.global_position
	bullet.direction = direction
	$Gun/AnimatedSprite2D.play("shoot")
	$/root/Game.add_child(bullet)
	$Timer.start()

func playAnimations(direction):
	if direction != Vector2.ZERO:
		# Set animation according to input
		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				animatePlayer.play("right")
				last_direction = "right"
			else:
				animatePlayer.play("left")
				last_direction = "left"
		else:
			if direction.y > 0:
				animatePlayer.play("down")
				last_direction = "down"
			else:
				animatePlayer.play("up")
				last_direction = "up"
	else:
		animatePlayer.play("idle_" + last_direction)
	

func _on_timer_timeout() -> void:
	canShoot = true

func _on_damage_timer_timeout() -> void:
	canTakeDamage = true

func _on_dash_timer_timeout() -> void:
	print("timeout")
	canDash = true
	speed /= dash_speed
	$CollisionShape2D.disabled = false
