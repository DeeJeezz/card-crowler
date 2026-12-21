extends Control
class_name Table

@export_category("Nodes")
@export var cards_container: Container
@export var card_deck: Deck


## Adding new card to table.
func add_card_to_table(card_data: CardData) -> void:
	var card: Card = card_deck.get_card(card_data.suit, card_data.value)
	if card == null:
		push_error('There is no such card in deck: %s %s' % [card_data.suit, card_data.value])
		return
	cards_container.add_child(card)
