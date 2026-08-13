extends Area2D

var collected: bool = false

const FRAME_TIME = 0.05
var timer: float = 0.0

var frame_step: int = 1

func _process(delta: float) -> void:
	timer += delta
	if timer >= FRAME_TIME:
		timer = 0.0
		$Sprite2D.frame_coords.x += frame_step
		if $Sprite2D.frame_coords.x >= 4 or $Sprite2D.frame_coords.x <= 0:
			frame_step *= -1


func _physics_process(delta: float) -> void:
	position.y += 110 * delta
	if position.y > 160:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if not collected:
		collected = true
		body.power_up()
		body.game_node.add_score(250)
		body.game_node.main_node.power_up_sound()
		print("Power up!")
	queue_free()
