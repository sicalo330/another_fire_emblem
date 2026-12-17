extends Node2D

@onready var ground: TileMapLayer = $"../TileMapLayer/Ground"
@onready var coverage: TileMapLayer = $"../TileMapLayer/Coverage"

var current_cell = Vector2()

func _physics_process(delta: float) -> void:
	get_current_cell()
	
	if Input.is_action_just_pressed("left"):
		tile_movement(Vector2.LEFT)
	if Input.is_action_just_pressed("right"):
		tile_movement(Vector2.RIGHT)
	if Input.is_action_just_pressed("up"):
		tile_movement(Vector2.UP)
	if Input.is_action_just_pressed("down"):
		tile_movement(Vector2.DOWN)
	if Input.is_action_just_pressed("z"):
		print(cell_info())

#Movimiento del cursor
func tile_movement(direction: Vector2i) -> void:
	var target_cell = get_current_cell() + direction
	global_position = ground.to_global(ground.map_to_local(target_cell))

#Obtener coordenada de una celda en el tile map
func get_current_cell() -> Vector2i:
	#Local top map muestra las coordenadas de una celda
	return ground.local_to_map(ground.to_local(global_position))

#Toma la coordenada de una celda e imprime el tipo de celda
func cell_info() -> String:
	var cell = get_current_cell()
	if ground.get_cell_tile_data(cell) != null:
		return "ground"
	if coverage.get_cell_tile_data(cell) != null:
		return "coverage"
	return "empty"
