extends CharacterBody2D

signal health_changed(current_health: int, max_health: int)
signal respawns_changed(respawns_left: int, max_respawns: int)
signal enemies_defeated_changed(defeated_count: int, level_goal: int)
signal game_over
signal level_completed

@export var max_speed := 480.0
@export var ground_acceleration := 4200.0
@export var air_acceleration := 2600.0
@export var jump_velocity := -780.0
@export var gravity := 1550.0
@export var world_min_x := 32.0
@export var world_max_x := 5800.0
@export var walk_frame_time := 0.12
@export var max_health := 10
@export var max_respawns := 3
@export var damage_invulnerability_time := 1.2
@export var level_goal := 10
@export var attack_height_tolerance := 82.0
@export var katana_range := 96.0
@export var dagger_range := 210.0
@export var spear_range := 250.0
@export var shotgun_range := 180.0

var hero_id := "boy"
var hero_display_name := "Survivor"
var hero_weapon_style := "shotgun"
var outfit_color := Color(1.0, 1.0, 1.0, 1.0)
var hair_color := Color(0.18, 0.1, 0.04, 1.0)
var eye_color := Color(0.25, 0.65, 1.0, 1.0)
var face_style := "spokojna"
var hair_style := "krotkie"
var _jump_key_was_down := false
var _attack_key_was_down := false
var _attack_cooldown_left := 0.0
var _attack_flash_left := 0.0
var _walk_animation_time := 0.0
var _health := max_health
var _respawns_left := max_respawns
var _defeated_enemies := 0
var _damage_invulnerability_left := 0.0
var _is_game_over := false
var _is_level_completed := false

@onready var character: Sprite2D = $Character
@onready var appearance_root: Node2D = $AppearanceRoot
@onready var ponytail_shape: Polygon2D = $AppearanceRoot/PonytailShape
@onready var hair_shape: Polygon2D = $AppearanceRoot/HairShape
@onready var eye_left: Polygon2D = $AppearanceRoot/EyeLeft
@onready var eye_right: Polygon2D = $AppearanceRoot/EyeRight
@onready var weapon_flash: Polygon2D = $WeaponFlash
@onready var _character_start_position := character.position
@onready var _start_position := global_position

const IDLE_TEXTURE = preload("res://assets/player/player_character.png")
const WALK_TEXTURES = [
	preload("res://assets/player/walk/player_walk_01.png"),
	preload("res://assets/player/walk/player_walk_02.png"),
	preload("res://assets/player/walk/player_walk_03.png"),
	preload("res://assets/player/walk/player_walk_04.png"),
]
const JUMP_UP_TEXTURE = preload("res://assets/player/jump/player_jump_up.png")
const JUMP_FALL_TEXTURE = preload("res://assets/player/jump/player_jump_fall.png")


func _ready() -> void:
	weapon_flash.visible = false
	_apply_hero_visual()
	health_changed.emit(_health, max_health)
	respawns_changed.emit(_respawns_left, max_respawns)
	enemies_defeated_changed.emit(_defeated_enemies, level_goal)


func _physics_process(delta: float) -> void:
	_update_weapon_flash(delta)

	if _is_game_over or _is_level_completed:
		velocity = Vector2.ZERO
		return

	_damage_invulnerability_left = maxf(_damage_invulnerability_left - delta, 0.0)
	_attack_cooldown_left = maxf(_attack_cooldown_left - delta, 0.0)

	var direction := _get_move_direction()
	var target_speed := direction * max_speed
	var acceleration := ground_acceleration

	_update_facing_direction(direction)
	_handle_attack_input()

	if not is_on_floor():
		acceleration = air_acceleration

	velocity.x = move_toward(velocity.x, target_speed, acceleration * delta)

	var wants_to_jump := _wants_to_jump()

	if is_on_floor():
		if wants_to_jump:
			velocity.y = jump_velocity
		else:
			velocity.y = 0.0
	else:
		velocity.y += gravity * delta

	move_and_slide()

	position.x = clampf(position.x, world_min_x, world_max_x)

	_update_character_animation(delta)


