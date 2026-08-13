extends Node2D

const THE_HIGH_SCORE: int = 100000

const GAME_OVER_TIME: float = 1.0
const SPAWN_TIME: float = 0.5

@onready var _camera = $Camera2D
@onready var _canvas_layer = $CanvasLayer
@onready var _label_end = $CanvasLayer/LabelEnd
@onready var _label_score = $CanvasLayer/LabelScore
@onready var _label_start = $CanvasLayer/LabelStart
@onready var _label_game_over = $CanvasLayer/LabelGameOver
@onready var _spawn_manager = $SpawnManager

var boss_scene = preload("res://scenes/2d/boss.tscn")
var enemy_scene = preload("res://scenes/2d/enemy.tscn")
var player_scene = preload("res://scenes/2d/player_2d.tscn")

var boss_node
var main_node
var player_node

var enemy_container: Array
var projectile_container: Array
var power_up_container: Array

var game_on: bool = false
var boss_here: bool = false

var high_score: int = 0
var score: int = 0
var spawn_count: int = 0
var map_index: int = 0

var game_over_timer: float = 0.0
var height: float = 270.0
var spawn_timer: float = 0.0
var spawn_y: float = -160
var width: float = 360.0

var spawn_range: Vector2 = Vector2(-165, 165)

var spawn_power_up: Array[int] = [10, 20, 30, 50, 70, 100]

func zoomCamera() -> void:
	var window_size: Vector2i = get_viewport().get_visible_rect().size
	
	var width_ratio: float = float(window_size.x) / float(width)
	print("%d" % window_size.x + " / %d" % width + " = %f" % width_ratio)
	var height_ratio: float = float(window_size.y) / float(height)
	
	var zoom_ratio: float = min(width_ratio, height_ratio)
	
	_camera.zoom = Vector2 (zoom_ratio, zoom_ratio)


func game_start() -> void:
	clear_game_field()
	
	_label_end.hide()
	_label_score.show()
	_label_start.hide()
	_label_game_over.hide()
	
	player_node = player_scene.instantiate()
	add_child(player_node)
	player_node.position = Vector2(0, 119)
	player_node.game_node = self
	
	boss_here = false
	game_on = true
	
	map_index = 0
	score = 0
	spawn_count = 0

	spawn_timer = 0.0
	
	_label_score.text = "Score: %d" % score

func game_over() -> void:
	clear_game_field()
	game_on = false
	game_over_timer = 0.0
	
	if high_score < score:
		high_score = score
		
	player_node.queue_free()
	_label_game_over.show()
	_label_game_over.text = "Your Score: %d" % score + "\nYour High-Score: %d" % high_score + "\nTHE HIGH-SCORE: %d" % THE_HIGH_SCORE


func clear_game_field() -> void:
	if enemy_container:
		for enemy in enemy_container:
			if enemy:
				enemy.queue_free()
				
	if projectile_container:
		for projectile in projectile_container:
			if projectile:
				projectile.queue_free()
	
	if power_up_container:
		for power_up in power_up_container:
			if power_up:
				power_up.queue_free()


func spawn_enemy(pos: Vector2) -> void:
	var enemy = enemy_scene.instantiate()
	add_child(enemy)
	enemy.position = pos
	enemy.game_node = self
	enemy_container.append(enemy)
	
	spawn_count += 1
	print(spawn_count)
	if spawn_power_up.has(spawn_count):
		enemy.spawn_power_up = true
		
		if randi_range(0, 100) - spawn_count > 50:
			enemy.state = enemy.Behaviour.WIGGLE
		else:
			enemy.state = enemy.Behaviour.IDLE
	else:
		if spawn_count > 80:
			enemy.state = enemy.Behaviour.ZIGZAG


func add_score(value: int) -> void:
	score += value
	_label_score.text = "Score: %d" % score


func spawn_boss() -> void:
	boss_node = boss_scene.instantiate()
	add_child(boss_node)
	boss_node.position = Vector2(0, -225)
	boss_node.main_node = main_node
	boss_here = true


func anchor(element: Control) -> void:
	element.anchor_left = 0.17
	element.anchor_right = 0.7
	
	element.anchor_top = 0.05
	element.anchor_bottom = 1.0


func _ready() -> void:
	zoomCamera()
	anchor(_label_score)
	#_label_score.position.x += 150
	_label_score.text = "Score: %d" % score
	_label_score.hide()
	_label_game_over.hide()
	_label_start.hide()
	_label_end.hide()


func _physics_process(delta: float) -> void:
	game_over_timer += delta
	if game_on:
		spawn_timer += delta
		if _spawn_manager.has_index(map_index) and spawn_timer >= _spawn_manager.get_time(map_index):
			var spawn_array: Array[Vector2] = _spawn_manager.get_pattern(map_index)
			map_index += 1
			for pos in spawn_array:
				spawn_enemy(pos)
		if spawn_timer >= 153.0 and not boss_here:
			spawn_boss()
			player_node.can_shoot = false
		if spawn_timer >= 158.0:
			_label_end.show()
			boss_node.can_die = true
			player_node.can_shoot = true
		#if spawn_timer >= SPAWN_TIME:
			#spawn_timer = 0.0
			#spawn_enemy(100, -160)
	else:
		if game_over_timer >= GAME_OVER_TIME:
			_label_start.show()
			if Input.is_action_just_pressed("attack"):
				game_start()
				
	if game_over_timer > GAME_OVER_TIME:
		game_over_timer = GAME_OVER_TIME
