extends Control
class_name WeaponHolder
## Class that handles Monster cards stacked on a Weapon card.

@export var weapon_card_holder: Control
@export var monsters_stack_container: Container


## Removes Weapon and all stacked cards from the holder.
func remove_weapon() -> void:
	for child in weapon_card_holder.get_children():
		child.queue_free()


## Adds Weapon's [param card_view] to holder.
func add_weapon(card_view: CardView) -> void:
	remove_weapon()
	weapon_card_holder.add_child(card_view)


## Removes all Monsters from the stack.
func remove_monsters() -> void:
	for child in monsters_stack_container.get_children():
		child.queue_free()


## Adds Monster's [param card_view] on top of the stack.
func add_monster(card_view: CardView) -> void:
	monsters_stack_container.add_child(card_view)
