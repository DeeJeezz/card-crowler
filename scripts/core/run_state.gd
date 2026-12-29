extends RefCounted
class_name RunState
## State for current run.
##
## Stores the player's HP, weapon, room cards, healing, and flee ability.

## Current player's HP.
var hp: int
## Current room's cards.
var room_cards: Array[Card] = []
var played_card_ids: Array[int] = []
## Whether the player fled the previous room.
var fled_previous_room: bool = false
## Whether the player healed in the current room.
var healed_current_room: bool = false
## Player's weapon.
var weapon: Card
## Monsters stacked on a weapon.
var weapon_stacked_monsters: Array[Card] = []
