extends Area2D

@export var speed := 55.0
@export var damage := 1
@export var max_health := 3

var target: Node2D
var _health := max_health
var _has_attacked := false
var _hit_flash_left := 0.0

@onready var body_shape: Polygon2D = $Body

const NORMAL_BODY_COLOR := Color(0.2, 0.02, 0.07, 1.0)
const HIT_BODY_COLOR := Color(1.0, 0.18, 0.12, 1.0)


func setup(player: Node2D) -> void:
	target = player


func _ready() -> void:
	add_to_group("enemy")
	_health = max_health
	body_shape.color = NORMAL_BODY_COLOR
	body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	_update_hit_flash(delta)

	if target == null:
		return
	if _target_is_game_over() or _target_is_level_completed():
		return

	var direction := signf(target.global_position.x - global_position.x)
	global_position.x += direction * speed * delta


func take_weapon_hit(amount := 1) -> bool:
	if _health <= 0:
		return false

	_health = maxi(_health - amount, 0)
	_hit_flash_left = 0.12
	body_shape.color = HIT_BODY_COLOR

	if _health <= 0:
		queue_free()
		return true

	return false


func _on_body_entered(body: Node2D) -> void:
	if _has_attacked:
		return

	if body.has_method("take_damage"):
		_has_attacked = true
		body.take_damage(damage)
		queue_free()


func _target_is_game_over() -> bool:
	return target.has_method("is_game_over") and bool(target.call("is_game_over"))


func _target_is_level_completed() -> bool:
	return target.has_method("is_level_completed") and bool(target.call("is_level_completed"))


func _update_hit_flash(delta: float) -> void:
	if _hit_flash_left <= 0.0:
		body_shape.color = NORMAL_BODY_COLOR
		return

	_hit_flash_left = maxf(_hit_flash_left - delta, 0.0)
	if _hit_flash_left <= 0.0:
		body_shape.color = NORMAL_BODY_COLOR
