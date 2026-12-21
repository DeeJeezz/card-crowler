extends Node
class_name GameCore


func _ready() -> void:
	_connect_signals()


func _connect_signals() -> void:
	EventBus.card_chosen.connect(_on_card_chosen)


func _on_card_chosen(card: Card) -> void:
	if card.card_data.suit in [Enums.CardSuit.CLUBS]:
		EventBus.damage_dealt.emit(card.card_data.value)
