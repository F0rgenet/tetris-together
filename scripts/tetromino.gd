class_name Tetromino

var shape = Shapes.O
var position = Vector2.ZERO
var color = MinoTiles.Colors.GREEN

func _init(_shape, _position, _color):
	shape = _shape
	position = _position
	color = _color

func rotate_right():
	var cols = shape[0].size()
	var rows = shape.size()
	var result = []
	for i in cols:
		var new_row = []
		for j in rows:
			new_row.push_back(shape[j][i])
		new_row.reverse()
		result.push_back(new_row)
	self.shape = result

func check_freeze(dead_minos: Array, matrix: Matrix):
	var position_x = int(self.position.x)
	var position_y = int(self.position.y)
	for y in shape.size():
		for x in shape[0].size():
			if shape[y][x] == 0:
				continue
			var check_x = x + position_x
			var check_y = y + position_y + 1
			if check_y < matrix.rows and dead_minos[check_y][check_x] == null:
				continue
			freeze(dead_minos)
			return true
	return false

func freeze(dead_minos: Array):
	for ly in shape.size():
		for lx in shape[0].size():
			if shape[ly][lx] == 0:
				continue
			var target_x = floor(self.position.x + lx)
			var target_y = floor(self.position.y + ly)
			dead_minos[target_y][target_x] = self.color

func get_size():
	return Vector2(shape[0].size(), shape.size())
