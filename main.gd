extends Node

@onready var _black_screen = $BlackScreen
@onready var _fading_black_screen = $FadingBlackScreen
@onready var _player_pew = $SoundManager/PlayerPew

var cutscene_scene = preload("res://scenes/cut_scene.tscn")
var game_3d_scene = preload("res://scenes/game_3d.tscn")
var game_2d_scene = preload("res://scenes/game_2d.tscn")
var game_menu_scene = preload("res://scenes/game_menu.tscn")
var settings_scene = preload("res://scenes/settings.tscn")

var cutscene_node
var game_3d_node
var game_2d_node
var game_menu
var title_menu

var enemy_sounds: Array
var all_sounds: Array

const END_GAME_TIME: float = 1.0

var step1: bool = false
var step2: bool = false
var step3: bool = false

var cutscene_playing: bool = false
var is_end: bool = false
var cutscene_was_played: bool = false

var current_enemy_sound: int = 0

var cutscene_skip: float = 0.0
var end_game_timer: float = 0.0
var exccesive_timer_for_splash_screen = 0.0

var web_resolution: Vector2i = Vector2i(960, 540)

var config = ConfigFile.new()
const SETTINGS_FILE_PATH: String = "user://settings.ini" 

func set_screen_size() -> void:
	if OS.has_feature("web"):
		DisplayServer.window_set_size(web_resolution)
	else:
		var resolution = DisplayServer.screen_get_size()
		DisplayServer.window_set_size(resolution)


func start_game_3d() -> void:
	title_menu.hide()
	game_3d_node = game_3d_scene.instantiate()
	add_child(game_3d_node)
	game_3d_node.main_node = self
	game_3d_node.init()
	
	
func start_game_2d() -> void:
	game_3d_node.queue_free()
	game_2d_node = game_2d_scene.instantiate()
	add_child(game_2d_node)
	game_2d_node.main_node = self


func restart_game_2d() -> void:
	game_2d_node.queue_free()
	start_game_2d()


func end_game() -> void:
	is_end = true
	if game_2d_node:
		game_2d_node.queue_free()
	if game_3d_node:
		game_3d_node.queue_free()
	_black_screen.show()
	

func back_to_title() -> void:
	if game_2d_node:
		game_2d_node.queue_free()
	if game_3d_node:
		game_3d_node.queue_free()
		
	_black_screen.hide()
	title_menu.show()
	game_menu.queue_free()
	
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	

func load_end_game() -> void:
	cutscene_node = cutscene_scene.instantiate()
	add_child(cutscene_node)
	cutscene_node.play_end()
	cutscene_playing = true
	cutscene_node.main_node = self
	#$SoundManager/End.play()


func close_cutscene() -> void:
	cutscene_node.queue_free()
	cutscene_playing = false
	title_menu.show()
	is_end = false
	_black_screen.hide()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func player_pew() -> void:
	_player_pew.play()

func enemy_pew() -> void:
	enemy_sounds[current_enemy_sound].play()
	current_enemy_sound += 1
	if current_enemy_sound == enemy_sounds.size():
		current_enemy_sound = 0


func player_boom() -> void:
	$SoundManager/PlayerBoom.play()
	
	
func enemy_boom() -> void:
	$SoundManager/EnemyBoom.play()
	

func power_up_sound() -> void:
	$SoundManager/PowerUp.play()


func put_sounds_in() -> void:
	enemy_sounds.append($SoundManager/EnemyPew)
	enemy_sounds.append($SoundManager/EnemyPew2)
	enemy_sounds.append($SoundManager/EnemyPew3)

	all_sounds.append($SoundManager/PlayerPew)
	all_sounds.append($SoundManager/EnemyPew)
	all_sounds.append($SoundManager/EnemyPew2)
	all_sounds.append($SoundManager/EnemyPew3)
	all_sounds.append($SoundManager/PlayerBoom)
	all_sounds.append($SoundManager/EnemyBoom)
	all_sounds.append($SoundManager/PowerUp)
	all_sounds.append($SoundManager/End)
	

func settings_init() -> void:
	if not FileAccess.file_exists(SETTINGS_FILE_PATH):
		print("No settings file found, creating one.")
		config.set_value("audio", "sound_volume", 0.5)
		
		config.save(SETTINGS_FILE_PATH)
	else:
		print("Found settings file, loading in.") 
		config.load(SETTINGS_FILE_PATH)
		load_sound_settings()


func change_sound_settings(value: float) -> void:
	config.set_value("audio", "sound_volume", value)
	config.save(SETTINGS_FILE_PATH)
	for sound in all_sounds:
		sound.volume_db = linear_to_db(value)


func load_sound_settings() -> void:
	for sound in all_sounds:
		sound.volume_db = linear_to_db(config.get_value("audio", "sound_volume", 0.5))


func load_settings_menu() -> void:
	var settings_node = settings_scene.instantiate()
	settings_node.main_node = self
		
	if not game_2d_node:
		add_child(settings_node)
	else:
		game_2d_node._canvas_layer.add_child(settings_node)
	
	settings_node.set_slider()



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	title_menu = $"Title Menu"
	title_menu.main_node = self
	
	settings_init()
	
	set_screen_size()
	put_sounds_in()
	
	var window_size = DisplayServer.window_get_size()
	
	$SplashScreen.position = Vector2(window_size.x/2,window_size.y/2)
	#if not cutscene_was_played:
		#title_menu.hide()
	#
		#cutscene_node = cutscene_scene.instantiate()
		#add_child(cutscene_node)
		#cutscene_node.play_start()
		#cutscene_playing = true
		#cutscene_node.main_node = self
		#cutscene_was_played = true
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	exccesive_timer_for_splash_screen += delta
	
	if not step1:
		if exccesive_timer_for_splash_screen <= 2.0:
			return
		else:
			step1 = true
			_fading_black_screen.fade_in()
	elif not step2:
		if exccesive_timer_for_splash_screen >= 3.0:
			_black_screen.hide()
			step2 = true
			$SplashScreen.hide()
		return
	elif not step3:
		title_menu.hide()
	
		cutscene_node = cutscene_scene.instantiate()
		add_child(cutscene_node)
		cutscene_node.play_start()
		cutscene_playing = true
		cutscene_node.main_node = self
		cutscene_was_played = true
		step3 = true

	if cutscene_playing:
		if Input.is_action_pressed("interact"):
			cutscene_skip += delta
			if cutscene_skip >= 1.2:
				close_cutscene()
				cutscene_skip = 0
		else:
			cutscene_skip = 0
		return
		
	if is_end:
		end_game_timer += delta
		if end_game_timer >= END_GAME_TIME:
			load_end_game()
			
	elif Input.is_action_just_pressed("escape"):
		if game_menu:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			game_menu.queue_free()
			
		elif game_3d_node:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			game_menu = game_menu_scene.instantiate()
			add_child(game_menu)
			game_menu.set_hint_text("Hint: Press 'E' to interact. 'WASD' to move.")
			game_menu.main_node = self
			
		elif game_2d_node:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			game_menu = game_menu_scene.instantiate()
			game_2d_node._canvas_layer.add_child(game_menu)
			game_menu.set_hint_text("Hint: Press 'A' to move left. 'D' to move right. 'Space' to attack.")
			game_menu.main_node = self
			
		#if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		#else:
			#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
