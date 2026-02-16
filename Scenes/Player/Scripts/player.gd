extends CharacterBody2D

class_name Player

const TILE_SIZE: int = 32
var is_moving: bool = false
var tween: Tween

func _ready():
	global_position = global_position.snapped(Vector2(TILE_SIZE, TILE_SIZE))
	position = position.snapped(Vector2(TILE_SIZE, TILE_SIZE))  # Snap initial
	print(position)
	print(global_position)

func _input(event):
	if is_moving: return  # Bloque pendant mouvement
	var dir = Vector2.ZERO
	if event.is_action_pressed("move_right"): dir.x += 1
	elif event.is_action_pressed("move_left"): dir.x -= 1
	elif event.is_action_pressed("move_down"): dir.y += 1
	elif event.is_action_pressed("move_up"): dir.y -= 1
	
	if dir != Vector2.ZERO:
		move_to_next_tile(dir)



func move_to_next_tile(dir: Vector2):
	var screen_size = get_viewport_rect().size
	var target_pos = position + dir * TILE_SIZE
	var target_global_pos = global_position + dir * TILE_SIZE
	
	print(target_pos)
	print(target_global_pos)
	
	if (target_global_pos.x >= 0 and target_global_pos.x <= screen_size.x and
		target_global_pos.y >= 0 and target_global_pos.y <= screen_size.y):
		is_moving = true
		tween = create_tween()
		tween.tween_property(self, "position", target_pos, 0.2)
		tween.tween_callback(func(): is_moving = false)
		pass
