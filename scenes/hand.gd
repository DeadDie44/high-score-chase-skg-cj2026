extends Sprite2D

var speed = 6

func _ready() -> void:
	position = Vector2(200, -200)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible:
		position.x -= delta * speed
		if position.x < 0:
			position.x = 0
			
		position.y += delta * speed
		if position.y > 0:
			position.y = 0
