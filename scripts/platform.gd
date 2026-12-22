@tool
class_name Platform
extends StaticBody2D

const GRASS_HEIGHT: float = 8.0

## Size in pixels, measured from the top-left corner.
@export var size: Vector2 = Vector2(160.0, 20.0):
	set(value):
		size = value.max(Vector2.ONE)
		if is_node_ready():
			_rebuild()

@onready var _collision: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	_rebuild()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#8b5a2b"))
	draw_rect(Rect2(0.0, 0.0, size.x, minf(GRASS_HEIGHT, size.y)), Color("#4caf50"))


func _rebuild() -> void:
	var shape := RectangleShape2D.new()
	shape.size = size
	_collision.shape = shape
	_collision.position = size / 2.0
	queue_redraw()
