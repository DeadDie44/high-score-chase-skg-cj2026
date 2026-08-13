extends Sprite2D

var timer: float = 0

func _ready() -> void:
	$Label.position.y += 100

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer == 1.5:
		queue_free()