func _get_move_direction() -> float:
	var direction := 0.0

	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direction -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direction += 1.0

	return clampf(direction, -1.0, 1.0)


func _wants_to_jump() -> bool:
	var jump_key_is_down := (
		Input.is_key_pressed(KEY_SPACE)
		or Input.is_key_pressed(KEY_W)
		or Input.is_key_pressed(KEY_UP)
	)
	var jump_key_just_pressed := jump_key_is_down and not _jump_key_was_down

	_jump_key_was_down = jump_key_is_down

	return jump_key_just_pressed


func _wants_to_attack() -> bool:
	var attack_key_is_down := (
		Input.is_key_pressed(KEY_J)
		or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	)
	var attack_key_just_pressed := attack_key_is_down and not _attack_key_was_down

	_attack_key_was_down = attack_key_is_down

	return attack_key_just_pressed


func _handle_attack_input() -> void:
	if not _wants_to_attack():
		return
	if _attack_cooldown_left > 0.0:
		return

	_attack_cooldown_left = _get_weapon_cooldown()
	_perform_weapon_attack()


func _perform_weapon_attack() -> void:
	var attack_range := katana_range
	var max_targets := 1
	var flash_color := Color(0.75, 0.95, 1.0, 0.58)

	match hero_weapon_style:
		"sztylety":
			attack_range = dagger_range
			flash_color = Color(0.9, 0.9, 1.0, 0.62)
		"wlocznia":
			attack_range = spear_range
			flash_color = Color(0.7, 1.0, 0.95, 0.62)
		"shotgun":
			attack_range = shotgun_range
			max_targets = 3
			flash_color = Color(1.0, 0.82, 0.45, 0.6)
		_:
			attack_range = katana_range
			flash_color = Color(0.75, 0.95, 1.0, 0.58)

	_show_weapon_flash(attack_range, flash_color)
	var enemies := _get_enemies_in_weapon_range(attack_range)

	var targets_hit := 0
	for enemy in enemies:
		if targets_hit >= max_targets:
			return
		if enemy.has_method("take_weapon_hit"):
			var enemy_was_defeated := bool(enemy.call("take_weapon_hit", 1))
			targets_hit += 1

			if enemy_was_defeated:
				_register_enemy_defeated()


func _get_weapon_cooldown() -> float:
	match hero_weapon_style:
		"sztylety":
			return 0.28
		"wlocznia":
			return 0.42
		"shotgun":
			return 0.68
		_:
			return 0.34


func _get_enemies_in_weapon_range(attack_range: float) -> Array:
	var enemies_in_range := []
	var facing := _get_facing_sign()

	for enemy in get_tree().get_nodes_in_group("enemy"):
		if not is_instance_valid(enemy):
			continue

		var enemy_offset: Vector2 = enemy.global_position - global_position
		var forward_distance := enemy_offset.x * facing

		if forward_distance < 0.0:
			continue
		if forward_distance > attack_range:
			continue
		if absf(enemy_offset.y) > attack_height_tolerance:
			continue

		enemies_in_range.append(enemy)

	enemies_in_range.sort_custom(_sort_enemies_by_distance)
	return enemies_in_range


func _sort_enemies_by_distance(enemy_a, enemy_b) -> bool:
	var distance_a := global_position.distance_squared_to(enemy_a.global_position)
	var distance_b := global_position.distance_squared_to(enemy_b.global_position)
	return distance_a < distance_b


func _register_enemy_defeated() -> void:
	if _is_level_completed:
		return

	_defeated_enemies = mini(_defeated_enemies + 1, level_goal)
	enemies_defeated_changed.emit(_defeated_enemies, level_goal)

	if _defeated_enemies >= level_goal:
		_complete_level()


func _complete_level() -> void:
	_is_level_completed = true
	velocity = Vector2.ZERO
	weapon_flash.visible = false
	level_completed.emit()


func _get_facing_sign() -> float:
	if character.flip_h:
		return -1.0
	return 1.0


