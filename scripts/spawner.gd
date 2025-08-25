extends Node2D

@export var spawnPositions: Array[Vector2]
@export var enemies: Array[PackedScene]
@export var enemiesPerWave := 5 
@export var delay := 3.0


var crnt_wave := 1

func _process(delta: float) -> void:
	if get_tree().get_nodes_in_group("enemy").is_empty():
		start_wave()
	

func start_wave():
	crnt_wave+= 1;
	spawn_enemies(enemiesPerWave + crnt_wave+2)
	
func spawn_enemies(count) -> void: 
	for i in range(count):
		var enemy = enemies.pick_random().instantiate()
		get_parent().add_child(enemy)
		enemy.global_position = spawnPositions.pick_random()
		
func _ready() -> void:
	await get_tree().create_timer(delay).timeout
	start_wave()
