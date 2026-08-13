extends Area2D

var main_node

var can_die: bool = false

func _physics_process(delta: float) -> void:
	position.y += 30 *  delta
	if position.y > -100:
		position.y = -100

func die() -> void:
	if can_die:
		print("You win")
		main_node.game_2d_node.add_score(main_node.game_2d_node.THE_HIGH_SCORE + 1)
		main_node.end_game()
		can_die = false
