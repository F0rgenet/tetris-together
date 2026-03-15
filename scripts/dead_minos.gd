class_name DeadMinosManager
extends Node

@export var matrix: Matrix

var array := []

func fill_array():
	for y in matrix.rows:
		var row = []
		for x in matrix.columns:
			row.append(null)
		array.append(row)

func _clear_line(index: int) -> void:
	array[index] = []
	for a in matrix.columns:
		array[index].append(null)
	for y in range(index-1, 0, -1):
		array[y + 1] = array[y].duplicate()

func check_lines(lines: Array) -> void:
	for y in lines:
		var clear = true
		for x in matrix.columns:
			if array[y][x] == null:
				clear = false
		if clear:
			_clear_line(y)
	
