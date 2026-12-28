extends Control
class_name Table

@export_category("Nodes")
@export var cards_container: Control
@export var weapon_holder: WeaponHolder

@onready var card_scene: PackedScene = preload(Constants.CARD_SCENE_PATH)


## Adding new card to table.
func add_card_to_table(card_index: int, card: Card) -> CardView:
	var card_view: CardView = card_scene.instantiate()
	card_view.setup_card_from_data(card, true)
	cards_container.get_child(card_index).add_child(card_view)
	return card_view


## Removes the Weapon and all attached cards.
func remove_weapon() -> void:
	weapon_holder.remove_weapon()


## Removes all cards from Weapon stack.
func remove_weapon_stack() -> void:
	weapon_holder.remove_monsters()


## Place a Weapon card to it's place on the table.
func add_weapon(card: Card) -> void:
	remove_weapon()
	var card_view: CardView = card_scene.instantiate()
	card_view.setup_card_from_data(card, false)
	weapon_holder.add_weapon(card_view)


## Place cards on top of the weapon.
func add_weapon_stack(stack: Array[Card]) -> void:
	weapon_holder.remove_monsters()
	# TODO: Add separate Weapon parent for precise control of what to add and remove.
	for card: Card in stack:
		var card_view: CardView = card_scene.instantiate()
		card_view.setup_card_from_data(card, false)
		weapon_holder.add_monster(card_view)


## Remove all the cards from the table.
func clear_table() -> void:
	for child in cards_container.get_children():
		for inner_child in child.get_children():
			inner_child.queue_free()
