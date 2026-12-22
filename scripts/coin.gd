class_name Coin
extends Area2D

signal collected

var _is_collected: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _draw() -> void:
	draw_circle(Vector2.ZERO, 11.0, Color("#c98a00"))
	draw_circle(Vector2.ZERO, 8.0, Color("#ffd23f"))


func _on_body_entered(body: Node2D) -> void:
	if _is_collected or not body is Player:
		return
	_is_collected = true
	collected.emit()
	queue_free()
