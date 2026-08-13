extends CharacterBody2D

var player_projectile_scene = preload("res://scenes/2d/player_projectile.tscn")

var game_node

const SPEED: float = 2.0
const ATTACK_TIME: float = 0.5

var can_shoot: bool = true

var power_level: int = 1

var attack_timer: float = 0.0

func spawn_pojectile(p: Vector2) -> void:
	var projectile = player_projectile_scene.instantiate()
	game_node.add_child(projectile)
	game_node.projectile_container.append(projectile)
	projectile.position =  p
	attack_timer = 0

func power_up() -> void:
	power_level += 1
	if power_level > 6:
		power_level = 6

func _process(delta: float) -> void:
	attack_timer += delta
	if Input.is_action_just_pressed("attack") and can_shoot:
		if attack_timer >= ATTACK_TIME - (power_level / 10):
			game_node.main_node.player_pew()
			match power_level:
				2: 
					spawn_pojectile(position + Vector2(-4, -10))
					spawn_pojectile(position + Vector2(4, -10))
				
				3:  
					spawn_pojectile(position + Vector2(-6, -10))
					spawn_pojectile(position + Vector2(0, -12))
					spawn_pojectile(position + Vector2(6, -10))
				
				4: 
					spawn_pojectile(position + Vector2(-8, -10))
					spawn_pojectile(position + Vector2(-3, -12))
					spawn_pojectile(position + Vector2(3, -12))
					spawn_pojectile(position + Vector2(8, -10))
				
				5: 
					spawn_pojectile(position + Vector2(-10, -9))
					spawn_pojectile(position + Vector2(-5, -10))
					spawn_pojectile(position + Vector2(0, -12))
					spawn_pojectile(position + Vector2(5, -10))
					spawn_pojectile(position + Vector2(10, -9))
				
				6:
					spawn_pojectile(position + Vector2(-13, -9))
					spawn_pojectile(position + Vector2(-8, -10))
					spawn_pojectile(position + Vector2(-3, -12))
					spawn_pojectile(position + Vector2(3, -12))
					spawn_pojectile(position + Vector2(8, -10))
					spawn_pojectile(position + Vector2(13, -9))
					
				_:
					spawn_pojectile(position + Vector2(0, -10))


func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		position.x += direction * SPEED
	
	if position.x > 165:
		position.x = 165
	if position.x < -165:
		position.x = -165
