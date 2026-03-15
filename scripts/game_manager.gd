class_name GameManager
extends TileMapLayer

@export var matrix: Matrix
@export var bag_manager: BagManager
@export var dead_minos_manager: DeadMinosManager
@export var audio_manager: AudioManager
@export var player_controller: PlayerController

@export_range(0.1, 30) var gravitation := 5.0

var current_tetromino: Tetromino

func draw_tetromino(tetromino: Tetromino):
	var tetromino_position = tetromino.position
	for ly in tetromino.shape.size():
		for lx in tetromino.shape[ly].size():
			var coords = tetromino_position + Vector2(lx, ly)
			coords.x = int(coords.x)
			coords.y = int(coords.y)
			if tetromino.shape[ly][lx] != 1: continue
			set_cell(coords, MinoTiles.TileSetID, tetromino.color)

func draw_dead_minos():
	for y in dead_minos_manager.array.size():
		for x in dead_minos_manager.array[0].size():
			var mino = dead_minos_manager.array[y][x]
			if mino != null:
				set_cell(Vector2(x, y), MinoTiles.TileSetID, mino)

func _ready() -> void:
	dead_minos_manager.fill_array()
	current_tetromino = bag_manager.get_next_tetromino()

func _get_check_lines() -> Array:
	var result = []
	for ly in current_tetromino.shape.size():
		result.append(int(current_tetromino.position.y + ly))
	return result
	
func _fall(delta: float) -> void:
	current_tetromino.position.y += gravitation * player_controller.gravitation_multiplier * delta
	
	if current_tetromino.check_freeze(dead_minos_manager.array, matrix):
		var target_lines = _get_check_lines()
		dead_minos_manager.check_lines(target_lines)
		audio_manager.play_random()
		current_tetromino = bag_manager.get_next_tetromino()

func _process(delta: float) -> void:
	_fall(delta)
	clear()
	draw_dead_minos()
	draw_tetromino(current_tetromino)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("rotate"):
		current_tetromino.rotate_right()
