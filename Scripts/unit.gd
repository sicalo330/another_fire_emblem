class_name Unit
extends Node2D

#Unit hace referencia a entidades jugables que pueden ser aliados o enemigos

@export var unit_name: String = "Unit"
@export var move_range: int = 4
@export var team: int = 0 #0 es aliado, 1 es enemigo

#La celda en donde estará la unidad
var cell: Vector2i
