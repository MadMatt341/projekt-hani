extends CanvasLayer

const BOY_PROLOGUE_TEMPLATE := "{name} mieszka spokojnie z rodzina w malej wiosce ukrytej w lesie.\n\nPewnej nocy las robi sie nienaturalnie cichy. Z mroku wychodza demony, ktore niszcza dom i znikaja przed switem.\n\nGdy {name} wraca do wioski, zostaje tylko slad prowadzacy w glab lasu.\n\nTeraz {name} musi pomscic rodzine, pokonac demony i odnalezc tego, kto wyslal je tej nocy."
const GIRL_PROLOGUE_TEMPLATE := "{name} zna las lepiej niz ktokolwiek z wioski. Umie chodzic cicho, tropic slady i nie panikowac, kiedy robi sie ciemno.\n\nPewnej nocy demony napadaja na dom i uciekaja w glab lasu, zostawiajac po sobie wypalony znak.\n\n{name} nie chce juz uciekac. Bierze bron, rusza za tropem i szuka tego, kto skrzywdzil jej rodzine."

@export var prologue_letters_per_second := 42.0

@onready var hearts_label: Label = $HeartsLabel
@onready var respawns_label: Label = $RespawnsLabel
@onready var objective_label: Label = $ObjectiveLabel
@onready var game_over_overlay: ColorRect = $GameOverOverlay
@onready var level_complete_overlay: ColorRect = $LevelCompleteOverlay
@onready var start_overlay: ColorRect = $StartOverlay
@onready var play_button: Button = $StartOverlay/PlayButton
@onready var character_select_overlay: ColorRect = $CharacterSelectOverlay
@onready var boy_hero_button: Button = $CharacterSelectOverlay/KaiHeroButton
@onready var girl_hero_button: Button = $CharacterSelectOverlay/MiraHeroButton
@onready var name_overlay: ColorRect = $NameOverlay
@onready var name_input: LineEdit = $NameOverlay/NameInput
@onready var name_continue_button: Button = $NameOverlay/NameContinueButton
@onready var prologue_overlay: ColorRect = $PrologueOverlay
@onready var prologue_text_label: Label = $PrologueOverlay/PrologueTextLabel
@onready var prologue_continue_button: Button = $PrologueOverlay/PrologueContinueButton

var _selected_hero_id := "boy"
var _hero_name := "Survivor"
var _prologue_visible_characters := 0.0
var _prologue_text := ""
var _is_showing_prologue := false
var _is_prologue_complete := false
var _player = null


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	start_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	play_button.process_mode = Node.PROCESS_MODE_ALWAYS
	play_button.pressed.connect(_on_play_button_pressed)
	character_select_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	boy_hero_button.process_mode = Node.PROCESS_MODE_ALWAYS
	girl_hero_button.process_mode = Node.PROCESS_MODE_ALWAYS
	boy_hero_button.pressed.connect(_on_boy_hero_button_pressed)
	girl_hero_button.pressed.connect(_on_girl_hero_button_pressed)
	name_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	name_input.process_mode = Node.PROCESS_MODE_ALWAYS
	name_continue_button.process_mode = Node.PROCESS_MODE_ALWAYS
	name_continue_button.pressed.connect(_on_name_continue_button_pressed)
	name_input.text_submitted.connect(_on_name_submitted)
	prologue_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	prologue_continue_button.process_mode = Node.PROCESS_MODE_ALWAYS
	prologue_continue_button.pressed.connect(_on_prologue_continue_button_pressed)

	_player = get_tree().get_first_node_in_group("player")

	if _player != null:
		_player.health_changed.connect(_on_player_health_changed)
		_player.respawns_changed.connect(_on_player_respawns_changed)
		_player.enemies_defeated_changed.connect(_on_player_enemies_defeated_changed)
		_player.game_over.connect(_on_game_over)
		_player.level_completed.connect(_on_level_completed)
		_on_player_health_changed(_player.max_health, _player.max_health)
		_on_player_respawns_changed(_player.max_respawns, _player.max_respawns)
		_on_player_enemies_defeated_changed(0, _player.level_goal)

	_show_start_screen()


