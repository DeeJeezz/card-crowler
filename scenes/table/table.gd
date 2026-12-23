extends Control
class_name Table

@export_category("Nodes")
@export var cards_container: Container
@export var weapon_holder: Control

@onready var card_scene: PackedScene = preload(Constants.CARD_SCENE_PATH)


## Instantiates new [CardView] from [Card] data.
func _create_new_card_from_data(card: Card) -> CardView:
	var card_view: CardView = card_scene.instantiate()
	card_view.setup_card_from_data(card)
	return card_view


## Remove all children cards from weapon holder.
func _clear_weapon_holder() -> void:
	for child in weapon_holder.get_children():
		child.queue_free()


## Adding new card to table.
func add_card_to_table(card: Card) -> CardView:
	var card_view: CardView = _create_new_card_from_data(card)
	cards_container.add_child(card_view)
	return card_view


## Removes Weapon from hand.
func remove_weapon() -> void:
	_clear_weapon_holder()


## Place a Weapon card to it's place on the table.
func add_weapon(card: Card) -> void:
	_clear_weapon_holder()
	var card_view: CardView = _create_new_card_from_data(card)
	weapon_holder.add_child(card_view)


## Remove all the cards from the table.
func clear_table() -> void:
	for child in cards_container.get_children():
		child.queue_free()
