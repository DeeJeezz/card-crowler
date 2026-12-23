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


## Remove all the cards from the table.
func clear_table() -> void:
	for child in cards_container.get_children():
		child.queue_free()