func _show_weapon_flash(attack_range: float, flash_color: Color) -> void:
	var visual_range := minf(attack_range, 170.0)
	weapon_flash.position = Vector2(0, -26)
	weapon_flash.scale.x = _get_facing_sign()
	weapon_flash.color = flash_color

	match hero_weapon_style:
		"sztylety":
			weapon_flash.polygon = PackedVector2Array([
				Vector2(18, -5),
				Vector2(visual_range, -2),
				Vector2(visual_range, 2),
				Vector2(18, 5),
			])
		"wlocznia":
			weapon_flash.polygon = PackedVector2Array([
				Vector2(16, -4),
				Vector2(visual_range, -3),
				Vector2(visual_range + 16, 0),
				Vector2(visual_range, 3),
				Vector2(16, 4),
			])
		"shotgun":
			weapon_flash.polygon = PackedVector2Array([
				Vector2(18, -12),
				Vector2(visual_range, -34),
				Vector2(visual_range, 34),
				Vector2(18, 12),
			])
		_:
			weapon_flash.polygon = PackedVector2Array([
				Vector2(18, -18),
				Vector2(visual_range, -7),
				Vector2(visual_range, 7),
				Vector2(18, 18),
			])

	weapon_flash.visible = true
	_attack_flash_left = 0.12


func _update_weapon_flash(delta: float) -> void:
	if _attack_flash_left <= 0.0:
		weapon_flash.visible = false
		return

	_attack_flash_left = maxf(_attack_flash_left - delta, 0.0)
	if _attack_flash_left <= 0.0:
		weapon_flash.visible = false


func _update_facing_direction(direction: float) -> void:
	if direction < 0.0:
		character.flip_h = true
		appearance_root.scale.x = -1.0
	elif direction > 0.0:
		character.flip_h = false
		appearance_root.scale.x = 1.0


func _update_character_animation(delta: float) -> void:
	var is_walking := absf(velocity.x) > 10.0 and is_on_floor()

	if not is_on_floor():
		if velocity.y < 0.0:
			character.texture = JUMP_UP_TEXTURE
		else:
			character.texture = JUMP_FALL_TEXTURE
	elif is_walking:
		_walk_animation_time += delta
		var frame_index := int(_walk_animation_time / walk_frame_time) % WALK_TEXTURES.size()
		character.texture = WALK_TEXTURES[frame_index]
	else:
		_walk_animation_time = 0.0
		character.texture = IDLE_TEXTURE

	character.position = _character_start_position
	character.rotation = 0.0


func take_damage(amount: int) -> void:
	if _is_game_over or _is_level_completed:
		return

	if _damage_invulnerability_left > 0.0:
		return

	_health = maxi(_health - amount, 0)
	_damage_invulnerability_left = damage_invulnerability_time
	health_changed.emit(_health, max_health)

	if _health <= 0:
		_handle_defeat()


func reset_to_start() -> void:
	global_position = _start_position
	velocity = Vector2.ZERO
	_health = max_health
	_damage_invulnerability_left = damage_invulnerability_time
	health_changed.emit(_health, max_health)


func is_game_over() -> bool:
	return _is_game_over


func is_level_completed() -> bool:
	return _is_level_completed


func set_hero(new_hero_id: String, new_hero_name := "") -> void:
	hero_id = new_hero_id
	if new_hero_name.strip_edges() != "":
		hero_display_name = new_hero_name.strip_edges()

	match hero_id:
		"girl":
			hero_weapon_style = "katana"
			outfit_color = Color(1.0, 0.88, 0.96, 1.0)
			hair_color = Color(0.09, 0.045, 0.035, 1.0)
			eye_color = Color(0.35, 0.9, 0.7, 1.0)
			face_style = "odwazna"
			hair_style = "dlugie"
		_:
			hero_weapon_style = "shotgun"
			outfit_color = Color(1.0, 1.0, 1.0, 1.0)
			hair_color = Color(0.18, 0.1, 0.04, 1.0)
			eye_color = Color(0.25, 0.65, 1.0, 1.0)
			face_style = "spokojna"
			hair_style = "krotkie"

	_apply_hero_visual()


