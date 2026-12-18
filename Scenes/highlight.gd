class_name Highlight
extends Node2D

@export var tile_size := Vector2(16, 16)  # ajústalo al tamaño real de tu tile
@export var color := Color(0.599, 0.294, 0.0, 0.45)

var cells: Array[Vector2i] = []

@onready var grid: GridManager = $"../GridManager"

func show_cells(new_cells: Array[Vector2i]) -> void:
	cells = new_cells
	queue_redraw()  # pide a Godot que vuelva a ejecutar _draw()

func clear() -> void:
	cells = []
	queue_redraw()

func _draw() -> void:
	var size := Vector2(grid.ground.tile_set.tile_size)
	for cell in cells:
		var center := to_local(grid.cell_to_world(cell))
		draw_rect(Rect2(center - size / 2, size), color)
