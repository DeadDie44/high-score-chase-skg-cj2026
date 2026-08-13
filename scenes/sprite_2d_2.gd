extends Sprite2D

var range: Vector2 = Vector2(-100,100)

var time: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var x = randf_range(range.x, range.y)
	var y = randf_range(range.x, range.y)
	position = Vector2(x, y)
	
	time += delta
	if time >= 1.0:
		queue_free()
