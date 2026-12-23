extends Control
class_name WeaponHolder
## Class for handling Monster cards stacking on Weapon card.
## TODO: Add stacking on Weapon card.


## Removes weapon and all stacked cards from the holder.
func remove_weapon() -> void:
	for child in get_children():
		child.queue_free()


## Adds weapon's [param card_view] to holder.
func add_weapon(card_view: CardView) -> void:
	add_child(card_view)
