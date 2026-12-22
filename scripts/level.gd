class_name Level
extends Node2D

@export var level_number: int = 1
## Horizontal extent of the level, used as the right camera limit.
@export var level_width: int = 2400
## Leave empty on the last level.
@export_file("*.tscn") var next_level: String = ""

var _coins_total: int = 0
var _coins_collected: int = 0
var _is_finished: bool = false
var _is_completed: bool = false

@onready var _player: Player = $Player
@onready var _camera: Camera2D = $Player/Camera2D
@onready var _goal: Goal = $Goal
@onready var _coins: Node2D = $Coins
@onready var _enemies: Node2D = $Enemies
@onready var _coin_label: Label = $HUD/CoinLabel
@onready var _message_label: Label = $HUD/MessageLabel
@onready var _coin_sound: AudioStreamPlayer = $Audio/CoinSound
@onready var _stomp_sound: AudioStreamPlayer = $Audio/StompSound
@onready var _fail_sound: AudioStreamPlayer = $Audio/FailSound
@onready var _win_sound: AudioStreamPlayer = $Audio/WinSound


func _ready() -> void:
	_camera.limit_right = level_width
	for coin: Coin in _coins.get_children():
		coin.collected.connect(_on_coin_collected)
		_coins_total += 1
	for enemy: Enemy in _enemies.get_children():
		enemy.stomped.connect(_stomp_sound.play)
	_player.died.connect(_finish.bind("失敗了！按 R 重新開始", _fail_sound))
	_goal.reached.connect(_on_goal_reached)
	_update_coin_label()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
	elif event.is_action_pressed("next_level") and _is_completed:
		_go_to_next_level()


func _go_to_next_level() -> void:
	var path: String = next_level
	if path.is_empty():
		path = ProjectSettings.get_setting("application/run/main_scene")
	var error: Error = get_tree().change_scene_to_file(path)
	if error != OK:
		push_error("Cannot load level %s: %s" % [path, error_string(error)])


func _on_coin_collected() -> void:
	_coins_collected += 1
	_coin_sound.play()
	_update_coin_label()


func _on_goal_reached() -> void:
	if _is_finished:
		return
	_is_completed = true
	if next_level.is_empty():
		_finish("全部過關！按 Enter 回到第 1 關", _win_sound)
	else:
		_finish("過關！按 Enter 進入下一關", _win_sound)


func _finish(message: String, sound: AudioStreamPlayer) -> void:
	if _is_finished:
		return
	_is_finished = true
	_player.deactivate()
	sound.play()
	_message_label.text = message
	_message_label.show()


func _update_coin_label() -> void:
	_coin_label.text = "第 %d 關　金幣 %d / %d" % [level_number, _coins_collected, _coins_total]
