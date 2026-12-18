class_name GridManager
extends Node2D

@onready var ground: TileMapLayer = $"../TileMapLayer/Ground"
@onready var coverage: TileMapLayer = $"../TileMapLayer/Coverage"

const DIRS: Array[Vector2i] = [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]

var units: Dictionary = {}

func _ready() -> void:
	for unit in $"../Units".get_children():
		#¿En qué celda está la unidad?
		unit.cell = world_to_cell(unit.global_position)
		#Ajusta la unidad en la celda más cercana
		unit.global_position = cell_to_world(unit.cell)
		#En este caso la celda de la unidad sería la llave
		#¿No sería mejor usar id unicas?
		units[unit.cell] = unit

func world_to_cell(pos: Vector2) -> Vector2i:
	return ground.local_to_map(ground.to_local(pos))

func cell_to_world(cell: Vector2i) -> Vector2:
	return ground.to_global(ground.map_to_local(cell))

func get_unit_at(cell: Vector2i) -> Unit:
	#Como lo digo más arriba, la celda es la llave de cada unidad ya que esta es única
	return units.get(cell)

func move_unit(unit: Unit, to: Vector2i) -> void:
	units.erase(unit.cell)
	unit.cell = to
	units[to] = unit
	unit.global_position = cell_to_world(to)
	
# Costo de entrar a una celda. -1 = intransitable
func get_move_cost(cell: Vector2i) -> int:
	if ground.get_cell_tile_data(cell) == null:
		return -1  # no hay suelo, no se puede pisar
	return 1       # por ahora todo el suelo cuesta lo mismo

func get_reachable_cells(unit: Unit) -> Array[Vector2i]:
	# celda -> costo mínimo para llegar a ella
	var costs: Dictionary = { unit.cell: 0 }
	var frontier: Array[Vector2i] = [unit.cell]

	while not frontier.is_empty():
		var current: Vector2i = frontier.pop_front()
		for dir in DIRS:
			var next: Vector2i = current + dir
			var step := get_move_cost(next)
			if step < 0:
				continue

			# Los enemigos bloquean el paso
			var other := get_unit_at(next)
			if other != null and other.team != unit.team:
				continue

			var new_cost: int = costs[current] + step
			if new_cost > unit.move_range:
				continue

			if not costs.has(next) or new_cost < costs[next]:
				costs[next] = new_cost
				frontier.append(next)

	# Se puede atravesar a un aliado, pero no terminar encima de él
	var result: Array[Vector2i] = []
	for cell in costs:
		if cell == unit.cell or get_unit_at(cell) == null:
			result.append(cell)
	return result
