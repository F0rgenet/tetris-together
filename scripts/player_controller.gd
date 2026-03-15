class_name PlayerController
extends Node

@export var game_manager: GameManager

@export var velocity_curve: Curve
@export_range(0, 100) var horizontal_speed: float
@export_range(0, 5) var acceleration_ratio: float
@export_range(1, 30) var soft_drop_multiplier: float

var velocity: float

var gravitation_multiplier := 1.0

func _move_right(target_tetromino: Tetromino, dead_minos: Array, delta: float):
	velocity = velocity_curve.sample(velocity)
	print(velocity_curve.sample(velocity))
	var tetromino_length = target_tetromino.get_size().x
	var right_end = int(target_tetromino.position.x + tetromino_length)
	var shape = target_tetromino.shape
	for y in shape.size():
		var target_x = right_end
		if target_x >= dead_minos[0].size():
			continue
		var target_y = int(target_tetromino.position.y + y)
		var shape_x = shape[0].size()-1
		if shape[y][shape_x] == 1 and dead_minos[target_y][target_x] != null:
			return
	velocity += horizontal_speed * acceleration_ratio * delta
	target_tetromino.position.x += velocity
	right_end = ceil(target_tetromino.position.x + tetromino_length)
	if right_end >= game_manager.matrix.columns:
		target_tetromino.position.x = game_manager.matrix.columns - tetromino_length

func _move_left(target_tetromino: Tetromino, dead_minos: Array, delta: float):
	var left_end = int(target_tetromino.position.x)
	var shape = target_tetromino.shape
	for y in shape.size():
		var target_x = left_end - 1
		var target_y = int(target_tetromino.position.y + y)
		if shape[y][0] == 1 and dead_minos[target_y][target_x] != null:
			return
	velocity += horizontal_speed * acceleration_ratio * delta
	target_tetromino.position.x -= velocity
	left_end = int(target_tetromino.position.x)
	if left_end < 1:
		target_tetromino.position.x = 0

func _physics_process(delta: float):
	var tetromino = game_manager.current_tetromino
	var dead_minos = game_manager.dead_minos_manager.array
	if Input.is_action_pressed("right"):
		_move_right(tetromino, dead_minos, delta)
	if Input.is_action_pressed("left"):
		_move_left(tetromino, dead_minos, delta)
	gravitation_multiplier = 1
	if Input.is_action_pressed("soft_drop"):
		gravitation_multiplier = soft_drop_multiplier
	if Input.is_action_just_released("left") or Input.is_action_just_released("right"):
		velocity = 0
