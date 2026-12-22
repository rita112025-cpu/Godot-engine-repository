class_name Enemy
extends Area2D

signal stomped

const HEIGHT: float = 28.0
const SQUASH_DURATION: float = 0.15
## Overlaps are reported up to this many physics frames late.
const OVERLAP_DELAY_FRAMES: float = 2.0

@export var speed: float = 80.0
## Distance walked to each side of the starting position.
@export var patrol_distance: float = 110.0

var _direction: float = 1.0

@onready var _start_x: float = position.x


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	position.x += _direction * speed * delta
	var offset: float = position.x - _start_x
	if absf(offset) >= patrol_distance:
		position.x = _start_x + signf(offset) * patrol_distance
		_direction = -signf(offset)


func _draw() -> void:
	draw_rect(Rect2(-16.0, -HEIGHT, 32.0, HEIGHT), Color("#5b2a86"))
	draw_circle(Vector2(-6.0, -18.0), 4.0, Color.WHITE)
	draw_circle(Vector2(6.0, -18.0), 4.0, Color.WHITE)


func _on_body_entered(body: Node2D) -> void:
	var player := body as Player
	if player == null:
		return
	if _is_stomped_by(player):
		player.bounce()
		_squash()
	else:
		player.die()


func _is_stomped_by(player: Player) -> bool:
	if player.velocity.y <= 0.0:
		return false
	# Rewind the fall so fast landings still count as coming from above.
	var fall: float = player.velocity.y * get_physics_process_delta_time() * OVERLAP_DELAY_FRAMES
	return player.global_position.y - fall <= global_position.y - HEIGHT / 2.0


func _squash() -> void:
	set_physics_process(false)
	set_deferred("monitoring", false)
	stomped.emit()
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale:y", 0.15, SQUASH_DURATION)
	tween.tween_callback(queue_free)
