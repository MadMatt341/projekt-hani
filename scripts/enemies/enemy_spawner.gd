extends Node2D

const ENEMY_SCENE = preload("res://scenes/enemies/Enemy.tscn")

@export var spawn_interval := 6.0
@export var max_enemies := 2
@export var spawn_margin := 320.0
@export var world_min_x := 32.0
@export var world_max_x := 5800.0
@export var ground_y := 536.0

var _spawn_timer := 4.5
var _rng := RandomNumberGenerator.new()
var _player: Node2D


func _ready() -> void:
	_rng.randomize()
	_find_player()


func _process(delta: float) -> void:
	if _player == null:
		_find_player()
		return
	if _player_is_game_over() or _player_completed_level():
		return

	_spawn_timer -= delta
	if _spawn_timer <= 0.0:
		_spawn_timer = spawn_interval
		_try_spawn_enemy()


func _try_spawn_enemy() -> void:
	if get_child_count() >= max_enemies:
		return

	var camera := get_viewport().get_camera_2d()
	var viewport_width := get_viewport_rect().size.x
	var camera_x := _player.global_position.x

	if camera != null:
		camera_x = camera.global_position.x

	var spawn_from_left := _rng.randi_range(0, 1) == 0
	var spawn_x := camera_x - viewport_width * 0.5 - spawn_margin

	if not spawn_from_left:
		spawn_x = camera_x + viewport_width * 0.5 + spawn_margin

	spawn_x = clampf(spawn_x, world_min_x, world_max_x)

	var enemy = ENEMY_SCENE.instantiate()
	enemy.global_position = Vector2(spawn_x, ground_y)
	enemy.setup(_player)
	add_child(enemy)


func _find_player() -> void:
	_player = get_tree().get_first_node_in_group("player") as Node2D


func _player_is_game_over() -> bool:
	return _player.has_method("is_game_over") and bool(_player.call("is_game_over"))


func _player_completed_level() -> bool:
	return _player.has_method("is_level_completed") and bool(_player.call("is_level_completed"))
