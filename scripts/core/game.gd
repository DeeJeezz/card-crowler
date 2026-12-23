extends Node
class_name Game

@export_category("View")
@export var table: Table

@export_category("Settings")
@export var card_definitions: Array[Card]
@export var game_seed: int = 0

var game_session: GameSession = GameSession.new()


func _ready() -> void:
	game_session.start_run(card_definitions, game_seed)
	_render(game_session.get_state())


func _render(current_state: RunState) -> void:
	for room_card: Card in current_state.room_cards:
		var card: CardView = table.add_card_to_table(room_card)
		card.play_requested.connect(_on_card_play_requested)


func _on_card_play_requested(card: Card) -> void:
	prints("Play requested for card ", card)
