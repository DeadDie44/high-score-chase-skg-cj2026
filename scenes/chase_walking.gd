extends Sprite2D

var vertical_speed = 10

func _ready() -> void:
	position = Vector2(-150, 60)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible:
		position.x += delta * 30
		position.y += delta * vertical_speed
		if position.y > 60: 
			vertical_speed = -10
		if position.y < 55: 
			vertical_speed = 10
	pass
