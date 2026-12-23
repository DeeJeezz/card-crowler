extends Node
class_name Game

@export_category("View")
@export var table: Table
@export var hud: HUD

@export_category("Settings")
@export var card_definitions: Array[Card]
@export var game_seed: int = 0

var game_session: GameSession = GameSession.new()


func _ready() -> void:
	_connect_signals()

	game_session.start_run(card_definitions, game_seed)


func _connect_signals() -> void:
	game_session.state_changed.connect(_on_state_changed)

	hud.flee_button.pressed.connect(_on_flee_button_pressed)


## Remove all the cards from the table.
func _clear_table() -> void:
	table.clear_table()


## Renders of current room cards on the table.
func _render(current_state: RunState) -> void:
	_clear_table()

	for room_card: Card in current_state.room_cards:
		var card: CardView = table.add_card_to_table(room_card)
		card.play_requested.connect(_on_card_play_requested)


#region Signal processing
## When player clicked a card.
func _on_card_play_requested(card: Card) -> void:
	prints("Play requested for card ", card)
	game_session.try_play_card(card)


## When state changed, e.g. new room cards need to be drawn.
func _on_state_changed() -> void:
	_render(game_session.get_state())
	# Disabling flee button if player fled previous room.
	hud.flee_button.disabled = not game_session.can_flee()


## When player tries to flee the room.
func _on_flee_button_pressed() -> void:
	game_session.try_flee()

#endregion
