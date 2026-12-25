extends Node2D

const BACKGROUND_COLOR := Color(0.35, 0.35, 0.35)
const UNIT_COLOR := Color(0.2, 0.55, 0.9)
const UNIT_SIZE := Vector2(200, 200)


func _ready() -> void:
	get_viewport().size_changed.connect(queue_redraw)
	queue_redraw()


func _draw() -> void:
	var viewport_size := get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, viewport_size), BACKGROUND_COLOR)

	var unit_position := (viewport_size - UNIT_SIZE) / 2.0
	draw_rect(Rect2(unit_position, UNIT_SIZE), UNIT_COLOR)
