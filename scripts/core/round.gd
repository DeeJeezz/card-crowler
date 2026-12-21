extends Node
class_name Round

@export var table: Table

var current_round: int = 1


func _ready() -> void:
	_connect_signals()


func _connect_signals() -> void:
	EventBus.new_round_requested.connect(_on_new_round_requested)


func _on_new_round_requested(table_size: int, cards_data: Array[CardData]) -> void:
	for card_index in range(table_size):
		var random_card: CardData = cards_data.pick_random()
		table.add_card_to_table(random_card)
