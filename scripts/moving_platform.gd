@tool
class_name MovingPlatform
extends Platform

const MIN_PERIOD: float = 0.5

## Offset from the starting position to the far end of the route.
@export var travel: Vector2 = Vector2(200.0, 0.0)
## Seconds for one full round trip.
@export_range(0.5, 30.0, 0.1) var period: float = 5.0

var _elapsed: float = 0.0

@onready var _start_position: Vector2 = position


func _ready() -> void:
	super()
	set_physics_process(not Engine.is_editor_hint())


func _physics_process(delta: float) -> void:
	_elapsed += delta
	var progress: float = 0.5 - 0.5 * cos(TAU * _elapsed / maxf(period, MIN_PERIOD))
	position = _start_position + travel * progress


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#455a64"))
	draw_rect(Rect2(0.0, 0.0, size.x, minf(GRASS_HEIGHT, size.y)), Color("#ffb300"))
