class_name Shapes

enum ShapeType {O, I, T, L, J, Z}

const O = [[1, 1],
		   [1, 1]]

const I = [[1, 1, 1, 1]]

const T = [[0, 1, 0],
		   [1, 1, 1]]

const L = [[0, 0, 1],
		   [1, 1, 1]]

const J = [[1, 0, 0],
		   [1, 1, 1]]

const S = [[1, 1, 0],
		   [0, 1, 1]]

const Z = [[1, 1, 0],
		   [0, 1, 1]]

const SHAPES = {
	ShapeType.O: O,
	ShapeType.I: I,
	ShapeType.T: T,
	ShapeType.L: L,
	ShapeType.J: J,
	ShapeType.Z: Z
}

static func get_shape(shape_type: ShapeType) -> Array:
	return SHAPES.get(shape_type, [])
