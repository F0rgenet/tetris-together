@tool
class_name Matrix
extends TileMapLayer

@export var columns: int = 10 :
	set = set_columns
@export var rows: int = 20 :
	set = set_rows

func _reset_matrix() -> void:
	clear()
	for x in range(columns):
		for y in range(rows):
			set_cell(Vector2(x, y), MinoTiles.TileSetID, MinoTiles.LIGHT_BACKGROUND)
	
func set_columns(value: int) -> void:
	columns = max(value, 1)
	_reset_matrix()
	
func set_rows(value: int) -> void:
	rows = max(value, 1)
	_reset_matrix()

func _ready():
	_reset_matrix()
