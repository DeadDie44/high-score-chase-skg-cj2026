extends Control

@onready var _button_start = $ButtonStart
@onready var _button_settings = $ButtonSettings
@onready var _button_quit = $ButtonQuit

var main_node

func _ready() -> void:
	align_buttons()
	if OS.has_feature("web"):
		_button_quit.hide()


func align_buttons() -> void:
	var buttons: Array = [_button_start, _button_settings, _button_quit]
	var margin: int = 0
	for button in buttons:
		button.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE)
		button.position.y +=margin
		margin += 50


func _on_button_start_pressed() -> void:
	main_node.start_game_3d()


func _on_button_settings_pressed() -> void:
	main_node.load_settings_menu()


func _on_button_quit_pressed() -> void:
	get_tree().quit()
