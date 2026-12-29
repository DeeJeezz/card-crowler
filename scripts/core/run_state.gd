extends RefCounted
class_name RunState
## State for current run.
##
## Stores player's hp, weapon, room cards, heal and flee ability.

## Current player's HP.
var hp: int
## Current room's cards.
var room_cards: Array[Card] = []
var played_card_ids: Array[int] = []
## If player fled from previous room.
var fled_previous_room: bool = false
## If player healed in current room.
var healed_current_room: bool = false
## Player's weapon.
var weapon: Card
## Monsters stacked on a weapon.
var weapon_stacked_monsters: Array[Card] = []
