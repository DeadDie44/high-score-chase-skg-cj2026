extends Control

var settings_scene = preload("res://scenes/settings.tscn")

@onready var _button_close = $ButtonClose
@onready var _button_settings = $ButtonSettings
@onready var _button_quit = $ButtonQuit
@onready var _hint = $Hint

var main_node
var settings_node


func _ready() -> void:
	align_buttons()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func set_hint_text(t: String) -> void:
	_hint.text = t

func align_buttons() -> void:
	var buttons: Array = [_button_close, _button_settings, _button_quit]
	var margin: int = 0
	for button in buttons:
		button.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE)
		button.position.y +=margin
		margin += 50


func _on_button_close_pressed() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	queue_free()


func _on_button_settings_pressed() -> void:
	main_node.load_settings_menu()


func _on_button_quit_pressed() -> void:
	main_node.back_to_title()
