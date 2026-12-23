extends Control
class_name Table

@export_category("Nodes")
@export var cards_container: Container

@onready var card_scene: PackedScene = preload(Constants.CARD_SCENE_PATH)


## Adding new card to table.
func add_card_to_table(card: Card) -> CardView:
	var card_view: CardView = card_scene.instantiate()
	card_view.setup_card_from_data(card)
	cards_container.add_child(card_view)
	return card_view


## Get all the cards on the table.
func get_cards_on_table() -> Array[Card]:
	# Another array required for correct typization.
	var cards: Array[Card] = []
	cards.assign(cards_container.get_children())
	return cards
