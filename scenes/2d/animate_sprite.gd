extends Sprite2D

const FRAME_TIME = 0.2
var timer: float = 0.0
var my_frame: int = 0

@export var final_frame: int = 0
@export var frame_y: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frame_coords.y = frame_y
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer >= FRAME_TIME:
		frame_coords.x = my_frame
		timer = 0.0
		my_frame += 1
		if my_frame > final_frame:
			my_frame = 0
