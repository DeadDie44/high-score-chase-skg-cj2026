extends Camera3D

@onready var _interaction_raycast = $RayCast3D

var main_node

func _unhandled_input(event):
	if event.is_action_pressed("interact"):
		print("Interact?")
		check_interaction()


func check_interaction():
	if _interaction_raycast.is_colliding():
		print("Raycast hit!")
		main_node.start_game_2d()
		#var collider = interaction_raycast.get_collider()
		#if collider.has_method("interact"):
			#collider.interact()
