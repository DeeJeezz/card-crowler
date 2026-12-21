extends Control
class_name Table

@export_category("Nodes")
@export var cards_container: Container
@export var card_deck: Deck

@export_category("Settings")
@export_range(1, 8, 1, "suffix:cards", "prefer_slider") var table_size: int = 4
@export var game_seed: int = 0


func _ready() -> void:
	seed(game_seed)
	#_fill_table()


func _fill_table() -> void:
	for card_index in range(table_size):
		var random_suit: Enums.CardSuit = Enums.CardSuit.values().pick_random()
		var random_value: Enums.CardValue = Enums.CardValue.values().pick_random()
		var card: Card = card_deck.get_card(random_suit, random_value)
		if card == null:
			push_error('There is no such card in deck: %s %s' % [random_suit, random_value])
			return

		cards_container.add_child(card)
