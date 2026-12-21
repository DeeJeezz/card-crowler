extends Control
class_name Deck

@export_category("Nodes")
@export var card_deck_container: Container

@onready var card_scene: PackedScene = preload("res://scenes/card/card.tscn")


func _ready() -> void:
	_connect_signals()


func _connect_signals() -> void:
	EventBus.deck_fill_requested.connect(_fill_deck)


## Returns cards data sorted by suit and value.
func _get_sorted_cards(cards_data: Array[CardData]) -> Dictionary[Enums.CardSuit, Array]:
	var sorted_by_suit: Dictionary[Enums.CardSuit, Array] = { }
	for suit in Enums.CardSuit.values():
		sorted_by_suit[suit] = []

	for card_data in cards_data:
		sorted_by_suit[card_data.suit].append(card_data)

	for suit in sorted_by_suit:
		var suit_cards: Array = sorted_by_suit[suit]
		suit_cards.sort_custom(
			func(a, b):
				return a.value < b.value,
		)

	return sorted_by_suit


## Spawn's cards scenes.
func _fill_deck(cards_data: Array[CardData]) -> void:
	var sorted_by_suit: Dictionary[Enums.CardSuit, Array] = _get_sorted_cards(cards_data)

	for suit in sorted_by_suit:
		for card_data: CardData in sorted_by_suit[suit]:
			var card: Card = card_scene.instantiate()
			card.card_data = card_data
			card_deck_container.add_child(card)


## Get's card instance by [param suit] and [param value]. Returns [code]null[/code] if card not found.
func get_card(suit: Enums.CardSuit, value: Enums.CardValue) -> Card:
	for child: Card in card_deck_container.get_children():
		if child.card_data.suit == suit and child.card_data.value == value:
			return child.duplicate()
	return null
