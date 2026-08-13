extends Node

enum Spawn
{
	SINGLE,
	FULL_LINE_SMALL,
	FULL_LINE,
	CASCADE_LEFT_SMALL,
	CASCADE_RIGHT_SMALL,
	CASCADE_LEFT, # Enemies spawn on the left part of the screen each going sligthly behind the previous, so that it would look like they move in cascade
	CASCADE_RIGHT,
}

const SPAWN_MAP: Dictionary = {
	2.0: Spawn.SINGLE,
	5.0: Spawn.SINGLE,
	6.0: Spawn.SINGLE,
	8.0: Spawn.SINGLE,
	11.0: Spawn.SINGLE,
	15.0: Spawn.SINGLE,
	18.0: Spawn.SINGLE,
	20.0: Spawn.SINGLE,
	21.0: Spawn.SINGLE,
	22.0: Spawn.SINGLE,
	23.0: Spawn.SINGLE,
	24.0: Spawn.CASCADE_LEFT_SMALL,
	26.0: Spawn.CASCADE_RIGHT_SMALL,
	29.0: Spawn.CASCADE_LEFT_SMALL,
	35.0: Spawn.CASCADE_RIGHT_SMALL,
	41.0: Spawn.CASCADE_LEFT_SMALL,
	47.0: Spawn.CASCADE_RIGHT_SMALL,
	55.0: Spawn.FULL_LINE_SMALL,
	60.0: Spawn.SINGLE,
	62.0: Spawn.SINGLE,
	64.0: Spawn.SINGLE,
	66.0: Spawn.CASCADE_LEFT_SMALL,
	68.0: Spawn.SINGLE,
	69.0: Spawn.SINGLE,
	70.0: Spawn.SINGLE,
	71.0: Spawn.SINGLE,
	72.0: Spawn.SINGLE,
	73.0: Spawn.CASCADE_RIGHT_SMALL,
	80.0: Spawn.CASCADE_LEFT,
	90.0: Spawn.FULL_LINE_SMALL,
	95.0: Spawn.CASCADE_RIGHT,
	100.0: Spawn.CASCADE_LEFT,
	105.0: Spawn.CASCADE_RIGHT,
	110.0: Spawn.CASCADE_LEFT,
	115.0: Spawn.CASCADE_RIGHT,
	120.0: Spawn.CASCADE_LEFT,
	130.0: Spawn.FULL_LINE,
	135.0: Spawn.FULL_LINE,
	136.0: Spawn.FULL_LINE,
	137.0: Spawn.FULL_LINE,
	138.0: Spawn.FULL_LINE,
}

const SPAWN_Y: float = -160

func has_index(i: int) -> bool:
	if  i < SPAWN_MAP.size():
		return true
	return false


func get_time(i: int) -> float:
	return SPAWN_MAP.keys()[i]


func get_pattern(i: int) -> Array:
	var a: Array[Vector2]
	
	var pattern = SPAWN_MAP.values()[i]
	match pattern:
		Spawn.SINGLE:
			var x = randf_range(-150, 150)
			a = [Vector2(x, SPAWN_Y)]
		
		Spawn.FULL_LINE_SMALL:
			for j in 6:
				a.append(Vector2(-150 + j * 50, SPAWN_Y))
		
		Spawn.FULL_LINE:
			for j in 12:
				a.append(Vector2(-165 + j * 25, SPAWN_Y))
		
		Spawn.CASCADE_LEFT_SMALL:
			for j in 3:
				a.append(Vector2(-165 + j * 50, SPAWN_Y - j * 15))
		
		Spawn.CASCADE_LEFT:
			for j in 6:
				a.append(Vector2(-165 + j * 25, SPAWN_Y - j * 10))
		
		Spawn.CASCADE_RIGHT_SMALL:
			for j in 3:
				a.append(Vector2(165 - j * 50, SPAWN_Y - j * 15))
		
		Spawn.CASCADE_RIGHT:
			for j in 6:
				a.append(Vector2(165 - j * 25, SPAWN_Y - j * 10))
				
		_:
			a = [Vector2(0, -SPAWN_Y)]
			print("No idea what to spawn")
	
	return a
