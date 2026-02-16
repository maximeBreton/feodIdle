extends Node2D

class_name displaying_grid

@export var tile_size: int = 32
@export var screen_size: Vector2i = Vector2i(640, 360)

func _ready():
	queue_redraw()  # Force le dessin initial

func _draw():
	var lines_x = screen_size.x / tile_size + 1
	var lines_y = screen_size.y / tile_size + 1
	
	# Lignes verticales
	for x in range(lines_x):
		var start = Vector2(x * tile_size, 0)
		var end = Vector2(x * tile_size, float(screen_size.y))
		draw_line(start, end, Color(1, 1, 1, 0.3), 1.0)
	
	# Lignes horizontales
	for y in range(lines_y):
		var start = Vector2(0, y * tile_size)
		var end = Vector2(float(screen_size.x), y * tile_size)
		draw_line(start, end, Color(1, 1, 1, 0.3), 1.0)
