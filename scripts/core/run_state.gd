extends RefCounted
class_name RunState

var hp: int
var room_cards: Array[Card] = []
var fled_previous_room: bool = false
var healed_current_room: bool = false
var weapon: Card
