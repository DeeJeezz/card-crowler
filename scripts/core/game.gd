extends Node
class_name Game

@export_range(1, 8, 1, "suffix:cards") var table_size: int = 4
@export var game_seed: int = 0

@export_category("Settings")
@export var cards_data: Array[CardData]

@export_category("Nodes")
@export var round_controller: Round


func _ready() -> void:
	seed(game_seed)

	# Fill the deck with instantiated cards.
	EventBus.deck_fill_requested.emit(cards_data)
	EventBus.new_round_requested.emit(table_size, cards_data)

	_connect_signals()


func _connect_signals() -> void:
	EventBus.card_chosen.connect(_on_card_chosen)


#region Signal processing
func _on_card_chosen(card: Card) -> void:
	if card.card_data.suit in [Enums.CardSuit.CLUBS]:
		EventBus.damage_dealt.emit(card.card_data.value)

#endregion
