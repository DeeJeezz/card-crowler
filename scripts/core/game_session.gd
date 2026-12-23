extends RefCounted
class_name GameSession

var _deck: Deck
var _state: RunState


## Draws next room cards.
func _open_next_room() -> void:
	_state.room_cards.clear()

	for i in range(4):
		var card: Card = _deck.draw()

		if card == null:
			break

		_state.room_cards.append(card)


## Returns current state of the run.
func get_state() -> RunState:
	return _state


## Starts run with [param cards] deck and [param game_seed].
func start_run(cards: Array[Card], game_seed: int) -> void:
	_deck = Deck.new()
	_deck.initialize(cards, game_seed)

	_state = RunState.new()
	_state.hp = 20

	_open_next_room()
