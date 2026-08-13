extends Control

var main_node
@onready var sound_slider = $HSlider


func set_slider() -> void:
	sound_slider.value = main_node.config.get_value("audio", "sound_volume", 1.0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ButtonClose.position.y += 100
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_h_slider_value_changed(value: float) -> void:
	print("Sound value changed")
	main_node.change_sound_settings(value)


func _on_button_close_pressed() -> void:
	queue_free()