func set_appearance(
	new_outfit_color: Color,
	new_hair_color: Color,
	new_eye_color: Color,
	new_face_style: String,
	new_hair_style := "krotkie"
) -> void:
	outfit_color = new_outfit_color
	hair_color = new_hair_color
	eye_color = new_eye_color
	face_style = new_face_style
	hair_style = new_hair_style
	_apply_hero_visual()


func _handle_defeat() -> void:
	_respawns_left = maxi(_respawns_left - 1, 0)
	respawns_changed.emit(_respawns_left, max_respawns)

	if _respawns_left <= 0:
		_start_game_over()
	else:
		reset_to_start()


func _start_game_over() -> void:
	_is_game_over = true
	velocity = Vector2.ZERO
	health_changed.emit(_health, max_health)
	game_over.emit()


func _apply_hero_visual() -> void:
	character.modulate = outfit_color
	appearance_root.visible = hero_id == "girl"
	ponytail_shape.visible = hero_id == "girl"
	ponytail_shape.color = hair_color
	hair_shape.color = hair_color
	eye_left.color = eye_color
	eye_right.color = eye_color

	match hero_id:
		"girl":
			hair_shape.position.y = -1.0
		_:
			hair_shape.position.y = 0.0

	_apply_face_style()
	_apply_hair_style()


func _apply_hair_style() -> void:
	match hair_style:
		"dlugie":
			hair_shape.polygon = PackedVector2Array([
				Vector2(-15, -41),
				Vector2(15, -41),
				Vector2(14, -22),
				Vector2(9, -14),
				Vector2(4, -26),
				Vector2(-4, -26),
				Vector2(-9, -14),
				Vector2(-14, -22),
			])
		"grzywka":
			hair_shape.polygon = PackedVector2Array([
				Vector2(-14, -41),
				Vector2(14, -41),
				Vector2(12, -30),
				Vector2(7, -25),
				Vector2(2, -31),
				Vector2(-3, -25),
				Vector2(-8, -31),
				Vector2(-13, -28),
			])
		"kolce":
			hair_shape.polygon = PackedVector2Array([
				Vector2(-15, -35),
				Vector2(-10, -47),
				Vector2(-5, -38),
				Vector2(0, -50),
				Vector2(5, -38),
				Vector2(10, -47),
				Vector2(15, -35),
				Vector2(10, -28),
				Vector2(-10, -28),
			])
		_:
			hair_shape.polygon = PackedVector2Array([
				Vector2(-13, -41),
				Vector2(13, -41),
				Vector2(11, -30),
				Vector2(4, -26),
				Vector2(-5, -26),
				Vector2(-11, -30),
			])


func _apply_face_style() -> void:
	match face_style:
		"odwazna":
			eye_left.polygon = PackedVector2Array([
				Vector2(-8, -28),
				Vector2(-3, -27),
				Vector2(-3, -24),
				Vector2(-8, -25),
			])
			eye_right.polygon = PackedVector2Array([
				Vector2(3, -27),
				Vector2(8, -28),
				Vector2(8, -25),
				Vector2(3, -24),
			])
		"tajemnicza":
			eye_left.polygon = PackedVector2Array([
				Vector2(-8, -27),
				Vector2(-3, -27),
				Vector2(-3, -25),
				Vector2(-8, -25),
			])
			eye_right.polygon = PackedVector2Array([
				Vector2(3, -27),
				Vector2(8, -27),
				Vector2(8, -25),
				Vector2(3, -25),
			])
		_:
			eye_left.polygon = PackedVector2Array([
				Vector2(-8, -28),
				Vector2(-3, -28),
				Vector2(-3, -24),
				Vector2(-8, -24),
			])
			eye_right.polygon = PackedVector2Array([
				Vector2(3, -28),
				Vector2(8, -28),
				Vector2(8, -24),
				Vector2(3, -24),
			])
