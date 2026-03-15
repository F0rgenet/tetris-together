extends Node
class_name BagManager

var current_bag = []

var tetrominoes_bag = [
	[Shapes.O, Vector2(0, 0), MinoTiles.YELLOW],
	[Shapes.I, Vector2(0, 0), MinoTiles.LIGHT_BLUE],
	[Shapes.T, Vector2(0, 0), MinoTiles.MAGENTA],
	[Shapes.L, Vector2(0, 0), MinoTiles.ORANGE],
	[Shapes.J, Vector2(0, 0), MinoTiles.DARK_BLUE],
	[Shapes.S, Vector2(0, 0), MinoTiles.GREEN],
	[Shapes.Z, Vector2(0, 0), MinoTiles.RED],
]

func get_next_tetromino():
	randomize()
	if current_bag.size() == 0:
		current_bag = tetrominoes_bag.duplicate()
		current_bag.shuffle()
	var next = current_bag.pop_back()
	var tetromino = Tetromino.new(next[0], next[1], next[2])
	tetromino.position.x = randi_range(0, 10-tetromino.get_size().x)
	return tetromino
