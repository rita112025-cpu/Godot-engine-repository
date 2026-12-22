class_name Player
extends CharacterBody2D

signal died

const SPEED: float = 240.0
const ACCELERATION: float = 1800.0
const JUMP_VELOCITY: float = -520.0
const STOMP_BOUNCE_VELOCITY: float = -380.0
const GRAVITY: float = 1200.0
const JUMP_CUT_FACTOR: float = 0.45
## Grace period for jumping after leaving a ledge.
const COYOTE_TIME: float = 0.1
## How long a jump press is remembered before landing.
const JUMP_BUFFER_TIME: float = 0.1
const FALL_LIMIT_Y: float = 800.0

var _coyote_left: float = 0.0
var _jump_buffer_left: float = 0.0
var _facing: float = 1.0
var _is_active: bool = true

@onready var _jump_sound: AudioStreamPlayer = $JumpSound


func _physics_process(delta: float) -> void:
	_update_timers(delta)
	velocity.y += GRAVITY * delta

	if _jump_buffer_left > 0.0 and _coyote_left > 0.0:
		velocity.y = JUMP_VELOCITY
		_jump_sound.play()
		_jump_buffer_left = 0.0
		_coyote_left = 0.0
	if Input.is_action_just_released("jump") and velocity.y < 0.0:
		velocity.y *= JUMP_CUT_FACTOR

	var direction: float = Input.get_axis("move_left", "move_right")
	velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	if direction != 0.0 and signf(direction) != _facing:
		_facing = signf(direction)
		queue_redraw()

	move_and_slide()

	if position.y > FALL_LIMIT_Y:
		die()


func _draw() -> void:
	draw_rect(Rect2(-14.0, -40.0, 28.0, 40.0), Color("#e4572e"))
	draw_circle(Vector2(6.0 * _facing, -28.0), 5.0, Color.WHITE)
	draw_circle(Vector2(8.0 * _facing, -28.0), 2.5, Color.BLACK)


func die() -> void:
	if not _is_active:
		return
	deactivate()
	modulate = Color(0.4, 0.4, 0.4)
	died.emit()


func bounce() -> void:
	velocity.y = STOMP_BOUNCE_VELOCITY


func deactivate() -> void:
	_is_active = false
	set_physics_process(false)


func _update_timers(delta: float) -> void:
	_coyote_left = COYOTE_TIME if is_on_floor() else _coyote_left - delta
	if Input.is_action_just_pressed("jump"):
		_jump_buffer_left = JUMP_BUFFER_TIME
	else:
		_jump_buffer_left -= delta
