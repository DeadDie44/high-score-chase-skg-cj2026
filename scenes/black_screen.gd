extends ColorRect

var speed: float = 2.0

var timer: float = 0.0

func reset() -> void:
	color.a = 1.0
	show()
	timer = 0


func fade_in() -> void:
	speed *= -1
	show()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		if visible:
			timer += delta
			if timer >= 0.7:
				color.a -= delta * speed
				if color.a <= 0:
					hide()
				if color.a >= 1.0:
					speed *= -1
					timer = 0
