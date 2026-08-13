extends Area2D

@export var speed: float
@export var despawn_limit: float

@onready var _sprite = $Sprite2D

const FLIP_TIME: float = 0.1

var flip_timer: float = 0.0

func _physics_process(delta: float) -> void:
	flip_timer += delta
	
	if flip_timer >= FLIP_TIME:
		flip_sprite()
		flip_timer = 0.0
	
	position.y += speed * delta
	
	if despawn_limit < 0:
		if position.y <= despawn_limit:
			queue_free()
	else:
		if position.y >= despawn_limit:
			queue_free()	
	#if abs(position.y) >= abs(despawn_limit):
		#queue_free()

func flip_sprite() -> void:
	if not _sprite.flip_h:
		_sprite.flip_h = true
	else:
		_sprite.flip_h = false


func _on_area_entered(area: Area2D) -> void:
	area.die()
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	body.game_node.main_node.player_boom()
	body.game_node.game_over()
	body.queue_free()
	queue_free()
