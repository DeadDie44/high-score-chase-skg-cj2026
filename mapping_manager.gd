extends Node


func _ready() -> void:
	create_basic_control_scheme()


func create_basic_control_scheme() -> void:
	var controls = {
		"move_up": KEY_W,
		"move_down": KEY_S,
		"move_left": KEY_A,
		"move_right": KEY_D,
		"interact": KEY_E,
		"attack": KEY_SPACE,
		"escape": KEY_ESCAPE,
	}
	
	var alternate_controls = {
		"move_up": KEY_UP,
		"move_down": KEY_DOWN,
		"move_left": KEY_LEFT,
		"move_right": KEY_RIGHT,
		"escape": KEY_O,
	}
	
	for action_name in controls:
		var key_code = controls[action_name]
		
		if not InputMap.has_action(action_name):
			InputMap.add_action(action_name)
		else:
			InputMap.action_erase_events(action_name)
			
		var key_event = InputEventKey.new()
		key_event.physical_keycode = key_code
		
		InputMap.action_add_event(action_name, key_event)
		
	for action_name in alternate_controls:
		var key_code = alternate_controls[action_name]
					
		var key_event = InputEventKey.new()
		key_event.physical_keycode = key_code
		
		InputMap.action_add_event(action_name, key_event)
		
	var mouse_event = InputEventMouseButton.new()
	mouse_event.button_index = MOUSE_BUTTON_LEFT
	InputMap.action_add_event("interact", mouse_event)
