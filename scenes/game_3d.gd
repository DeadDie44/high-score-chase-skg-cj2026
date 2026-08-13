extends Node3D

#var game_menu_scene = preload("res://scenes/game_menu.tscn")
var player_scene = preload("res://scenes/3d/player_3d.tscn")

#var game_menu
var main_node
var player_node

var timer: float = 0.0

func init() -> void:
	player_node = player_scene.instantiate()
	add_child(player_node)
	player_node.position.y += 1
	player_node.main_node = main_node
	player_node.init()
	
	resize($CanvasLayer/ColorRect)
	resize($CanvasLayer/Message)

func resize(element: Control) -> void:
	element.anchor_left = 0.0
	element.anchor_right = 1.0
	
	element.anchor_top = 0.8
	element.anchor_bottom = 1.0

	element.offset_left = 0
	element.offset_right = 0
	element.offset_top = 0
	element.offset_bottom = 0


func _process(delta: float) -> void:
	if timer >= 15.0:
		$CanvasLayer/Message.hide()
		$CanvasLayer/ColorRect.hide()
	else:
		timer += delta
