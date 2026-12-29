extends Control
class_name Table

@export_category("Nodes")
@export var cards_container: Control
@export var weapon_holder: WeaponHolder

@onready var card_scene: PackedScene = preload(Constants.CARD_SCENE_PATH)


## Adds a new [param card] to the table at the [param card_index] place.
func add_card_to_table(card_index: int, card: Card) -> CardView:
	prints("Rerendered card")
	var card_view: CardView = card_scene.instantiate()
	card_view.setup_card_from_data(card)

	for child in cards_container.get_child(card_index).get_children():
		child.queue_free()
	cards_container.get_child(card_index).add_child(card_view)
	return card_view


## Removes the Weapon and all attached cards.
func remove_weapon() -> void:
	weapon_holder.remove_weapon()


## Removes all cards from Weapon stack.
func remove_weapon_stack() -> void:
	weapon_holder.remove_monsters()


## Places a Weapon card in its place on the table.
func add_weapon(card: Card) -> void:
	remove_weapon()
	var card_view: CardView = card_scene.instantiate()
	card_view.setup_card_from_data(card)
	weapon_holder.add_weapon(card_view)


## Places cards on top of the weapon.
func add_weapon_stack(stack: Array[Card]) -> void:
	weapon_holder.remove_monsters()
	for card: Card in stack:
		var card_view: CardView = card_scene.instantiate()
		card_view.setup_card_from_data(card)
		weapon_holder.add_monster(card_view)
