extends Node2D

@onready var _black_screen = $CanvasLayer/FadingBlackScreen
@onready var _camera = $Camera2D
@onready var _dialog = $CanvasLayer/DialogRect
@onready var _message = $CanvasLayer/Message

var main_node

var height = 270
var width = 360

var cutscene_timer: float = 0.0
var message_tick: float = 0.0

var start: bool = false
var end: bool = false

var can_go: bool = false
var excessive_flag: bool = false
var swap_day_night: bool = false
var swap_image: bool = false

func play_end() -> void:
	_black_screen.reset()
	can_go = false
	end = true
	$End/Background.show()
	$End/Hand.show()
	_message.show()
	_message.text = "In the quantum moment before the closure, Chase managed to get that high-score. Planet Earth, the humanity and, more importantly, all of the games had been destroyed. Thus, nobody will ever beat his record, making him, until the end of times, ''The High Score'' Chase."
	
	
func play_start() -> void:
	_black_screen.reset()
	var message = "Hi, my name is Chase. During the day I'm just a regular guy living a regular life. Going to a boring job. You know mundane stuff nothing special."
	_message.text = message
	_message.show()
	start = true
	can_go = false
	$Start/Background_day.show()
	$Start/Chase_Walking.show()


func stop() -> void:
	start = false
	end = false
	cutscene_timer = 0.0
	main_node.close_cutscene()


func zoomCamera() -> void:
	var window_size: Vector2i = get_viewport().get_visible_rect().size
	
	var width_ratio: float = float(window_size.x) / float(width)
	print("%d" % window_size.x + " / %d" % width + " = %f" % width_ratio)
	var height_ratio: float = float(window_size.y) / float(height)
	
	var zoom_ratio: float = min(width_ratio, height_ratio)
	
	_camera.zoom = Vector2 (zoom_ratio, zoom_ratio)


func resize(element: Control) -> void:
	element.anchor_left = 0.0
	element.anchor_right = 1.0
	
	element.anchor_top = 0.8
	element.anchor_bottom = 1.0

	element.offset_left = 0
	element.offset_right = 0
	element.offset_top = 0
	element.offset_bottom = 0

func _ready() -> void:
	zoomCamera()
	_message.hide()
	_message.visible_characters = 0
	resize(_message)
	resize(_dialog)

func _process(delta: float) -> void:
	if end or start:
		
		cutscene_timer += delta
		if not can_go and cutscene_timer > 1.0:
			can_go = true
			
		if can_go:
			if _message.visible_characters >= 300 or _message.visible_characters == -1:
				_message.visible_characters = -1
			else:
				message_tick += delta * 10
				_message.visible_characters = int(message_tick)
			if start:
				if not swap_image and cutscene_timer >= 10:
					swap_image = true
					$Start/Chase_Walking.hide()
					$Start/Chase_Working.show()
				
				if not excessive_flag and cutscene_timer >= 21:
					_black_screen.fade_in()
					excessive_flag = true
				
				if not swap_day_night and cutscene_timer >= 22:
					swap_day_night = true
					$Start/Background_day.hide()
					$Start/Chase_Walking.hide()
					$Start/Chase_Working.hide()
					$Start/Background_night.show()
					$Start/Chase_Gaming.show()
					message_tick = 0.0
					_message.visible_characters = 0
					_message.text = "But during the night I enter a different world with different rules. I have one goal, you see. I want to get the high-score in every arcade game. And that's why they call me... "
					
				if cutscene_timer >= 42.5:
					stop()
					
			elif end:
				if cutscene_timer >= 38:
					stop()
			
