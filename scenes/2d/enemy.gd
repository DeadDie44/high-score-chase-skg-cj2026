extends Area2D

var projectile_scene = preload("res://scenes/2d/enemy_pojectile.tscn")
var power_up_scene = preload("res://scenes/2d/power_up.tscn")
var explosion_scene = preload("res://scenes/2d/explsion.tscn")

var game_node

var state

var spawn_power_up: bool = false

var score: int = 100

const ATTACK_TIME: float = 1.9
var attack_timer: float  = 0.0

const WIGGLE_TIME: float = 2.0
var wiggle_timer: float = 0.0

const STAY_TIME: float = 15.0
var stay_timer: float = 0.0

var speed: float = 20
var wiggle_speed: float  = 30

enum Behaviour {
	IDLE,
	FORWARD,
	WIGGLE,
	ZIGZAG
}

func _ready() -> void:
	state = Behaviour.FORWARD

func _physics_process(delta: float) -> void:
	act(delta)
	if position.y > 160:
		queue_free()

func act(delta: float) -> void:
	attack_timer += delta
	if attack_timer >= ATTACK_TIME:
		game_node.main_node.enemy_pew()
		
		var projectile = projectile_scene.instantiate()
		game_node.add_child(projectile)
		game_node.projectile_container.append(projectile)
		projectile.position = position + Vector2(0, 10)
		attack_timer = 0.0
		
	match state:
		Behaviour.FORWARD:
			position.y += speed * delta
		
		Behaviour.WIGGLE:
			stay_at_top(delta)
			wiggle(delta)
			
		Behaviour.ZIGZAG:
			position.y += speed * delta
			wiggle(delta)
		
		_:
			stay_at_top(delta)

func stay_at_top(delta: float) -> void:
	stay_timer += delta
	if position.y < -100 or stay_timer >= STAY_TIME:
		position.y += speed * delta

func wiggle(delta: float) -> void:
	wiggle_timer += delta
	if wiggle_timer >= WIGGLE_TIME:
		wiggle_timer = 0.0
		wiggle_speed *= -1
		
	position.x += wiggle_speed * delta
	
	if position.x > 165:
		position.x = 165
	if position.x < -165:
		position.x = -165


func _on_body_entered(body: Node2D) -> void:
	game_node.main_node.enemy_boom()
	body.game_node.game_over()
	body.queue_free()
	queue_free()


func die() -> void:
	var explosion = explosion_scene.instantiate()
	game_node.add_child(explosion)
	explosion.position = position
	game_node.projectile_container.append(explosion)
	
	game_node.main_node.enemy_boom()
	game_node.add_score(score)
	
	if spawn_power_up:
		spawn_power_up = false
		var power_up = power_up_scene.instantiate()
		game_node.add_child(power_up)
		power_up.position = position
		game_node.projectile_container.append(power_up)
	queue_free()
