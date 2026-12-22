class_name Goal
extends Area2D

signal reached


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _draw() -> void:
	draw_rect(Rect2(-2.0, -100.0, 4.0, 100.0), Color.WHITE)
	draw_colored_polygon(
		PackedVector2Array([Vector2(2.0, -100.0), Vector2(44.0, -84.0), Vector2(2.0, -68.0)]),
		Color("#e63946")
	)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		reached.emit()
