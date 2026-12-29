extends Node
class_name Game

@export_category("View")
@export var table: Table

@export_category("UI")
@export var hud: HUD
@export var game_over_screen: GameOverScreen
@export var pause_screen: PauseScreen

@export_category("Settings")
@export var card_definitions: Array[Card]
@export var game_seed: int = 0

var game_session: GameSession = GameSession.new()


func _ready() -> void:
	_connect_signals()

	hud.set_max_hp(Constants.MAX_HP)

	if game_seed == -1:
		game_seed = randi()
	game_session.start_run(card_definitions, game_seed)


func _connect_signals() -> void:
	# Gameplay signals.
	game_session.state_changed.connect(_on_state_changed)

	# UI buttons signals.
	hud.flee_button.pressed.connect(_on_flee_button_pressed)
	hud.pause_button.pressed.connect(_pause_game)
	pause_screen.resume_button.pressed.connect(_resume_game)
	# Restart game UI requests.
	game_over_screen.restart_button.pressed.connect(_restart_game)
	pause_screen.restart_button.pressed.connect(_restart_game)
	# Quit game UI requests.
	game_over_screen.quit_button.pressed.connect(_quit_game)
	pause_screen.quit_button.pressed.connect(_quit_game)


## Renders of current room cards on the table.
func _render(current_state: RunState) -> void:
	if current_state.weapon:
		table.add_weapon(current_state.weapon)
		table.add_weapon_stack(current_state.weapon_stacked_monsters)
	else:
		table.remove_weapon_stack()
		table.remove_weapon()

	for room_card_index: int in range(current_state.room_cards.size()):
		var room_card: Card = current_state.room_cards[room_card_index]
		if room_card == null:
			continue

		if current_state.played_card_ids.has(room_card.id):
			continue

		if room_card == current_state.weapon:
			current_state.room_cards[room_card_index] = null
			continue

		var card_view: CardView = table.add_card_to_table(room_card_index, room_card)
		card_view.play_requested.connect(_on_card_play_requested)


## Refreshes UI from current game state. Updates HP, flee button disabled state, etc.
func _refresh_ui(current_state: RunState) -> void:
	# Disabling flee button if player fled previous room.
	hud.flee_button.disabled = not game_session.can_flee()
	hud.set_hp(current_state.hp)
	hud.set_remaining_cards_label(
		game_session.get_remaining_cards_amount(),
		card_definitions.size(),
	)


## Called when the game is over.
func _game_over() -> void:
	game_over_screen.fade_in()


## Called when player requested to pause the game.
func _pause_game() -> void:
	pause_screen.show()


## Called when player requested to resume the game.
func _resume_game() -> void:
	pause_screen.hide()


## Restarts the game.
func _restart_game() -> void:
	get_tree().reload_current_scene()


## Quit game.
func _quit_game() -> void:
	get_tree().quit()


#region Signal processing
## When player clicked a card.
func _on_card_play_requested(card: Card) -> void:
	#prints("Play requested for card ", card.suit, card.rank)
	game_session.try_play_card(card)


## When state changed, e.g. rerenders room, refreshes UI, checks if player alive.
func _on_state_changed() -> void:
	var current_state: RunState = game_session.get_state()
	_refresh_ui(current_state)
	if game_session.player_is_dead():
		await hud.hp_progress_bar.value_reached_target
		_game_over()
		return

	if current_state.played_card_ids.size() == Constants.TABLE_SIZE - 1:
		game_session.open_next_room()
		return

	_render(current_state)


## When player tries to flee the room.
func _on_flee_button_pressed() -> void:
	game_session.try_flee()

#endregion