func _process(delta: float) -> void:
	if not _is_showing_prologue or _is_prologue_complete:
		return

	_prologue_visible_characters = minf(
		_prologue_visible_characters + prologue_letters_per_second * delta,
		_prologue_text.length()
	)
	prologue_text_label.text = _prologue_text.substr(0, int(_prologue_visible_characters))

	if int(_prologue_visible_characters) >= _prologue_text.length():
		_finish_prologue_text()


func _on_player_health_changed(current_health: int, max_health: int) -> void:
	var hearts := ""

	for index in range(max_health):
		if index < current_health:
			hearts += "<3 "
		else:
			hearts += "-- "

	hearts_label.text = "HP: " + hearts


func _on_player_respawns_changed(respawns_left: int, max_respawns: int) -> void:
	respawns_label.text = "PROBY: " + str(respawns_left)


func _on_player_enemies_defeated_changed(defeated_count: int, level_goal: int) -> void:
	objective_label.text = "ZEMSTA: " + str(defeated_count) + "/" + str(level_goal)


func _on_game_over() -> void:
	start_overlay.visible = false
	character_select_overlay.visible = false
	name_overlay.visible = false
	prologue_overlay.visible = false
	level_complete_overlay.visible = false
	game_over_overlay.visible = true


func _on_level_completed() -> void:
	start_overlay.visible = false
	character_select_overlay.visible = false
	name_overlay.visible = false
	prologue_overlay.visible = false
	game_over_overlay.visible = false
	level_complete_overlay.visible = true
	get_tree().paused = true


func _show_start_screen() -> void:
	hearts_label.visible = false
	respawns_label.visible = false
	objective_label.visible = false
	game_over_overlay.visible = false
	level_complete_overlay.visible = false
	character_select_overlay.visible = false
	name_overlay.visible = false
	prologue_overlay.visible = false
	start_overlay.visible = true
	get_tree().paused = true


func _on_play_button_pressed() -> void:
	start_overlay.visible = false
	_show_character_select()


func _show_character_select() -> void:
	hearts_label.visible = false
	respawns_label.visible = false
	objective_label.visible = false
	character_select_overlay.visible = true
	name_overlay.visible = false
	get_tree().paused = true


func _on_boy_hero_button_pressed() -> void:
	_choose_hero("boy")


func _on_girl_hero_button_pressed() -> void:
	_choose_hero("girl")


func _choose_hero(hero_id: String) -> void:
	_selected_hero_id = hero_id
	_show_name_screen()


func _show_name_screen() -> void:
	character_select_overlay.visible = false
	name_overlay.visible = true
	name_input.text = ""
	name_input.grab_focus()
	get_tree().paused = true


func _on_name_continue_button_pressed() -> void:
	_start_selected_hero()


func _on_name_submitted(_new_text: String) -> void:
	_start_selected_hero()


func _start_selected_hero() -> void:
	var hero_name := name_input.text.strip_edges()

	if hero_name == "":
		hero_name = "Survivor"

	_hero_name = hero_name

	if _player != null and _player.has_method("set_hero"):
		_player.set_hero(_selected_hero_id, _hero_name)

	name_overlay.visible = false
	var prologue_template := _get_prologue_template(_selected_hero_id)
	_show_prologue(prologue_template.replace("{name}", _hero_name))


func _get_prologue_template(hero_id: String) -> String:
	match hero_id:
		"girl":
			return GIRL_PROLOGUE_TEMPLATE
		_:
			return BOY_PROLOGUE_TEMPLATE


func _show_prologue(next_prologue_text: String) -> void:
	hearts_label.visible = false
	respawns_label.visible = false
	objective_label.visible = false
	character_select_overlay.visible = false
	name_overlay.visible = false
	prologue_overlay.visible = true
	prologue_text_label.text = ""
	prologue_continue_button.text = "DALEJ"
	_prologue_text = next_prologue_text
	_prologue_visible_characters = 0.0
	_is_showing_prologue = true
	_is_prologue_complete = false
	get_tree().paused = true


func _on_prologue_continue_button_pressed() -> void:
	if not _is_prologue_complete:
		_finish_prologue_text()
	else:
		_start_game()


func _finish_prologue_text() -> void:
	_prologue_visible_characters = _prologue_text.length()
	prologue_text_label.text = _prologue_text
	_is_prologue_complete = true


func _start_game() -> void:
	_is_showing_prologue = false
	prologue_overlay.visible = false
	hearts_label.visible = true
	respawns_label.visible = true
	objective_label.visible = true
	get_tree().paused = false
