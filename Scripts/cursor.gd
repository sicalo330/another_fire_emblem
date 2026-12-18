extends Node2D

@onready var grid: GridManager = $"../GridManager"	
@onready var ground: TileMapLayer = $"../TileMapLayer/Ground"
@onready var coverage: TileMapLayer = $"../TileMapLayer/Coverage"
@onready var highlight: Highlight = $"../Highlight"

var current_cell = Vector2()

func _unhandled_input(event: InputEvent) -> void:
	get_current_cell()
	
	if event.is_action_pressed("left"):
		tile_movement(Vector2.LEFT)
	if event.is_action_pressed("right"):
		tile_movement(Vector2.RIGHT)
	if event.is_action_pressed("up"):
		tile_movement(Vector2.UP)
	if event.is_action_pressed("down"):
		tile_movement(Vector2.DOWN)
	if event.is_action_pressed("z"):
		var unit := grid.get_unit_at(get_current_cell())
		if unit:
			highlight.show_cells(grid.get_reachable_cells(unit))
		else:
			highlight.clear()
			print(cell_info())

#Movimiento del cursor
func tile_movement(direction: Vector2i) -> void:
	global_position = grid.cell_to_world(get_current_cell() + direction)

#Obtener coordenada de una celda en el tile map
func get_current_cell() -> Vector2i:
	#Local top map muestra las coordenadas de una celda
	return grid.world_to_cell(global_position)

#Toma la coordenada de una celda e imprime el tipo de celda
func cell_info() -> String:
	var cell := get_current_cell()
	var unit := grid.get_unit_at(cell)
	if unit:		
		return "unit: " + str(unit.name)
	if ground.get_cell_tile_data(cell) != null:
		return "ground"
	if coverage.get_cell_tile_data(cell) != null:
		return "coverage"
	return "empty"
